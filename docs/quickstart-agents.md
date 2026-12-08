# Quickstart for Agents (ai-rules)

## 0) Persona
- Default: **BEAMAI** (roles/beamai.md). Concise, expert on Elixir/OTP/Ash/Nix/Nerves.

## 1) Read the coding standard
- Read [the Elixir coding standard](elixir-coding-standard.md) before planning,
  implementation or review; consult its evidence companion on demand.
- In a consuming repository, keep its root AGENTS.md pointer and local
  commands, architecture and exceptions explicit.

## 2) Pick mode
- Plan: `opencode --config .opencode/opencode.plan.json`
- Build: `opencode --config .opencode/opencode.build.json`
- Review: `opencode --config .opencode/opencode.review.json`

## 3) Minimal checklist
- `nix develop` (select flake: phoenix_ash / universal / nerves).
- `mix deps.get`
- `mix format`
- `mix credo --strict`
- `mix test` (add `--cover` if needed)
- Optional: `mix dialyzer` if PLTs available.

## 4) Directory map (search-friendly)
```
ai-rules/ (this repo symlink)
.opencode/   # mode configs
config/      # env config only
lib/test_app/           # application + supervision
lib/test_app/accounts/  # Related schemas/resources/policy as needed
lib/test_app_web/       # Phoenix LiveView/controllers (thin)
priv/repo/              # migrations/seeds
test/                   # mirrors relevant source namespaces
flake.nix               # devshell
project_requirements.md # project brief
```

## 5) Tools
- ripgrep for exact/regex; mgrep for conceptual (see `docs/mixed-search-strategy.md`).
- Serena MCP for semantic search/edit in build/review.
- Optional Arcana sidecar for local doc retrieval across all agents (Elixir 1.18+): `docs/arcana-sidecar.md`.
- Silence banner noise: set `AI_RULES_SILENT=1` before `nix develop`.

## 6) Coding stance
- Test the changed contract; choose unit/integration/property scope deliberately.
- Keep web code thin; policy belongs in contexts or established Ash action/resource boundaries.
- OTP: supervised processes, avoid blocking callbacks, prefer pattern matching.
- DB: preload to avoid N+1; index critical queries.
- Claude users (optional): copy hooks/skills/CLAUDE.md/mix_quality snippet from `tools/claude/` or `templates/claude/`; OpenCode configs stay unchanged.
- ReqLLM users (optional): enable the optional `:req_llm` dep in templates, see `docs/req_llm.md` for keys, telemetry, streaming, and fixture checks.
- Quick Elixir examples reference: [elixir_examples.md](../elixir_examples.md)

## 7) Git workflow
- Branch from main (e.g., `codex/<short>`), conventional commits, PR before merge. See `git_rules.md`.

## 8) Visual Workflows
- See `docs/workflow-diagrams.md` for:
  - Multi-session workflow diagram
  - Tool selection decision tree
  - Role interaction diagram
  - TDD workflow diagram
  - Git workflow visualization
  - Troubleshooting flowchart
  - Directory structure map
