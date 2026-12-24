from __future__ import annotations

import contextlib
import importlib.util
import io
import json
import re
import shutil
import tempfile
import unittest
from pathlib import Path


SOURCE_ROOT = Path(__file__).resolve().parents[1]


class SkillsToolingTests(unittest.TestCase):
    def setUp(self) -> None:
        self.temporary_directory = tempfile.TemporaryDirectory()
        self.repository = Path(self.temporary_directory.name) / "repository"
        (self.repository / "scripts").mkdir(parents=True)
        shutil.copy2(SOURCE_ROOT / "skills.json", self.repository / "skills.json")
        shutil.copy2(SOURCE_ROOT / "scripts/skills.py", self.repository / "scripts/skills.py")
        catalog = json.loads((SOURCE_ROOT / "skills.json").read_text(encoding="utf-8"))
        for name in (*catalog["skills"], *catalog.get("compatibilitySkills", [])):
            shutil.copytree(SOURCE_ROOT / name, self.repository / name)

        specification = importlib.util.spec_from_file_location(
            f"agentmailer_skills_{id(self)}", self.repository / "scripts/skills.py"
        )
        assert specification and specification.loader
        self.tooling = importlib.util.module_from_spec(specification)
        specification.loader.exec_module(self.tooling)

    def tearDown(self) -> None:
        self.temporary_directory.cleanup()

    def call_build(self, *, check: bool = False) -> int:
        with contextlib.redirect_stdout(io.StringIO()):
            return self.tooling.build(check=check)

    def test_build_is_deterministic_and_detects_export_drift(self) -> None:
        self.assertEqual(self.call_build(), 0)
        self.assertEqual(self.call_build(check=True), 0)

        exported = self.repository / "skills/agentmailer/SKILL.md"
        exported.write_text(exported.read_text(encoding="utf-8") + "\ndrift\n", encoding="utf-8")
        self.assertEqual(self.call_build(check=True), 1)
        self.assertEqual(self.call_build(), 0)
        self.assertEqual(self.call_build(check=True), 0)

    def test_aliases_have_their_own_skill_identity(self) -> None:
        self.assertEqual(self.call_build(), 0)
        alias = (self.repository / "agentmailer-sdk/SKILL.md").read_text(encoding="utf-8")
        self.assertIn("\nname: agentmailer-sdk\n", alias)
        self.assertNotIn("\nname: agentmailer\n", alias)
        openai = (
            self.repository / "agentmailer-sdk/agents/openai.yaml"
        ).read_text(encoding="utf-8")
        self.assertIn("$agentmailer-sdk", openai)

    def test_public_guidance_does_not_expose_backend_vendors(self) -> None:
        catalog = json.loads((SOURCE_ROOT / "skills.json").read_text(encoding="utf-8"))
        public_files = [
            SOURCE_ROOT / "README.md",
            SOURCE_ROOT / "fern/openapi/openapi.json",
            SOURCE_ROOT / "cli/cli/agentmailer/openapi0.json",
            SOURCE_ROOT / "cli/reference.md",
            SOURCE_ROOT / "toolkit/tool-manifest.json",
            SOURCE_ROOT / "toolkit/typescript/README.md",
            SOURCE_ROOT / "toolkit/python/README.md",
        ]
        for name in (*catalog["skills"], *catalog.get("compatibilitySkills", [])):
            public_files.extend((SOURCE_ROOT / name).rglob("*.md"))

        forbidden = re.compile(
            r"WorkOS|Svix|Amazon SES|AWS SES|PlanetScale|Stalwart|PostHog|"
            r"Cloudflare Durable|Vercel-hosted|x-workos-permission|Create a Stripe|"
            r"gpt-6-luna",
            re.IGNORECASE,
        )
        leaks = []
        for path in public_files:
            match = forbidden.search(path.read_text(encoding="utf-8"))
            if match:
                leaks.append(f"{path.relative_to(SOURCE_ROOT)}: {match.group(0)}")

        self.assertEqual(leaks, [])

    def test_hosted_skills_include_all_thirteen_canonical_skills(self) -> None:
        catalog = json.loads((SOURCE_ROOT / "skills.json").read_text(encoding="utf-8"))
        self.assertIn("agentmailer-smart-labels", catalog["skills"])
        self.assertIn("agentmailer-smart-labels", catalog["hostedSkills"])
        self.assertIn("agentmailer-deliverability", catalog["skills"])
        self.assertIn("agentmailer-deliverability", catalog["hostedSkills"])
        self.assertEqual(len(catalog["skills"]), 13)
        self.assertEqual(len(catalog["hostedSkills"]), 13)
        self.assertEqual(set(catalog["hostedSkills"]), set(catalog["skills"]))

    def test_agentmailer_mcp_documents_mcp_apps_prompts_skills_and_cross_host_setup(
        self,
    ) -> None:
        mcp_skill = (SOURCE_ROOT / "agentmailer-mcp/SKILL.md").read_text(encoding="utf-8")
        for expected in (
            "ui://agentmailer/",
            "open_agentmailer_inbox",
            "io.modelcontextprotocol/skills",
            "directoryRead",
            "https://api.agentmailer.ai/docs/mcp",
            "triage_inbox",
            "draft_reply",
            "setup_smart_label",
            "a2a_delegate",
            "check_connection_health",
            "agentmailer://",
            "Antigravity",
            "Claude",
            "ChatGPT",
            "Codex",
            "Cursor",
            "Grok",
            "Pi",
            "Muse",
            "OpenClaw",
            "OpenCode",
            "Hermes",
        ):
            self.assertIn(expected, mcp_skill)

    def test_smart_labels_skill_covers_workflow_gates_and_examples(self) -> None:
        skill_dir = SOURCE_ROOT / "agentmailer-smart-labels"
        skill_md = (skill_dir / "SKILL.md").read_text(encoding="utf-8")
        for expected in (
            "name: agentmailer-smart-labels",
            "smart_labels_upgrade_required",
            "smart_label_limit_reached",
            "smart_label_exists",
            "preview_smart_label",
            "create_smart_label",
            "minConfidence",
            "labels:read",
            "messages:read",
            "ui://agentmailer/smart-labels-v1.html",
            "Invoices",
            "Urgent",
            "Bugs",
            "Meetings",
            "News",
            "Receipts",
            "## Examples",
            "github.com/aadi-labs/agentmailer-plugins/tree/main/examples",
        ):
            self.assertIn(expected, skill_md)

        openai_yaml = (skill_dir / "agents/openai.yaml").read_text(encoding="utf-8")
        self.assertIn("$agentmailer-smart-labels", openai_yaml)
        self.assertIn('type: "mcp"', openai_yaml)
        self.assertIn("allow_implicit_invocation: true", openai_yaml)

        tools_ref = (skill_dir / "references/smart-labels-tools.md").read_text(
            encoding="utf-8"
        )
        for tool in (
            "list_smart_labels",
            "get_smart_label",
            "create_smart_label",
            "update_smart_label",
            "delete_smart_label",
            "preview_smart_label",
        ):
            self.assertIn(tool, tools_ref)

    def test_deliverability_skill_covers_suppressions_diagnostics_and_examples(self) -> None:
        skill_dir = SOURCE_ROOT / "agentmailer-deliverability"
        skill_md = (skill_dir / "SKILL.md").read_text(encoding="utf-8")
        for expected in (
            "name: agentmailer-deliverability",
            "recipient_suppressed",
            "hard_bounce",
            "complaint",
            "get_deliverability_summary",
            "list_suppressions",
            "create_suppression",
            "delete_suppression",
            "lists:read",
            "lists:write",
            "metrics:read",
            "api_key_scope_forbidden",
            "## Examples",
            "github.com/aadi-labs/agentmailer-plugins/tree/main/examples",
        ):
            self.assertIn(expected, skill_md)

        openai_yaml = (skill_dir / "agents/openai.yaml").read_text(encoding="utf-8")
        self.assertIn("$agentmailer-deliverability", openai_yaml)
        self.assertIn('type: "mcp"', openai_yaml)
        self.assertIn("allow_implicit_invocation: true", openai_yaml)

        tools_ref = (skill_dir / "references/deliverability-tools.md").read_text(
            encoding="utf-8"
        )
        for tool in (
            "get_deliverability_summary",
            "list_suppressions",
            "create_suppression",
            "delete_suppression",
        ):
            self.assertIn(tool, tools_ref)

    def test_toolkit_skill_covers_packages_presets_guardrails_and_adapters(
        self,
    ) -> None:
        skill_dir = SOURCE_ROOT / "agentmailer-toolkit"
        skill_md = (skill_dir / "SKILL.md").read_text(encoding="utf-8")
        for expected in (
            "name: agentmailer-toolkit",
            "@agentmailer/toolkit",
            "agentmailer-toolkit",
            "read-only",
            "draft-first",
            "email",
            "a2a",
            "full",
            "lockInbox",
            "onBeforeExternalWrite",
            "Vercel AI SDK",
            "OpenAI",
            "Anthropic",
            "LangChain",
            "Mastra",
            "PydanticAI",
            "CrewAI",
            "## Examples",
            "github.com/aadi-labs/agentmailer-plugins/tree/main/examples",
        ):
            self.assertIn(expected, skill_md)

        frameworks_ref = (skill_dir / "references/frameworks.md").read_text(
            encoding="utf-8"
        )
        for expected in (
            "@agentmailer/toolkit/ai-sdk",
            "@agentmailer/toolkit/openai",
            "@agentmailer/toolkit/anthropic",
            "@agentmailer/toolkit/langchain",
            "@agentmailer/toolkit/mastra",
            "agentmailer_toolkit.adapters.openai",
            "agentmailer_toolkit.adapters.anthropic",
            "agentmailer_toolkit.adapters.langchain",
            "agentmailer_toolkit.adapters.pydantic_ai",
            "agentmailer_toolkit.adapters.crewai",
            "lockInbox",
            "lock_inbox",
            "onBeforeExternalWrite",
            "on_before_external_write",
        ):
            self.assertIn(expected, frameworks_ref)


if __name__ == "__main__":
    unittest.main()
