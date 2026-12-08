# ai-rules relevance assessment — 2026-09-08

This is a historical assessment of the checkout inspected on 2026-09-08,
not a current audit. Counts and runtime comparisons describe that snapshot.
The [Elixir coding standard](elixir-coding-standard.md) added in December
provides the current starting point for coding guidance; proposed follow-up
work below should be checked against the present tree before implementation.

## Verdict

`ai-rules` remains relevant. Its BEAM-specific operating knowledge is the durable value; it should be evolved through curation rather than replaced by a generic AI-development workflow.

The repository has been actively consolidated through March 2026 and already contains a strong June currency audit. Its main issues are stale agent-runtime positioning, an overly large default knowledge surface, and examples that need verification—not an obsolete architectural premise.

## Assessment

| Area | Assessment |
| --- | --- |
| Core `AGENTS.md` | Keep; it is compact, tool-agnostic, and BEAM-aware. |
| Elixir/Phoenix/Ash/Nerves focus | Keep; make framework choices less prescriptive where appropriate. |
| Skills corpus | Curate and verify; 36 skills / roughly 88k words should not be loaded broadly. |
| Documentation corpus | Keep as retrieval-only reference; roughly 234k words is too large for default context. |
| OpenCode-centric runtime design | Demote OpenCode to one supported runtime. |
| Codex / Claude / Pi support | Make these first-class runtime overlays. |
| Code examples | Audit and compile/test before treating them as canonical. |

## What remains valuable

- A compact operating guide that prioritizes read-only discovery, small testable changes, and review of correctness before performance/readability.
- BEAM-focused guardrails: OTP process boundaries, supervised tests, avoiding timing sleeps, N+1 awareness, and explicit concurrency choices.
- Domain material for Phoenix, LiveView, Ecto, Ash, Nerves, distributed systems, Nix, and local-model workflows.
- An architecture that separates stable, tool-neutral rules from runtime-specific integration details.

## Main gaps

### Agent harness positioning

The README still declares OpenCode the primary runtime and describes Claude/Cursor as secondary. That was reasonable in early 2026, but it no longer reflects current agent capabilities. Reposition the project as a local-first, vendor-portable BEAM rules layer for Codex, Claude Code, Pi, OpenCode, and local MCP/code-intelligence tools.

Replace the broad `subscription-free` promise with language such as: "local-first and vendor-portable; usable with free/open-source local tools and compatible with paid runtimes or providers when chosen."

### Context management

The repository is an excellent reference corpus, but it is not an effective default prompt. Modern harnesses work best with:

1. A small always-on `AGENTS.md`.
2. Short skills with precise trigger descriptions.
3. On-demand reference loading.
4. Tool-backed retrieval for the longer corpus.

Retain the long patterns and documentation, but make them retrieval targets rather than automatically loaded instructions.

### Example correctness

Some examples currently undermine the otherwise strong guidance:

- `skills/otp-patterns/SKILL.md` defines a module named `DynamicSupervisor`, recursively invokes that module, and uses an incorrect callback arity for a DynamicSupervisor implementation.
- `skills/test-generation/SKILL.md` pattern-matches `get_change/2` as if it returned `{value, changeset}`.
- Root guidance prefers `Req`, while OTP examples still use `HTTPoison`.

Create an example-verification suite that compiles or tests every embedded Elixir code block before it is treated as canonical guidance.

## Recommended v2 shape

1. Keep root `AGENTS.md` compact and tool-neutral.
2. Add short runtime overlays for Codex, Claude Code, Pi, OpenCode, and local-only workflows.
3. Convert each technical skill into a short trigger, decision framework, and exact validation commands; place extended examples in references.
4. Add metadata to reference content: last verified date, target Elixir/OTP/Phoenix/Ash/Nerves versions, source basis, confidence, and supersession links.
5. Use project-local, opt-in configuration for tools, hooks, plugins, automations, and MCP servers.
6. Add a modern agent-security note covering memories, automations, plugins/packages, hooks, MCP permissions, browser/computer-use data, and remote dashboards.
7. Keep the current currency audit as the primary roadmap, and mark older plans as current, superseded, or historical.

## Conclusion

The project should not be abandoned. Its differentiator is BEAM-specific development discipline, not its early OpenCode workflow. A focused curation pass can turn it into a durable, multi-harness Elixir development layer.
