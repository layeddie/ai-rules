# Provenance: legacy pi-elixir Elixir-development skill

This file records the provenance of `SKILL-pi-elixir-original.md`. That file
is an unmodified preservation of the legacy skill, retained for its detailed
model-facing runtime-introspection examples and tool-selection guidance.

| Field | Value |
| --- | --- |
| Source checkout | `/Users/elay14/projects/2026/pi-elixir` |
| Original path | `skills/elixir-dev/SKILL.md` |
| Snapshot date | 2026-11-10 |
| Last source modification | [`5eca7487e1578615294c1004d94b0536b6f9bd6d`](https://github.com/elixir-vibe/pi-elixir/commit/5eca7487e1578615294c1004d94b0536b6f9bd6d), 2026-03-07 18:47:52 +03:00 — “Add ExSlop to elixir-dev skill” |
| Initial introduction | [`5eab8a58afc49a1f8fa6e6e043b059539213751c`](https://github.com/elixir-vibe/pi-elixir/commit/5eab8a58afc49a1f8fa6e6e043b059539213751c), 2026-02-20 09:09:20 +03:00 — “BEAM runtime tools for pi via Tidewave” |
| SHA-256 of preserved source | `cc1651754acd9bd9485c7dac5cba929bbb3be5f3b2d6ae233be44075d796ecf8` |

The legacy file assumes Pi-specific tool names and a Tidewave-backed runtime.
`SKILL.md` preserves the same detailed body with portable frontmatter only.
Read the portability note in [the skills index](../README.md#runtime-evidence)
before applying the historical examples. Runtime observations do not prove
source freshness or replace tests; examples are not a verified current API catalog.

The source [package.json at the snapshot commit](https://github.com/elixir-vibe/pi-elixir/blob/5eca7487e1578615294c1004d94b0536b6f9bd6d/package.json)
declares MIT. No standalone license notice was present in that source tree;
this records the declaration without inventing a copyright holder.

Known example limitations: `Phoenix.PubSub.node_name/1` returns a node name,
not active topics; the process-dictionary example assumes `$initial_call`
is a tuple and can fail for other processes. Discover documented tools and
use bounded, defensive inspection for the actual runtime. Do not add ExDNA,
ExSlop or AST dependencies merely because they appear in the snapshot.
