import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import test from "node:test";

const read = (path) =>
  JSON.parse(readFileSync(new URL(`../${path}`, import.meta.url), "utf8"));

const HTTP_METHODS = ["get", "post", "put", "patch", "delete", "options", "head", "trace"];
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

function filterPathItem(pathItem) {
  const kept = {};
  let hasOperation = false;
  for (const [key, value] of Object.entries(pathItem ?? {})) {
    if (HTTP_METHODS.includes(key) && value?.["x-fern-ignore"] === true) {
      continue;
    }
    if (HTTP_METHODS.includes(key)) hasOperation = true;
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

function projectPublicOpenApi(spec) {
  const paths = {};
  for (const [path, pathItem] of Object.entries(spec.paths ?? {})) {
    const kept = filterPathItem(pathItem);
    if (kept) paths[path] = kept;
  }
  const allSchemas = spec.components?.schemas ?? {};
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
  return { ...spec, paths, components: { ...spec.components, schemas } };
}

test("published clients expose email and A2A without retired phone channels", () => {
  const spec = read("fern/openapi/openapi.json");
  const cliSpec = read("cli/cli/agentmailer/openapi0.json");
  const paths = Object.keys(spec.paths);
  assert.ok(paths.some((path) => path.includes("inboxes")));
  assert.ok(paths.some((path) => path.includes("/a2a/")));
  assert.ok(paths.includes("/v1/smart-labels"));
  assert.ok(paths.includes("/v1/smart-labels/preview"));
  assert.ok(paths.includes("/v1/suppressions"));
  assert.ok(paths.includes("/v1/suppressions/{target}"));
  assert.ok(paths.includes("/v1/deliverability"));
  assert.ok(paths.includes("/v1/a2a/tasks/{taskId}/push-configs"));
  assert.ok(paths.includes("/v1/a2a/tasks/{taskId}/push-configs/{configId}"));
  assert.ok(cliSpec.paths["/v1/smart-labels"]?.post);
  assert.ok(cliSpec.paths["/v1/smart-labels/preview"]?.post);
  assert.ok(cliSpec.paths["/v1/suppressions"]?.get);
  assert.ok(cliSpec.paths["/v1/suppressions"]?.post);
  assert.ok(cliSpec.paths["/v1/suppressions/{target}"]?.delete);
  assert.ok(cliSpec.paths["/v1/deliverability"]?.get);
  assert.ok(cliSpec.paths["/v1/a2a/tasks/{taskId}/push-configs"]?.get);
  assert.ok(cliSpec.paths["/v1/a2a/tasks/{taskId}/push-configs"]?.post);
  assert.ok(cliSpec.paths["/v1/a2a/tasks/{taskId}/push-configs/{configId}"]?.get);
  assert.ok(cliSpec.paths["/v1/a2a/tasks/{taskId}/push-configs/{configId}"]?.delete);
  for (const path of paths)
    assert.doesNotMatch(path, /channel|phone|imessage|whatsapp/i);
  for (const name of Object.keys(spec.components.schemas)) {
    assert.doesNotMatch(
      name,
      /ChannelEndpoint|ChannelMessage|PhoneOrder|Imessage|Whatsapp/i,
    );
  }
  for (const [path, pathItem] of Object.entries(spec.paths)) {
    for (const method of ["get", "post", "put", "patch", "delete"]) {
      const operation = pathItem?.[method];
      if (!operation || operation["x-fern-ignore"] === true) continue;
      assert.doesNotMatch(
        path,
        /^\/v1\/dashboard\/|^\/v1\/webhooks\/planetscale|^\/v1\/billing\/webhook/,
        `internal route leaked into public SDK surface: ${method.toUpperCase()} ${path}`,
      );
    }
  }
  for (const [path, pathItem] of Object.entries(cliSpec.paths)) {
    assert.doesNotMatch(
      path,
      /^\/v1\/dashboard(\/|$)/,
      `dashboard route leaked into CLI spec: ${path}`,
    );
    for (const method of HTTP_METHODS) {
      const operation = pathItem?.[method];
      if (!operation) continue;
      assert.notEqual(
        `${method.toUpperCase()} ${path}`,
        "POST /mcp",
        "POST /mcp leaked into CLI spec",
      );
      assert.notEqual(
        operation["x-fern-ignore"],
        true,
        `x-fern-ignore operation leaked into CLI spec: ${method.toUpperCase()} ${path}`,
      );
    }
  }
  assert.deepEqual(cliSpec, projectPublicOpenApi(spec));
});
