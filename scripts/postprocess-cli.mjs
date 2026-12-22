import { readFile, writeFile } from "node:fs/promises";
import { resolve } from "node:path";

const HTTP_METHODS = new Set([
  "get",
  "post",
  "put",
  "patch",
  "delete",
  "options",
  "head",
  "trace",
]);
const SCHEMA_REF_PREFIX = "#/components/schemas/";

function collectSchemaRefs(node, target) {
  if (!node || typeof node !== "object") return;
  if (Array.isArray(node)) {
    for (const item of node) collectSchemaRefs(item, target);
    return;
  }
  if (typeof node.$ref === "string" && node.$ref.startsWith(SCHEMA_REF_PREFIX)) {
    target.add(node.$ref.slice(SCHEMA_REF_PREFIX.length));
  }
  for (const value of Object.values(node)) {
    collectSchemaRefs(value, target);
  }
}

function filterPublicPaths(rawPaths) {
  const paths = {};
  for (const [path, pathItem] of Object.entries(rawPaths ?? {})) {
    const kept = filterPathItem(pathItem);
    if (kept) paths[path] = kept;
  }
  return paths;
}

function filterPathItem(pathItem) {
  if (!pathItem || typeof pathItem !== "object") return null;
  const kept = {};
  let hasOperation = false;
  for (const [key, value] of Object.entries(pathItem)) {
    if (HTTP_METHODS.has(key) && value?.["x-fern-ignore"] === true) continue;
    if (HTTP_METHODS.has(key)) hasOperation = true;
    kept[key] = value;
  }
  return hasOperation ? kept : null;
}

function enqueueReachableRefs(node, allSchemas, reachable, queue) {
  const refs = new Set();
  collectSchemaRefs(node, refs);
  for (const name of refs) {
    if (reachable.has(name) || !Object.hasOwn(allSchemas, name)) continue;
    reachable.add(name);
    queue.push(name);
  }
}

function pruneUnreachableSchemas(paths, allSchemas) {
  const reachable = new Set();
  const queue = [];
  enqueueReachableRefs(paths, allSchemas, reachable, queue);
  while (queue.length > 0) {
    enqueueReachableRefs(allSchemas[queue.shift()], allSchemas, reachable, queue);
  }
  const schemas = {};
  for (const [name, schema] of Object.entries(allSchemas)) {
    if (reachable.has(name)) schemas[name] = schema;
  }
  return schemas;
}

function projectPublicOpenApi(spec) {
  const paths = filterPublicPaths(spec.paths);
  const schemas = pruneUnreachableSchemas(paths, spec.components?.schemas ?? {});
  return {
    ...spec,
    paths,
    components: {
      ...spec.components,
      schemas,
    },
  };
}

const cliRoot = resolve("cli");
const cargoPath = resolve(cliRoot, "Cargo.toml");
const readmePath = resolve(cliRoot, "README.md");
const mainPath = resolve(cliRoot, "cli/agentmailer/main.rs");

// The CLI discovers commands dynamically. Embed only the public (non-ignored)
// contract projection and schemas reachable from kept paths.
const sourceSpec = JSON.parse(
  await readFile(resolve("fern/openapi/openapi.json"), "utf8"),
);
const cliSpec = projectPublicOpenApi(sourceSpec);
await writeFile(
  resolve(cliRoot, "cli/agentmailer/openapi0.json"),
  `${JSON.stringify(cliSpec, null, 2)}\n`,
);

const replaceRequired = (source, from, to, label) => {
  if (source.includes(to)) return source;
  const candidates = Array.isArray(from) ? from : [from];
  for (const candidate of candidates) {
    if (source.includes(candidate)) {
      return source.replace(candidate, to);
    }
  }
  throw new Error(
    `Unable to post-process ${label}; expected content is missing`,
  );
};

