#!/usr/bin/env python3
"""Validate the portable AgentMailer plugin package without third-party deps."""

from __future__ import annotations

import importlib.util
import json
import re
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
SKILL_CATALOG = json.loads((ROOT / "skills.json").read_text(encoding="utf-8"))
CANONICAL_SKILLS = tuple(SKILL_CATALOG["skills"])
COMPATIBILITY_SKILLS = tuple(SKILL_CATALOG.get("compatibilitySkills", []))
ALIASES = tuple(SKILL_CATALOG.get("aliases", {}))
SKILLS = (*CANONICAL_SKILLS, *COMPATIBILITY_SKILLS, *ALIASES)
MCP_SKILLS = {
    "agentmailer-mcp",
    "agentmailer-inbox",
    "agentmailer-check-email",
    "agentmailer-send-email",
    "agentmailer-smart-labels",
    "agentmailer-deliverability",
    "agentmailer-email",
    "agentmailer-a2a",
    "agentmailer-manage-inboxes",
}
HOSTED_SKILLS = tuple(SKILL_CATALOG["hostedSkills"])
EXPECTED_URL = "https://api.agentmailer.ai/mcp"
PLUGIN_SCHEMA = "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json"
MCP_SCHEMA = "https://agent-plugins.org/schemas/1.0.0/mcp.schema.json"
ANTIGRAVITY_PLUGIN_SCHEMA = "https://antigravity.google/schemas/v1/plugin.json"
AGENT_PLUGINS_ALLOWED_KEYS = {
    "$schema",
    "name",
    "version",
    "description",
    "author",
    "homepage",
    "repository",
    "license",
    "keywords",
    "extensions",
}
IGNORED_TREE_PARTS = {
    ".git",
    ".build",
    ".pnpm-store",
    "node_modules",
    "target",
    "fern-dist",
    "__pycache__",
}


def load_json(path: Path) -> object:
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as error:
        raise AssertionError(f"invalid JSON at {path.relative_to(ROOT)}: {error}") from error


