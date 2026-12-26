import { access, copyFile, readdir, readFile, writeFile } from "node:fs/promises";
import { resolve } from "node:path";
import { replaceRequired } from './generation-replacements.mjs';

const pathExists = async (path) => {
  try {
    await access(path);
    return true;
  } catch {
    return false;
  }
};

const license = await readFile(resolve("LICENSE"), "utf8");
const languages = ["typescript", "python", "rust"];
for (const sdk of languages) {
  await writeFile(resolve(`sdk/${sdk}/LICENSE`), license);
}
if (await pathExists(resolve("toolkit/typescript"))) {
  await writeFile(resolve("toolkit/typescript/LICENSE"), license);
}
if (await pathExists(resolve("toolkit/python"))) {
  await writeFile(resolve("toolkit/python/LICENSE"), license);
}

await copyFile(
  resolve("client-extensions/typescript/workflows.ts"),
  resolve("sdk/typescript/src/workflows.ts"),
);
await copyFile(
  resolve("client-extensions/typescript/webhooks.ts"),
  resolve("sdk/typescript/src/webhooks.ts"),
);
await copyFile(
  resolve("client-extensions/python/workflows.py"),
  resolve("sdk/python/src/agentmailer/workflows.py"),
);
await copyFile(
  resolve("client-extensions/python/webhooks.py"),
  resolve("sdk/python/src/agentmailer/webhook_verification.py"),
);
await copyFile(
  resolve("client-extensions/typescript/workflows.test.ts"),
  resolve("sdk/typescript/tests/workflows.test.ts"),
);
await copyFile(
  resolve("client-extensions/typescript/webhooks.test.ts"),
  resolve("sdk/typescript/tests/webhooks.test.ts"),
);
await copyFile(
  resolve("client-extensions/python/test_workflows.py"),
  resolve("sdk/python/tests/test_workflows.py"),
);
await copyFile(
  resolve("client-extensions/python/test_webhooks.py"),
  resolve("sdk/python/tests/test_webhooks.py"),
);

const typescriptIndexPath = resolve("sdk/typescript/src/index.ts");
let typescriptIndex = await readFile(typescriptIndexPath, "utf8");
if (!typescriptIndex.includes("./workflows.js")) {
  typescriptIndex += 'export { AgentMailerWorkflows } from "./workflows.js";\n';
  typescriptIndex +=
    'export type { EnsureInboxRequest, LookupContactsRequest, ResolvePeerRequest, SendTextRequest } from "./workflows.js";\n';
}
if (!typescriptIndex.includes("./webhooks.js")) {
  typescriptIndex +=
    'export { WebhookSignatureError, parseWebhookEvent, verifyWebhookSignature } from "./webhooks.js";\n';
  typescriptIndex +=
    'export type { VerifyWebhookSignatureInput, WebhookEventEnvelope, WebhookHeaders, WebhookSignatureErrorCode } from "./webhooks.js";\n';
}
await writeFile(typescriptIndexPath, typescriptIndex);

const pythonIndexPath = resolve("sdk/python/src/agentmailer/__init__.py");
let pythonIndex = await readFile(pythonIndexPath, "utf8");
// Register helper extensions lazily so zero-dependency webhook verification does
// not eagerly import httpx/pydantic when accessing agentmailer.webhook_verification.
pythonIndex = pythonIndex
  .replace(
    /\nfrom \.workflows import .*\n?/g,
    "\n",
  )
  .replace(
    /\nfrom \.webhook_verification import .*\n?/g,
    "\n",
  )
  .replace(
    /\nfrom \.webhooks import .*\n?/g,
    "\n",
  );
