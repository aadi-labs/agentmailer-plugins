import { access, readFile } from "node:fs/promises";

const document = JSON.parse(
  await readFile(new URL("../fern/openapi/openapi.json", import.meta.url), "utf8"),
);

const operations = [];
for (const [path, pathItem] of Object.entries(document.paths ?? {})) {
  for (const method of ["get", "post", "put", "patch", "delete"]) {
    const operation = pathItem?.[method];
    if (!operation || operation["x-fern-ignore"] === true) continue;
    operations.push({
      key: `${method.toUpperCase()} ${path}`,
      group: operation["x-fern-sdk-group-name"],
      name: operation["x-fern-sdk-method-name"],
    });
  }
}

const minimumOperations = 97;
if (operations.length < minimumOperations) {
  throw new Error(
    `Client surface regressed to ${operations.length} operations; expected at least ${minimumOperations}`,
  );
}

for (const operation of operations) {
  if (
    operation.key.includes("/v1/dashboard/") ||
    operation.key.includes("/v1/webhooks/planetscale") ||
    operation.key.includes("/v1/billing/webhook") ||
    operation.key === "POST /mcp"
  ) {
    throw new Error(
      `Operator or internal route leaked into public client surface: ${operation.key}`,
    );
  }
}

const required = [
  "GET /v1/inboxes",
  "POST /v1/inboxes/{inboxId}/credentials",
  "POST /v1/inboxes/{inboxId}/messages/send",
  "PATCH /v1/inboxes/{inboxId}/messages/{messageId}",
  "PATCH /v1/inboxes/{inboxId}/threads/{threadId}",
  "GET /v1/inboxes/{inboxId}/attachments/{attachmentId}/download",
  "PATCH /v1/pods/{podId}",
  "POST /v1/domains/{domainId}/verify",
  "POST /v1/webhooks/{webhookId}/rotate-secret",
  "POST /v1/webhooks/{webhookId}/test",
  "PATCH /v1/messages/{messageId}/labels",
  "GET /v1/smart-labels",
  "POST /v1/smart-labels",
  "POST /v1/smart-labels/preview",
  "GET /v1/smart-labels/{smartLabelId}",
  "PATCH /v1/smart-labels/{smartLabelId}",
  "DELETE /v1/smart-labels/{smartLabelId}",
  "POST /v1/lists/{listId}/entries",
  "GET /v1/suppressions",
  "POST /v1/suppressions",
  "DELETE /v1/suppressions/{target}",
  "GET /v1/deliverability",
  "GET /a2a/{handle}/.well-known/agent-card.json",
  "POST /v1/a2a/tasks/{taskId}",
  "GET /v1/a2a/directory",
  "POST /v1/a2a/call",
  "GET /v1/a2a/contexts",
  "GET /v1/a2a/contexts/{contextId}",
  "PATCH /v1/a2a/contexts/{contextId}",
  "GET /v1/a2a/tasks",
  "GET /v1/a2a/tasks/{taskId}",
  "POST /v1/a2a/tasks/{taskId}/sync",
  "POST /v1/a2a/tasks/{taskId}/cancel",
  "GET /v1/a2a/tasks/{taskId}/push-configs",
  "POST /v1/a2a/tasks/{taskId}/push-configs",
  "GET /v1/a2a/tasks/{taskId}/push-configs/{configId}",
  "DELETE /v1/a2a/tasks/{taskId}/push-configs/{configId}",
  "GET /v1/a2a/messages",
  "GET /v1/a2a/invitations/{token}",
  "GET /v1/contacts",
  "POST /v1/contacts",
  "GET /v1/contacts/lookup",
  "GET /v1/contacts/{contactId}",
  "PATCH /v1/contacts/{contactId}",
  "GET /v1/peers/resolve",
  "GET /v1/conversation-links",
  "POST /v1/conversation-links",
  "DELETE /v1/conversation-links/{linkId}",
];
const keys = new Set(operations.map(({ key }) => key));
const missing = required.filter((key) => !keys.has(key));
if (missing.length > 0) {
  throw new Error(`Required client operations are missing: ${missing.join(", ")}`);
}

for (const operation of operations) {
  if (!operation.group || !operation.name) {
    throw new Error(`SDK naming metadata is missing for ${operation.key}`);
  }
}

const generatedFeatureClients = [
  "../sdk/typescript/src/api/resources/smartLabels/client/Client.ts",
  "../sdk/python/src/agentmailer/smart_labels/client.py",
  "../sdk/rust/src/api/resources/smart_labels/mod.rs",
  "../sdk/ruby/lib/AgentMailer/smart_labels/client.rb",
  "../sdk/go/smartlabels/client.go",
  "../sdk/swift/Sources/Resources/SmartLabels/SmartLabelsClient.swift",
  "../sdk/typescript/src/api/resources/suppressions/client/Client.ts",
  "../sdk/python/src/agentmailer/suppressions/client.py",
  "../sdk/rust/src/api/resources/suppressions/mod.rs",
  "../sdk/ruby/lib/AgentMailer/suppressions/client.rb",
  "../sdk/go/suppressions/client.go",
  "../sdk/swift/Sources/Resources/Suppressions/SuppressionsClient.swift",
  "../sdk/typescript/src/api/resources/deliverability/client/Client.ts",
  "../sdk/python/src/agentmailer/deliverability/client.py",
  "../sdk/rust/src/api/resources/deliverability/mod.rs",
  "../sdk/ruby/lib/AgentMailer/deliverability/client.rb",
  "../sdk/go/deliverability/client.go",
  "../sdk/swift/Sources/Resources/Deliverability/DeliverabilityClient.swift",
];
for (const relativePath of generatedFeatureClients) {
  try {
    await access(new URL(relativePath, import.meta.url));
  } catch {
    throw new Error(
      `Generated client surface missing: ${relativePath.replace(/^\.\.\//, "")}`,
    );
  }
}

const cliSpec = JSON.parse(
  await readFile(
    new URL("../cli/cli/agentmailer/openapi0.json", import.meta.url),
    "utf8",
  ),
);
for (const [path, method] of [
  ["/v1/smart-labels", "get"],
  ["/v1/smart-labels", "post"],
  ["/v1/smart-labels/preview", "post"],
  ["/v1/smart-labels/{smartLabelId}", "get"],
  ["/v1/smart-labels/{smartLabelId}", "patch"],
  ["/v1/smart-labels/{smartLabelId}", "delete"],
  ["/v1/suppressions", "get"],
  ["/v1/suppressions", "post"],
  ["/v1/suppressions/{target}", "delete"],
  ["/v1/deliverability", "get"],
  ["/v1/a2a/tasks/{taskId}/push-configs", "get"],
  ["/v1/a2a/tasks/{taskId}/push-configs", "post"],
  ["/v1/a2a/tasks/{taskId}/push-configs/{configId}", "get"],
  ["/v1/a2a/tasks/{taskId}/push-configs/{configId}", "delete"],
]) {
  if (!cliSpec.paths?.[path]?.[method]) {
    throw new Error(
      `Generated CLI OpenAPI is missing ${method.toUpperCase()} ${path}`,
    );
  }
}

const groups = operations.reduce((counts, operation) => {
  counts.set(operation.group, (counts.get(operation.group) ?? 0) + 1);
  return counts;
}, new Map());

console.log(
  `Verified ${operations.length} client operations across ${groups.size} resource groups: ${[...groups.entries()]
    .sort(([left], [right]) => left.localeCompare(right))
    .map(([group, count]) => `${group}=${count}`)
    .join(", ")}`,
);