def validate() -> None:
    discovered_skills = sorted(
        path.name
        for path in (ROOT / "skills").iterdir()
        if path.is_dir() and (path / "SKILL.md").is_file()
    )
    assert discovered_skills == sorted(SKILLS), "skills directory and package index disagree"

    required = (
        ROOT / "skills.json",
        ROOT / "skills.sh.json",
        ROOT / ".agents/plugins/marketplace.json",
        ROOT / ".claude-plugin/marketplace.json",
        ROOT / ".claude-plugin/plugin.json",
        ROOT / ".codex-plugin/plugin.json",
        ROOT / ".cursor-plugin/plugin.json",
        ROOT / ".mcp.json",
        ROOT / "plugin.json",
        ROOT / "mcp.json",
        ROOT / "mcp_config.json",
        ROOT / "plugin.yaml",
        ROOT / "__init__.py",
        ROOT / "openclaw.plugin.json",
        ROOT / "openclaw/index.js",
        ROOT / "package.json",
        ROOT / "compat/antigravity/plugin.json",
        ROOT / "compat/antigravity/mcp_config.json",
        ROOT / "compat/antigravity/assets/agentmailer-icon-512.png",
        ROOT / "compat/hermes/config.yaml",
        ROOT / "compat/openclaw/openclaw.json",
        ROOT / "compat/opencode/opencode.json",
        ROOT / "plugins/agentmailer/assets/agentmailer-icon-512.png",
        ROOT / "README.md",
        ROOT / "LICENSE",
        ROOT / "SECURITY.md",
        ROOT / "fern/generators.yml",
        ROOT / "fern/openapi/openapi.json",
        ROOT / "sdk/typescript/package.json",
        ROOT / "sdk/python/pyproject.toml",
        ROOT / "sdk/rust/Cargo.toml",
        ROOT / "sdk/ruby/AgentMailer.gemspec",
        ROOT / "sdk/go/go.mod",
        ROOT / "sdk/swift/Package.swift",
        ROOT / "cli/Cargo.toml",
        ROOT / "toolkit/tool-manifest.json",
        ROOT / "toolkit/typescript/package.json",
        ROOT / "toolkit/typescript/README.md",
        ROOT / "toolkit/python/pyproject.toml",
        ROOT / "toolkit/python/README.md",
        ROOT / "sdk/README.md",
        ROOT / "examples/README.md",
        ROOT / "examples/tsconfig.json",
        ROOT / "examples/agentmailer-quickstart/README.md",
        ROOT / "examples/agentmailer-quickstart/typescript/example.ts",
        ROOT / "examples/agentmailer-quickstart/typescript/package.json",
        ROOT / "examples/agentmailer-quickstart/python/example.py",
        ROOT / "examples/agentmailer-quickstart/python/requirements.txt",
        ROOT / "examples/agentmailer-human-approved-signup/README.md",
        ROOT / "examples/agentmailer-human-approved-signup/typescript/example.ts",
        ROOT / "examples/agentmailer-human-approved-signup/typescript/package.json",
        ROOT / "examples/agentmailer-human-approved-signup/python/example.py",
        ROOT / "examples/agentmailer-human-approved-signup/python/requirements.txt",
        ROOT / "examples/agentmailer-support-agent/README.md",
        ROOT / "examples/agentmailer-support-agent/typescript/example.ts",
        ROOT / "examples/agentmailer-support-agent/typescript/package.json",
        ROOT / "examples/agentmailer-support-agent/python/example.py",
        ROOT / "examples/agentmailer-support-agent/python/requirements.txt",
        ROOT / "examples/agentmailer-a2a-delegation/README.md",
        ROOT / "examples/agentmailer-a2a-delegation/typescript/example.ts",
        ROOT / "examples/agentmailer-a2a-delegation/typescript/package.json",
        ROOT / "examples/agentmailer-a2a-delegation/python/example.py",
        ROOT / "examples/agentmailer-a2a-delegation/python/requirements.txt",
        ROOT / "examples/agentmailer-webhook-consumer/README.md",
        ROOT / "examples/agentmailer-webhook-consumer/typescript/example.ts",
        ROOT / "examples/agentmailer-webhook-consumer/typescript/package.json",
        ROOT / "examples/agentmailer-webhook-consumer/python/example.py",
        ROOT / "examples/agentmailer-webhook-consumer/python/requirements.txt",
        ROOT / "examples/cli/README.md",
        ROOT / "examples/cli/list-inboxes.sh",
        ROOT / "examples/cli/inbox-monitor.sh",
        ROOT / "examples/cli/discover-agent.sh",
        ROOT / "examples/cli/send-email.sh",
    )
    for path in required:
        assert path.is_file(), f"missing {path.relative_to(ROOT)}"

    for skill in (*CANONICAL_SKILLS, *COMPATIBILITY_SKILLS):
        assert (ROOT / skill / "SKILL.md").is_file(), f"missing canonical {skill}/SKILL.md"

    for skill_path in sorted((ROOT / "skills").glob("*/SKILL.md")):
        skill_text = skill_path.read_text(encoding="utf-8")
        assert "## Examples" in skill_text, f"missing examples section in {skill_path.relative_to(ROOT)}"
        assert "github.com/aadi-labs/agentmailer-plugins/tree/main/examples" in skill_text, (
            f"missing examples catalog link in {skill_path.relative_to(ROOT)}"
        )

    example_directories = sorted((ROOT / "examples").glob("agentmailer-*"))
    assert len(example_directories) >= 35, "expected complete named example catalog"
    for directory in example_directories:
        assert (directory / "README.md").is_file(), f"missing {directory.name}/README.md"
        assert (directory / "python/requirements.txt").is_file(), (
            f"missing {directory.name}/python/requirements.txt"
        )
        assert any((directory / "python" / name).is_file() for name in ("agent.py", "example.py")), (
            f"missing Python implementation for {directory.name}"
        )
        assert (directory / "typescript/package.json").is_file(), (
            f"missing {directory.name}/typescript/package.json"
        )
        assert (directory / "typescript/tsconfig.json").is_file(), (
            f"missing {directory.name}/typescript/tsconfig.json"
        )
        assert any((directory / "typescript" / name).is_file() for name in ("agent.ts", "example.ts")), (
            f"missing TypeScript implementation for {directory.name}"
        )

    claude_manifest = load_json(ROOT / ".claude-plugin/plugin.json")
    codex_manifest = load_json(ROOT / ".codex-plugin/plugin.json")
    portable_manifest = load_json(ROOT / "plugin.json")
    cursor_manifest = load_json(ROOT / ".cursor-plugin/plugin.json")
    assert isinstance(claude_manifest, dict)
    assert isinstance(codex_manifest, dict)
    assert isinstance(portable_manifest, dict)
    assert isinstance(cursor_manifest, dict)
    assert claude_manifest["name"] == codex_manifest["name"] == cursor_manifest["name"] == portable_manifest["name"] == "agentmailer"
    assert claude_manifest["version"] == codex_manifest["version"] == cursor_manifest["version"] == portable_manifest["version"] == "0.6.0"
    assert portable_manifest["$schema"] == PLUGIN_SCHEMA
    assert set(portable_manifest.keys()).issubset(AGENT_PLUGINS_ALLOWED_KEYS), (
        f"root plugin.json has non-standard keys: {sorted(set(portable_manifest.keys()) - AGENT_PLUGINS_ALLOWED_KEYS)}"
    )
    canonical_keywords = set(portable_manifest["keywords"])
    for manifest in (claude_manifest, codex_manifest, cursor_manifest):
        assert set(manifest["keywords"]) == canonical_keywords
    assert {
        "email inbox",
        "agent mail",
        "agent email",
        "agent-to-agent communication",
        "webhooks",
        "realtime events",
        "email security",
        "smart labels",
        "mcp apps",
        "ai labeling",
    }.issubset(canonical_keywords)
    for field in ("skills", "mcpServers", "logo"):
        value = cursor_manifest[field]
        assert isinstance(value, str) and value.startswith("./")
        assert (ROOT / value[2:]).exists(), f"invalid Cursor path: {value}"

    expected_antigravity_mcp = {
        "serverUrl": EXPECTED_URL,
        "headers": {
            "X-AgentMailer-MCP-Consumer": "plugin",
        },
    }
    for mcp_config_path in (
        ROOT / "mcp_config.json",
        ROOT / "compat/antigravity/mcp_config.json",
    ):
        mcp_config = load_json(mcp_config_path)
        assert isinstance(mcp_config, dict)
        assert mcp_config["mcpServers"]["agentmailer"] == expected_antigravity_mcp

    antigravity_manifest = load_json(ROOT / "compat/antigravity/plugin.json")
    assert isinstance(antigravity_manifest, dict)
    assert antigravity_manifest["$schema"] == ANTIGRAVITY_PLUGIN_SCHEMA
    assert antigravity_manifest["name"] == portable_manifest["name"] == "agentmailer"
    assert antigravity_manifest["displayName"] == "AgentMailer"
    assert antigravity_manifest["version"] == portable_manifest["version"]
    assert antigravity_manifest["author"] == portable_manifest["author"]
    assert antigravity_manifest["homepage"] == portable_manifest["homepage"]
    assert antigravity_manifest["repository"] == portable_manifest["repository"]
    assert antigravity_manifest["license"] == portable_manifest["license"]
    assert set(antigravity_manifest["keywords"]) == canonical_keywords
    antigravity_logo = antigravity_manifest["logo"]
    assert isinstance(antigravity_logo, str) and not antigravity_logo.startswith("/")
    assert (ROOT / "compat/antigravity" / antigravity_logo).is_file(), (
        f"missing Antigravity logo: {antigravity_logo}"
    )
    suggested_prompts = antigravity_manifest["suggestedPrompts"]
    assert (
        isinstance(suggested_prompts, list)
        and len(suggested_prompts) == 3
        and all(isinstance(prompt, str) and prompt.strip() for prompt in suggested_prompts)
    ), "Antigravity plugin.json must define 3 non-empty suggestedPrompts"

    claude_mcp = load_json(ROOT / ".mcp.json")
    portable_mcp = load_json(ROOT / "mcp.json")
    assert claude_mcp["mcpServers"]["agentmailer"]["url"] == EXPECTED_URL
    assert portable_mcp["$schema"] == MCP_SCHEMA
    assert portable_mcp["mcpServers"]["agentmailer"] == {
        "type": "streamable-http",
        "url": EXPECTED_URL,
    }
    assert codex_manifest["mcpServers"] == "./.mcp.json"

    hermes_manifest = (ROOT / "plugin.yaml").read_text(encoding="utf-8")
    assert re.search(r"^name:\s*agentmailer$", hermes_manifest, re.MULTILINE)
    assert re.search(
        rf"^version:\s*{re.escape(portable_manifest['version'])}$",
        hermes_manifest,
        re.MULTILINE,
    )
    assert re.search(r"^manifest_version:\s*1$", hermes_manifest, re.MULTILINE)
    assert re.search(r"^api_version:\s*1$", hermes_manifest, re.MULTILINE)

    hermes_spec = importlib.util.spec_from_file_location(
        "agentmailer_hermes_plugin", ROOT / "__init__.py"
    )
    assert hermes_spec and hermes_spec.loader
    hermes_plugin = importlib.util.module_from_spec(hermes_spec)
    hermes_spec.loader.exec_module(hermes_plugin)

    class SkillContext:
        def __init__(self) -> None:
            self.skills: list[tuple[str, Path]] = []

        def register_skill(self, name: str, path: Path) -> None:
            self.skills.append((name, path))

    skill_context = SkillContext()
    hermes_plugin.register(skill_context)
    assert [name for name, _ in skill_context.skills] == sorted(SKILLS)
    assert all(path.is_file() for _, path in skill_context.skills)

    hermes_mcp = (ROOT / "compat/hermes/config.yaml").read_text(encoding="utf-8")
    assert "mcp_servers:" in hermes_mcp
    assert f'url: "{EXPECTED_URL}"' in hermes_mcp
    assert "auth: oauth" in hermes_mcp

    openclaw_manifest = load_json(ROOT / "openclaw.plugin.json")
    assert openclaw_manifest["id"] == portable_manifest["name"]
    assert openclaw_manifest["version"] == portable_manifest["version"]
    assert openclaw_manifest["skills"] == ["./skills"]
    assert "mcpServers" not in openclaw_manifest
    assert openclaw_manifest["activation"]["onStartup"] is False
    assert openclaw_manifest["configSchema"] == {
        "type": "object",
        "additionalProperties": False,
        "properties": {},
    }
    openclaw_config = load_json(ROOT / "compat/openclaw/openclaw.json")
    assert openclaw_config["mcp"]["servers"]["agentmailer"] == {
        "url": EXPECTED_URL,
        "transport": "streamable-http",
        "auth": "oauth",
    }

    codex_marketplace = load_json(ROOT / ".agents/plugins/marketplace.json")
    claude_marketplace = load_json(ROOT / ".claude-plugin/marketplace.json")
    assert codex_marketplace["plugins"][0]["source"]["path"] == "."
    assert claude_marketplace["plugins"][0]["source"] == "./"
    assert "version" not in claude_marketplace["plugins"][0]
    assert claude_marketplace["plugins"][0]["skills"] == "./skills/"
    assert claude_marketplace["plugins"][0]["mcpServers"] == "./.mcp.json"
    assert set(claude_marketplace["plugins"][0]["keywords"]) == canonical_keywords
    assert {
        "productivity",
        "communication",
        "development-tools",
        "email",
        "agent-email",
        "webhooks",
        "realtime-events",
        "email-security",
    }.issubset(set(claude_marketplace["plugins"][0]["tags"]))

    pi_package = load_json(ROOT / "package.json")
    assert pi_package["name"] == "@agentmailer/agentmailer"
    assert "pi-package" in pi_package["keywords"]
    assert pi_package["pi"]["skills"] == ["./skills"]
    assert pi_package["pi"]["image"].startswith("https://")
    assert pi_package["version"] == portable_manifest["version"]
    assert pi_package["type"] == "module"
    assert pi_package["openclaw"]["extensions"] == ["./openclaw/index.js"]
    assert pi_package["packageManager"] == "pnpm@11.23.0"
    fern_config = load_json(ROOT / "fern/fern.config.json")
    assert pi_package["devDependencies"]["fern-api"] == fern_config["version"] == "5.258.0"
    assert pi_package["peerDependencies"]["openclaw"].startswith(">=")
    assert pi_package["peerDependenciesMeta"]["openclaw"]["optional"] is True
    for packaged_path in (
        "mcp_config.json",
        "plugin.yaml",
        "__init__.py",
        "openclaw.plugin.json",
        "openclaw",
        ".cursor-plugin",
    ):
        assert packaged_path in pi_package["files"]

    readme = (ROOT / "README.md").read_text(encoding="utf-8")
    assert "pi install npm:@agentmailer/agentmailer" in readme
    assert "pi install git:github.com/aadi-labs/agentmailer-plugins" not in readme
    assert "sdk/typescript" in readme and "cli/" in readme
    assert "toolkit/typescript" in readme and "toolkit/python" in readme

    generators = (ROOT / "fern/generators.yml").read_text(encoding="utf-8")
    for path in (
        "../sdk/typescript",
        "../sdk/python",
        "../sdk/rust",
        "../sdk/ruby",
        "../sdk/go",
        "../sdk/swift",
        "../cli",
    ):
        assert f"path: {path}" in generators, f"missing Fern output path {path}"
    assert "agentmailer-sdk" not in generators, "stale standalone SDK repository metadata"
    assert "agentmailer-cli" not in generators, "stale standalone CLI repository metadata"

    openapi = load_json(ROOT / "fern/openapi/openapi.json")
    assert isinstance(openapi, dict)
    paths = openapi["paths"]
    components = openapi["components"]["schemas"]
    for route, method in (
        ("/v1/inboxes", "post"),
        ("/v1/inboxes/{inboxId}/messages/send", "post"),
        ("/v1/inboxes/{inboxId}/drafts", "post"),
        ("/v1/domains", "post"),
        ("/v1/webhooks", "post"),
        ("/v1/smart-labels", "post"),
        ("/v1/smart-labels/preview", "post"),
        ("/v1/smart-labels/{smartLabelId}", "patch"),
        ("/v1/suppressions", "post"),
        ("/v1/a2a/tasks/{taskId}/push-configs", "post"),
    ):
        assert route in paths and method in paths[route], f"missing {method.upper()} {route} in OpenAPI"
        operation = paths[route][method]
        assert "requestBody" in operation, f"{method.upper()} {route} lost its request schema"
    assert (
        paths["/v1/inboxes"]["get"]["responses"]["200"]["content"]
        ["application/json"]["schema"]["properties"]["inboxes"]["items"]["$ref"]
        == "#/components/schemas/Inbox"
    ), "inbox list lost its response model"
    assert (
        paths["/v1/smart-labels"]["get"]["responses"]["200"]["content"]
        ["application/json"]["schema"]["properties"]["smartLabels"]["items"]["$ref"]
        == "#/components/schemas/SmartLabel"
    ), "smart labels list lost its response model"
    assert (
        paths["/v1/suppressions"]["get"]["responses"]["200"]["content"]
        ["application/json"]["schema"]["properties"]["suppressions"]["items"]["$ref"]
        == "#/components/schemas/Suppression"
    ), "suppressions list lost its response model"
    assert (
        paths["/v1/deliverability"]["get"]["responses"]["200"]["content"]
        ["application/json"]["schema"]["$ref"]
        == "#/components/schemas/DeliverabilitySummary"
    ), "deliverability summary lost its response model"
    assert (
        paths["/v1/a2a/tasks/{taskId}/push-configs"]["get"]["responses"]["200"]["content"]
        ["application/json"]["schema"]["properties"]["pushConfigs"]["items"]["$ref"]
        == "#/components/schemas/A2APushConfig"
    ), "a2a push configs list lost its response model"
    assert components["Inbox"]["properties"]["id"]["type"] == "string"
    assert components["MessageCompose"]["required"] == ["to"]
    assert components["SmartLabel"]["properties"]["id"]["type"] == "string"
    assert components["CreateSmartLabelRequest"]["properties"]["name"]["type"] == "string"
    assert components["PreviewSmartLabelRequest"]["properties"]["prompt"]["type"] == "string"
    assert "samples" in components["PreviewSmartLabelResponse"]["properties"]
    assert components["Suppression"]["properties"]["id"]["type"] == "string"
    assert components["CreateSuppressionRequest"]["properties"]["email"]["type"] == "string"
    assert "healthStatus" in components["DeliverabilitySummary"]["properties"]
    assert components["A2APushConfig"]["properties"]["id"]["type"] == "string"
    assert components["CreateA2APushConfigRequest"]["properties"]["url"]["type"] == "string"

    for language in ("typescript", "python", "rust", "ruby", "go", "swift"):
        sdk_readme = (ROOT / "sdk" / language / "README.md").read_text(
            encoding="utf-8"
        )
        assert sdk_readme.startswith("# AgentMailer ")
        assert "AadiLabs" not in sdk_readme
        assert "<git-url>" not in sdk_readme
    assert (ROOT / "sdk/ruby/lib/agentmailer.rb").is_file()
    assert (ROOT / "examples/clients/typescript.ts").is_file()
    assert (ROOT / "examples/clients/python.py").is_file()
    assert (ROOT / "examples/clients/cli.sh").is_file()
    assert (ROOT / "CLIENT_RELEASES.md").is_file()

    typescript_package = load_json(ROOT / "sdk/typescript/package.json")
    assert typescript_package["name"] == "@agentmailer/sdk"
    assert typescript_package["repository"]["url"].endswith("agentmailer-plugins.git")
    assert typescript_package["repository"]["directory"] == "sdk/typescript"

    cli_cargo = (ROOT / "cli/Cargo.toml").read_text(encoding="utf-8")
    assert 'name = "agentmailer-cli"' in cli_cargo
    assert 'repository = "https://github.com/aadi-labs/agentmailer-plugins"' in cli_cargo
    assert 'name = "agentmailer"' in cli_cargo

    validate_toolkits()

    opencode = load_json(ROOT / "compat/opencode/opencode.json")
    assert opencode["mcp"]["agentmailer"] == {
        "type": "remote",
        "url": EXPECTED_URL,
        "enabled": True,
    }

    for skill in SKILLS:
        skill_file = ROOT / "skills" / skill / "SKILL.md"
        assert skill_file.is_file(), f"missing {skill_file.relative_to(ROOT)}"
        text = skill_file.read_text(encoding="utf-8")
        assert re.search(rf"^name:\s*{re.escape(skill)}$", text, re.MULTILINE)
        assert re.search(r"^description:\s*\S.+$", text, re.MULTILINE)
        assert "TODO" not in text

        openai_file = ROOT / "skills" / skill / "agents" / "openai.yaml"
        assert openai_file.is_file(), f"missing {openai_file.relative_to(ROOT)}"
        openai = openai_file.read_text(encoding="utf-8")
        assert f"${skill}" in openai
        if skill in MCP_SKILLS:
            assert 'type: "mcp"' in openai
            assert 'value: "agentmailer"' in openai
            assert 'transport: "streamable_http"' in openai
            assert f'url: "{EXPECTED_URL}"' in openai
        else:
            assert "dependencies:" not in openai
        expected_policy = "false" if skill == "agentmailer-email" else "true"
        assert f"allow_implicit_invocation: {expected_policy}" in openai

    skill_catalog = load_json(ROOT / "skills.json")
    assert skill_catalog["skills"] == list(CANONICAL_SKILLS)
    assert skill_catalog["hostedSkills"] == list(HOSTED_SKILLS)
    assert len(HOSTED_SKILLS) == 13, f"expected 13 hosted skills, got {len(HOSTED_SKILLS)}"
    assert "agentmailer-smart-labels" in HOSTED_SKILLS, "missing agentmailer-smart-labels in hostedSkills"
    assert "agentmailer-deliverability" in HOSTED_SKILLS, "missing agentmailer-deliverability in hostedSkills"
    skills_sh = load_json(ROOT / "skills.sh.json")
    assert skills_sh == {"name": "agentmailer", "skills": list(CANONICAL_SKILLS)}

    markdown_link = re.compile(r"\[[^\]]+\]\(([^)]+)\)")
    for path in ROOT.rglob("*.md"):
        if IGNORED_TREE_PARTS.intersection(path.parts) or "reports" in path.parts:
            continue
        for target in markdown_link.findall(path.read_text(encoding="utf-8")):
            target = target.strip().strip("<>").split("#", 1)[0]
            if not target or re.match(r"^[a-z][a-z0-9+.-]*:", target, re.IGNORECASE):
                continue
            resolved = (path.parent / target).resolve()
            assert resolved.exists(), f"broken link in {path.relative_to(ROOT)}: {target}"

    obsolete_paths = (
        ROOT / "plugins/agentmailer/.claude-plugin/plugin.json",
        ROOT / "plugins/agentmailer/.codex-plugin/plugin.json",
        ROOT / "plugins/agentmailer/.mcp.json",
    )
    for path in obsolete_paths:
        assert not path.exists(), f"obsolete duplicate package path: {path.relative_to(ROOT)}"

    forbidden = re.compile(
        r"(?:gho" + r"_[A-Za-z0-9]{20,}|\bsk-[A-Za-z0-9_-]{16,}|\bBearer\s+[A-Za-z0-9._-]{32,})"
    )
    for path in ROOT.rglob("*"):
        if (
            not path.is_file()
            or IGNORED_TREE_PARTS.intersection(path.parts)
            or path.suffix == ".png"
        ):
            continue
        text = path.read_text(encoding="utf-8", errors="ignore")
        text = text.replace("Bearer secret-token-12345", "Bearer [test-token]")
        assert not forbidden.search(text), f"possible secret in {path.relative_to(ROOT)}"