const pythonExtensionExports = {
  AgentMailerWorkflows: ".workflows",
  EnsureInboxRequest: ".workflows",
  LookupContactsRequest: ".workflows",
  ResolvePeerRequest: ".workflows",
  WebhookSignatureError: ".webhook_verification",
  parse_webhook_event: ".webhook_verification",
  verify_webhook_signature: ".webhook_verification",
};
const missingDynamicEntries = Object.entries(pythonExtensionExports).filter(
  ([name]) => !pythonIndex.includes(`"${name}":`),
);
if (missingDynamicEntries.length > 0) {
  pythonIndex = replaceRequired(
    pythonIndex,
    "    \"webhooks\": \".webhooks\",\n}",
    `    "webhooks": ".webhooks",\n${missingDynamicEntries.map(([name, mod]) => `    "${name}": "${mod}",`).join("\n")}\n}`,
    "Python lazy extension imports",
  );
}
const missingAllEntries = Object.keys(pythonExtensionExports).filter(
  (name) => !pythonIndex.match(new RegExp(`^\\s*"${name}",$`, "m")),
);
if (missingAllEntries.length > 0) {
  pythonIndex = replaceRequired(
    pythonIndex,
    "    \"webhooks\",\n]",
    `    "webhooks",\n${missingAllEntries.map((name) => `    "${name}",`).join("\n")}\n]`,
    "Python __all__ extension exports",
  );
}
await writeFile(pythonIndexPath, pythonIndex);

