#!/usr/bin/env node
"use strict";

const fs = require("node:fs").promises;
const fsSync = require("node:fs");
const path = require("node:path");

const EXTENSION_MAP = {
  ".js": ".mjs",
  ".d.ts": ".d.mts",
};
const OLD_EXTENSIONS = Object.keys(EXTENSION_MAP);
const KNOWN_EXTENSIONS = new Set([
  ".js",
  ".mjs",
  ".cjs",
  ".json",
  ".ts",
  ".mts",
  ".cts",
  ".node",
]);

async function findFiles(rootPath) {
  const files = [];
  async function scan(dir) {
    const entries = await fs.readdir(dir, { withFileTypes: true });
    for (const entry of entries) {
      const fullPath = path.join(dir, entry.name);
      if (entry.isDirectory()) {
        if (entry.name !== "node_modules" && !entry.name.startsWith(".")) {
          await scan(fullPath);
        }
      } else if (entry.isFile()) {
        if (OLD_EXTENSIONS.some((ext) => entry.name.endsWith(ext))) {
          files.push(fullPath);
        }
      }
    }
  }
  await scan(rootPath);
  return files;
}

function hasFileExtension(importPath) {
  const base = path.basename(importPath);
  const dot = base.lastIndexOf(".");
  if (dot <= 0) return false;
  return KNOWN_EXTENSIONS.has(base.slice(dot).toLowerCase());
}

function resolveExtensionless(dir, importPath) {
  const resolved = path.resolve(dir, importPath);
  if (fsSync.existsSync(resolved + ".js")) {
    return importPath + ".mjs";
  }
  if (fsSync.existsSync(path.join(resolved, "index.js"))) {
    return importPath + "/index.mjs";
  }
  return null;
}

async function rewriteImports(file) {
  const content = await fs.readFile(file, "utf8");
  const dir = path.dirname(file);
  let next = content;

  for (const [oldExt, newExt] of Object.entries(EXTENSION_MAP)) {
    const staticRe = new RegExp(
      `(import|export)(.+from\\s+['"])(\\.\\.?\\/[^'"]+)(\\${oldExt})(['"])`,
      "g",
    );
    next = next.replace(staticRe, `$1$2$3${newExt}$5`);

    const dynamicRe = new RegExp(
      `(import)\\s*\\(\\s*['"](\\.\\.?\\/[^'"]+)(\\${oldExt})['"]\\s*\\)`,
      "g",
    );
    next = next.replace(dynamicRe, `$1("$2${newExt}")`);
  }

  const staticBare = /(import|export)(.+from\s+['"])(\.\.?\/[^'"]+?)(['"])/g;
  const replacements = [];
  let match;
  while ((match = staticBare.exec(next)) !== null) {
    if (hasFileExtension(match[3])) continue;
    const resolved = resolveExtensionless(dir, match[3]);
    if (resolved) {
      replacements.push({
        start: match.index,
        end: match.index + match[0].length,
        value: `${match[1]}${match[2]}${resolved}${match[4]}`,
      });
    }
  }
  for (const r of replacements.reverse()) {
    next = next.slice(0, r.start) + r.value + next.slice(r.end);
  }

  if (next !== content) {
    await fs.writeFile(file, next, "utf8");
  }
}

async function main() {
  const targetDir = process.argv[2];
  if (!targetDir) {
    console.error("Usage: node rename-to-esm-files.js <dir>");
    process.exit(1);
  }
  const files = await findFiles(path.resolve(targetDir));
  for (const file of files) {
    await rewriteImports(file);
  }
  for (const file of files) {
    const ext = OLD_EXTENSIONS.find((candidate) => file.endsWith(candidate));
    if (ext) {
      await fs.rename(file, file.slice(0, -ext.length) + EXTENSION_MAP[ext]);
    }
  }
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