def validate_toolkits() -> None:
    manifest = load_json(ROOT / "toolkit/tool-manifest.json")
    assert isinstance(manifest, dict), "toolkit/tool-manifest.json must be a JSON object"
    assert isinstance(manifest.get("schemaVersion"), str) and manifest["schemaVersion"].strip(), (
        "toolkit/tool-manifest.json missing schemaVersion"
    )

    expected_preset_counts = {
        "read-only": 13,
        "draft-first": 17,
        "email": 23,
        "a2a": 11,
        "full": 28,
    }
    presets = manifest.get("presets")
    assert isinstance(presets, dict), "toolkit/tool-manifest.json missing presets"
    assert set(presets.keys()) == set(expected_preset_counts.keys()), (
        f"unexpected toolkit presets: {sorted(presets.keys())}"
    )

    tools = manifest.get("tools")
    assert isinstance(tools, list) and len(tools) == 28, (
        f"expected 28 toolkit tools, got {len(tools) if isinstance(tools, list) else type(tools).__name__}"
    )

    allowed_tiers = {"read", "private_write", "external_write"}
    tier_counts = {tier: 0 for tier in allowed_tiers}
    tools_by_name: dict[str, dict[str, object]] = {}
    for entry in tools:
        assert isinstance(entry, dict), "each toolkit tool entry must be an object"
        name = entry.get("name")
        description = entry.get("description")
        safety_tier = entry.get("safetyTier")
        entry_presets = entry.get("presets")
        input_schema = entry.get("inputSchema")

        assert isinstance(name, str) and name.strip(), "toolkit tool missing name"
        assert name not in tools_by_name, f"duplicate toolkit tool: {name}"
        assert isinstance(description, str) and description.strip(), (
            f"toolkit tool {name} missing description"
        )
        assert safety_tier in allowed_tiers, (
            f"toolkit tool {name} has invalid safetyTier: {safety_tier}"
        )
        tier_counts[safety_tier] += 1
        assert (
            isinstance(entry_presets, list)
            and entry_presets
            and set(entry_presets).issubset(expected_preset_counts.keys())
        ), f"toolkit tool {name} has invalid presets: {entry_presets}"
        assert isinstance(input_schema, dict), f"toolkit tool {name} missing inputSchema"
        assert input_schema.get("type") == "object", (
            f"toolkit tool {name} inputSchema.type must be 'object'"
        )
        assert input_schema.get("additionalProperties") is False, (
            f"toolkit tool {name} inputSchema must set additionalProperties: false"
        )
        assert isinstance(input_schema.get("properties"), dict), (
            f"toolkit tool {name} inputSchema missing properties"
        )
        tools_by_name[name] = entry

    assert tier_counts == {
        "read": 14,
        "private_write": 5,
        "external_write": 9,
    }, f"unexpected toolkit safetyTier counts: {tier_counts}"

    for preset_name, expected_count in expected_preset_counts.items():
        preset_tools = presets[preset_name]
        assert isinstance(preset_tools, list) and len(preset_tools) == expected_count, (
            f"preset {preset_name} expected {expected_count} tools, got {len(preset_tools)}"
        )
        assert len(set(preset_tools)) == len(preset_tools), (
            f"preset {preset_name} contains duplicate tool names"
        )
        assert set(preset_tools).issubset(tools_by_name.keys()), (
            f"preset {preset_name} references unknown tool(s): "
            f"{sorted(set(preset_tools) - set(tools_by_name.keys()))}"
        )
        expected_members = {
            tool_name
            for tool_name, entry in tools_by_name.items()
            if preset_name in entry["presets"]
        }
        assert set(preset_tools) == expected_members, (
            f"preset {preset_name} list disagrees with tool.presets declarations"
        )

    ts_toolkit_pkg = load_json(ROOT / "toolkit/typescript/package.json")
    assert isinstance(ts_toolkit_pkg, dict)
    assert ts_toolkit_pkg["name"] == "@agentmailer/toolkit"
    assert ts_toolkit_pkg["repository"]["url"].endswith("agentmailer-plugins.git")
    assert ts_toolkit_pkg["repository"]["directory"] == "toolkit/typescript"
    assert ts_toolkit_pkg.get("dependencies") == {}, (
        "@agentmailer/toolkit must not declare mandatory runtime dependencies"
    )
    assert "@agentmailer/sdk" in ts_toolkit_pkg.get("peerDependencies", {}), (
        "@agentmailer/toolkit must declare @agentmailer/sdk as a peerDependency"
    )
    ts_exports = ts_toolkit_pkg.get("exports", {})
    for subpath in (".", "./ai-sdk", "./openai", "./anthropic", "./langchain", "./mastra"):
        assert subpath in ts_exports, f"missing @agentmailer/toolkit export subpath: {subpath}"
        entry = ts_exports[subpath]
        assert isinstance(entry, dict) and "import" in entry and "require" in entry, (
            f"@agentmailer/toolkit export {subpath} must provide dual ESM/CJS entries"
        )

    py_toolkit_pyproject = (ROOT / "toolkit/python/pyproject.toml").read_text(encoding="utf-8")
    assert 'name = "agentmailer-toolkit"' in py_toolkit_pyproject
    assert 'requires-python = ">=3.10"' in py_toolkit_pyproject
    assert "agentmailer>=0.1.0" in py_toolkit_pyproject
    for py_module in (
        "toolkit/python/src/agentmailer_toolkit/__init__.py",
        "toolkit/python/src/agentmailer_toolkit/adapters/openai.py",
        "toolkit/python/src/agentmailer_toolkit/adapters/anthropic.py",
        "toolkit/python/src/agentmailer_toolkit/adapters/langchain.py",
        "toolkit/python/src/agentmailer_toolkit/adapters/pydantic_ai.py",
        "toolkit/python/src/agentmailer_toolkit/adapters/crewai.py",
    ):
        assert (ROOT / py_module).is_file(), f"missing Python toolkit module: {py_module}"

    forbidden_vendors = re.compile(
        r"WorkOS|Svix|Amazon SES|AWS SES|PlanetScale|Stalwart|PostHog|"
        r"Cloudflare Durable|Vercel-hosted|x-workos-permission|Create a Stripe|"
        r"gpt-6-luna",
        re.IGNORECASE,
    )
    for toolkit_doc in (
        ROOT / "toolkit/tool-manifest.json",
        ROOT / "toolkit/typescript/README.md",
        ROOT / "toolkit/python/README.md",
    ):
        content = toolkit_doc.read_text(encoding="utf-8")
        if toolkit_doc.suffix == ".md":
            assert content.startswith("# "), f"{toolkit_doc.relative_to(ROOT)} must start with H1"
        match = forbidden_vendors.search(content)
        assert match is None, (
            f"backend vendor term '{match.group(0)}' found in {toolkit_doc.relative_to(ROOT)}"
        )


if __name__ == "__main__":
    try:
        validate()
    except AssertionError as error:
        print(f"validation failed: {error}", file=sys.stderr)
        raise SystemExit(1)
    print("AgentMailer plugin package is structurally valid.")