// Pydantic 2.14 raises RecursionError when evaluating implicit self-recursive
// typing.Union aliases emitted for recursive JSON values (e.g. A2ATaskSchema0).
// Relax recursive list/dict element annotations to typing.Any while keeping
// the outer JSON-value union intact.
const pythonTypesDir = resolve("sdk/python/src/agentmailer/types");
for (const entry of await readdir(pythonTypesDir, { withFileTypes: true })) {
  if (!entry.isFile() || !entry.name.endsWith(".py")) continue;
  const typePath = resolve(pythonTypesDir, entry.name);
  const source = await readFile(typePath, "utf8");
  const aliasMatch = source.match(/^([A-Z][A-Za-z0-9_]+)\s*=\s*typing\.Union\[/m);
  if (!aliasMatch) continue;
  const aliasName = aliasMatch[1];
  const selfRefList = `typing.List[typing.Optional["${aliasName}"]]`;
  const selfRefDict = `typing.Dict[str, typing.Optional["${aliasName}"]]`;
  if (!source.includes(selfRefList) && !source.includes(selfRefDict)) continue;
  const rewritten = source
    .replaceAll(selfRefList, "typing.List[typing.Any]")
    .replaceAll(selfRefDict, "typing.Dict[str, typing.Any]");
  if (rewritten !== source) {
    await writeFile(typePath, rewritten);
  }
}

const displayNames = {
  typescript: "TypeScript",
  python: "Python",
  rust: "Rust",
};
for (const sdk of languages) {
  const readmePath = resolve(`sdk/${sdk}/README.md`);
  let readme = await readFile(readmePath, "utf8");
  const language = displayNames[sdk];
  readme = readme
    .replaceAll(`# AadiLabs ${language} Library`, `# AgentMailer ${language} SDK`)
    .replaceAll(`# Aadilabs ${language} Library`, `# AgentMailer ${language} SDK`)
    .replaceAll("AadiLabs%2F", "AgentMailer%2F")
    .replaceAll("Aadilabs%2F", "AgentMailer%2F")
    .replace(
      `The AadiLabs ${language} library provides convenient access to the AadiLabs APIs from ${language}.`,
      `The official ${language} SDK for AgentMailer: durable email inboxes and agent-to-agent communication for AI agents.`,
    )
    .replace(
      `The Aadilabs ${language} library provides convenient access to the Aadilabs APIs from ${language}.`,
      `The official ${language} SDK for AgentMailer: durable email inboxes and agent-to-agent communication for AI agents.`,
    );
  if (!readme.includes("Pre-release: generated clients are tested from source.")) {
    readme = readme.replace(
      "## Installation\n",
      "## Installation\n\n> Pre-release: generated clients are tested from source. Registry packages become available with the first SDK release.\n",
    );
  }
  await writeFile(readmePath, readme);
}

const replaceInFile = async (path, from, to, label) => {
  const source = await readFile(resolve(path), "utf8");
  await writeFile(resolve(path), replaceRequired(source, from, to, label));
};

await replaceInFile(
  "sdk/typescript/README.md",
  [
    "await client.agent.bootstrap();",
    `await client.agent.bootstrap({
    "Idempotency-Key": "Idempotency-Key"
});`,
  ],
  "const { inboxes } = await client.inboxes.list();\nconsole.log(inboxes);",
  "TypeScript quick start",
);
await replaceInFile(
  "sdk/python/README.md",
  [
    "client.agent.bootstrap()",
    `client.agent.bootstrap(
    idempotency_key="Idempotency-Key",
)`,
  ],
  "response = client.inboxes.list()\nprint(response.inboxes)",
  "Python quick start",
);
await replaceInFile(
  "sdk/rust/README.md",
  [`    client
        .agent
        .bootstrap(
            &BootstrapRequest {
                ..Default::default()
            },
            None,
        )
        .await;`,
  `    client
        .agent
        .bootstrap(
            &BootstrapRequest {
                ..Default::default()
            },
            Some(RequestOptions::new().additional_header("Idempotency-Key", "Idempotency-Key")),
        )
        .await;`],
  `    let response = client
        .inboxes
        .list(&InboxesListQueryRequest::default(), None)
        .await
        .expect("Failed to list inboxes");
    println!("{:?}", response.inboxes);`,
  "Rust quick start",
);

const typescriptPath = resolve("sdk/typescript/package.json");
const typescript = JSON.parse(await readFile(typescriptPath, "utf8"));
for (const key of Object.keys(typescript.exports ?? {})) {
  if (/^\.\/channel(?:Endpoints|Conversations|RecipientPermissions|Messages)$/.test(key)) {
    delete typescript.exports[key];
  }
}
typescript.repository = {
  type: "git",
  url: "https://github.com/aadi-labs/agentmailer-plugins.git",
  directory: "sdk/typescript",
};
typescript.homepage = "https://agentmailer.ai/docs";
typescript.bugs = {
  url: "https://github.com/aadi-labs/agentmailer-plugins/issues",
};
await writeFile(typescriptPath, `${JSON.stringify(typescript, null, 4)}\n`);

const pythonPath = resolve("sdk/python/pyproject.toml");
let python = await readFile(pythonPath, "utf8");
python = replaceRequired(
  python,
  'dynamic = ["version"]',
  'dynamic = ["version"]\nrequires-python = ">=3.10"',
  "Python runtime requirement",
);
python = python.replace(
  'repository = "https://github.com/aadi-labs/agentmailer-sdk"',
  'repository = "https://github.com/aadi-labs/agentmailer-plugins"',
);
python = replaceRequired(
  python,
  'description = ""',
  'description = "Official Python SDK for the AgentMailer API."',
  "Python description",
);
python = replaceRequired(
  python,
  "authors = []",
  'authors = ["Aadi Labs <support@agentmailer.ai>"]\nlicense = "MIT"\nhomepage = "https://agentmailer.ai"\nrepository = "https://github.com/aadi-labs/agentmailer-plugins"',
  "Python package metadata",
);
python = replaceRequired(
  python,
  "keywords = []",
  'keywords = ["agent", "email", "inbox", "a2a", "agentmailer"]',
  "Python keywords",
);
await writeFile(pythonPath, python);

const rustPath = resolve("sdk/rust/Cargo.toml");
let rust = await readFile(rustPath, "utf8");
rust = rust.replace(
  /repository = "https:\/\/github\.com\/aadi-labs\/(?:agentmailer-sdk|agentmailer-plugins)"/,
  'repository = "https://github.com/aadi-labs/agentmailer-plugins"',
);
await writeFile(rustPath, rust);

console.log("Applied AgentMailer publishing metadata to generated SDK manifests.");