let cargo = await readFile(cargoPath, "utf8");
cargo = cargo.replace(
  'repository = "https://github.com/aadi-labs/agentmailer-cli"',
  'repository = "https://github.com/aadi-labs/agentmailer-plugins"',
);
cargo = replaceRequired(
  cargo,
  'name = "fern-cli-sdk"',
  'name = "agentmailer-cli"',
  "Cargo package name",
);
if (cargo.includes('version = "0.0.0"')) {
  cargo = cargo.replace('version = "0.0.0"', 'version = "0.1.0"');
}
cargo = replaceRequired(
  cargo,
  'description = "CLI generator — dynamic command surface from OpenAPI and GraphQL schemas"',
  'description = "Official command-line interface for AgentMailer"',
  "Cargo description",
);
cargo = replaceRequired(
  cargo,
  'repository = "https://github.com/fern-api/cli-sdk"',
  'repository = "https://github.com/aadi-labs/agentmailer-plugins"',
  "Cargo repository",
);
cargo = replaceRequired(
  cargo,
  'homepage = "https://github.com/fern-api/cli-sdk"',
  'homepage = "https://agentmailer.ai"',
  "Cargo homepage",
);
cargo = replaceRequired(
  cargo,
  'authors = ["Fern <hey@buildwithfern.com>"]',
  'authors = ["Aadi Labs <support@agentmailer.ai>"]',
  "Cargo authors",
);
cargo = replaceRequired(
  cargo,
  'keywords = ["cli", "openapi", "graphql", "fern", "codegen"]',
  'keywords = ["agent", "email", "a2a", "inbox", "cli"]',
  "Cargo keywords",
);
await writeFile(cargoPath, cargo);

let readme = await readFile(readmePath, "utf8");
readme = readme
  .replaceAll(
    "https://github.com/<org>/<repo>",
    "https://github.com/aadi-labs/agentmailer-plugins",
  )
  .replaceAll(
    "https://github.com/aadi-labs/agentmailer-cli",
    "https://github.com/aadi-labs/agentmailer-plugins",
  )
  .replaceAll("fern-cli-sdk-installer", "agentmailer-cli-installer")
  .replaceAll("AGENTMAILER_TOKEN", "AGENTMAILER_API_KEY");
readme = replaceRequired(
  readme,
  "## Installation\n",
  "## Installation\n\n> Prebuilt installers become available after the first GitHub release. Until then, build the CLI from source below.\n",
  "CLI prerelease installation notice",
);
readme = replaceRequired(
  readme,
  [
    `List available commands:

\`\`\`bash
agentmailer --help
\`\`\`

Call an API endpoint:

\`\`\`bash
agentmailer <resource> <method>
\`\`\`

Run \`agentmailer <resource> --help\` to see available methods for a resource.`,
    `List available commands:

\`\`\`bash
agentmailer --help
\`\`\`

Call an API endpoint:

\`\`\`bash
agentmailer <resource> <method>
\`\`\`

Resources can be nested (e.g. \`agentmailer <resource> <sub-resource> <method>\`). Run \`agentmailer <resource> --help\` to see the sub-resources and methods of a resource.`,
  ],
  `Start with a read-only request:

\`\`\`bash
agentmailer inboxes list --limit 10 --format table
\`\`\`

Preview a write without sending it:

\`\`\`bash
agentmailer messages send \\
  --inbox-id inb_REPLACE_ME \\
  --json '{"to":["recipient@example.com"],"subject":"Hello","text":"Sent with AgentMailer."}' \\
  --dry-run
\`\`\`

Run \`agentmailer <resource> --help\` for flags and \`agentmailer --help --format json\` for the machine-readable operation catalog.`,
  "CLI quick start",
);
await writeFile(readmePath, readme);

let main = await readFile(mainPath, "utf8");
main = main.replaceAll("AGENTMAILER_TOKEN", "AGENTMAILER_API_KEY");
await writeFile(mainPath, main);

const bindingPath = resolve(cliRoot, "src/openapi/binding.rs");
let binding = await readFile(bindingPath, "utf8");
binding = replaceRequired(
  binding,
  '        OpenApiBinding::default().command_namespace("auth");',
  '        let _ = OpenApiBinding::default().command_namespace("auth");',
  "CLI generated warning cleanup",
);
await writeFile(bindingPath, binding);

let gitignore = await readFile(resolve(cliRoot, ".gitignore"), "utf8");
for (const pattern of [".DS_Store", ".env", ".env.*", "!.env.example"]) {
  if (!gitignore.split("\n").includes(pattern)) gitignore += `${pattern}\n`;
}
await writeFile(resolve(cliRoot, ".gitignore"), gitignore);
await writeFile(resolve(cliRoot, ".env.example"), "AGENTMAILER_API_KEY=\n");

const lockPath = resolve(cliRoot, "Cargo.lock");
let lock = await readFile(lockPath, "utf8");
lock = replaceRequired(
  lock,
  [
    'name = "fern-cli-sdk"\nversion = "0.0.0"',
    'name = "fern-cli-sdk"\nversion = "0.1.0"',
  ],
  'name = "agentmailer-cli"\nversion = "0.1.0"',
  "Cargo lock package identity",
);
await writeFile(lockPath, lock);

console.log(
  "Applied AgentMailer package, repository, and authentication metadata to the generated CLI.",
);
