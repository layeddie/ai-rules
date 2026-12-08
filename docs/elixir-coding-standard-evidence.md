# Elixir coding standard: evidence and limits

This companion explains the basis of [the coding standard](elixir-coding-standard.md).
Consult it on demand; it is not additional always-loaded agent instructions.

## Provenance

The December 2026 local `elixir-coding-study` compared 22 pinned repository
snapshots through bounded source paths and selected execution. These are
repository-level observations, not rankings of people or exhaustive audits.
The Oeditus projects form a connected ecosystem, so repetition across them is
correlated evidence. Multi-author projects must not be attributed wholesale
to one developer.

The full checkout corpus, harnesses, example applications and raw logs remain
in that local research archive; they are not vendored into ai-rules. The links
below are portable public source references. Study execution results described
here are historical scoped results, not checks performed by this repository's
CI or proof that current upstream branches are unchanged.

## Decisions grounded in source

| Decision | Representative evidence | Interpretation/limit |
|---|---|---|
| Separate caller API from implementations | [phoenix_test: lib/phoenix_test/driver.ex](https://github.com/germsvel/phoenix_test/blob/5f7395cf681ccbb3b01e138e3e7d15b554a965f6/lib/phoenix_test/driver.ex), [phoenix_test: lib/phoenix_test/conn_handler.ex](https://github.com/germsvel/phoenix_test/blob/5f7395cf681ccbb3b01e138e3e7d15b554a965f6/lib/phoenix_test/conn_handler.ex) | Concrete static/LiveView session variation earns dispatch; not every application needs a protocol. |
| Make execution context visible | [parent: lib/parent/client.ex](https://github.com/sasa1977/parent/blob/8e88b243a7cabb1e4fff8d9575616fe282678bd7/lib/parent/client.ex), [oban: lib/oban/queues/producer.ex](https://github.com/oban-bg/oban/blob/5203d0c7b16eb97c7cc9cf0a6a34cc6c0ce61701/lib/oban/queues/producer.ex) | Caller operations and callbacks have different execution/lifetime contracts; section labels alone do not prove cleanup. |
| Use named capability boundaries | [phoenix: guides/data_modelling/contexts.md](https://github.com/phoenixframework/phoenix/blob/bbbf31dda6cfb08c8e776d1e99a3985d891c7e20/guides/data_modelling/contexts.md), [ash: documentation/topics/development/project-structure.md](https://github.com/ash-project/ash/blob/841f8f2eb701380077aaa90ea305bf7206d782a6/documentation/topics/development/project-structure.md) | Related resources/policy can share one context/domain; directory conventions are recommendations, not enforcement. |
| Keep policy/data explicit | [lmml: lib/lmml/embed.ex](https://github.com/Oeditus/lmml/blob/84df652244972368b0d80072d49afccde84fb13f/lib/lmml/embed.ex), [yoke: lib/yoke/client/retry_budget.ex](https://github.com/Oeditus/yoke/blob/c4c566e38db4d24050edcd14f710746c3dcb2e10/lib/yoke/client/retry_budget.ex) | A value can model policy without a new process. A deadline value alone does not stop blocking work. |
| Distinguish completeness from findings | [metacredo: lib/metacredo/sources.ex](https://github.com/Oeditus/metacredo/blob/e50ee60341e5e6fb59784bf9e5f7f378bc6aefd9/lib/metacredo/sources.ex), [ragex: lib/ragex/analysis/metacredo.ex](https://github.com/Oeditus/ragex/blob/11406a1ae11cfbda01257b95582d411e08371c2d/lib/ragex/analysis/metacredo.ex) | The study reproduced lost parse/check-failure information. An empty issue list does not establish a complete clean scan. |
| Scope atomicity to actual effects | [ecto: lib/ecto/multi.ex](https://github.com/elixir-ecto/ecto/blob/fdf5a7cc3aa72bc67a68aea75268a028ca0eaba3/lib/ecto/multi.ex), [arcana: lib/arcana/ingest.ex](https://github.com/georgeguimaraes/arcana/blob/502c7751c32cf1721dc66557597004bd93a5a029/lib/arcana/ingest.ex) | Database transaction scope is narrower than a workflow involving remote embedding or later graph effects. |
| Test persistence reload and ownership | [sagents: test/sagents/agent_server_restart_test.exs](https://github.com/sagents-ai/sagents/blob/33f6afe90e58ca823412579bce28ecaa7118a713/test/sagents/agent_server_restart_test.exs), [rageg: lib/rageg/task_runner.ex](https://github.com/Oeditus/rageg/blob/328ff8ab22894aacb6065fda71af0ab076f577f5/lib/rageg/task_runner.ex) | Restart/reload tests and monitor ownership matter. A passed reference does not transfer monitoring. |
| Verify inferred properties | [propwise: lib/prop_wise/law_table.ex](https://github.com/Oeditus/propwise/blob/9dba45793d6346307e68ca9a7f8abeb5e7d8c982/lib/prop_wise/law_table.ex), [metastatic: test/metastatic/property_round_trip_test.exs](https://github.com/Oeditus/metastatic/blob/48c79247fa2c058310befbb7b9e902298986f89b/test/metastatic/property_round_trip_test.exs) | Generated laws need domain assumptions; structural round trips do not establish all runtime semantics. |
| Establish a valid measurement baseline | [muex: lib/muex/test_runner/port.ex](https://github.com/Oeditus/muex/blob/1d04088dfa7859b11bf95a9e6bc42f43d1806bf6/lib/muex/test_runner/port.ex), [muex: lib/muex/worker_pool.ex](https://github.com/Oeditus/muex/blob/1d04088dfa7859b11bf95a9e6bc42f43d1806bf6/lib/muex/worker_pool.ex) | Separate unmeasured/skipped work from a real test verdict. |
| Treat reflection/caches as evidence with readiness limits | [boundary: lib/boundary/checker.ex](https://github.com/sasa1977/boundary/blob/dcbb4023f643f5179cc17f5b83fb0577793462e3/lib/boundary/checker.ex) | The study reproduced an unloaded-macro false positive and timing-sensitive incremental diagnostics; it did not certify the standard gate green. |

## Testing philosophy adapted for agents

Metastatic's [Getting Started testing section](https://github.com/Oeditus/metastatic/blob/main/GETTING_STARTED.md#testing-philosophy)
illustrates unit transformations, full-path round trips and generated properties.
That mutable guide was reviewed on 8 December 2026. The standard adopts the
scope distinction, with these refinements:

- Choose scope by the required behavior, not a mandatory test-count recipe.
- Add a real boundary check for wiring, ownership, database or persistence claims.
- State generator domains and property preconditions; require nonempty output
  when generation itself is a requirement.
- Define text, structural or behavioral round-trip equivalence explicitly.
- Use coverage to identify gaps, and report skipped/unavailable work honestly.

The reviewed guide contains both current three-element AST descriptions and
an older fixture shape. Its illustrative snippets need verification against
the selected dependency version; they are not copied here as runnable contracts.

## Executed study checks and limits

The archive records selected real source/Mix suites and characterisations,
including known defects. One in-memory feature written for the study passed
six behavior tests. A separate persistent feature passed twelve real database
tests (ownership scope, concurrency, rollback and reconciliation), followed by
a fresh application-VM probe after an orderly PostgreSQL restart. The latter
uses a trusted actor identity and does not implement complete authentication.

Those examples were written and reviewed by the same assistant. They provide
executable worked examples, not an independent readability or performance
benchmark. No faster human/AI navigation, lower token use, production throughput,
complete authorization coverage, power-loss durability or distributed correctness
was established. The standard combines observations with engineering judgment;
exceptions should follow the actual application contract.

The research ran on macOS 26.7.1 arm64, Elixir 1.20.4/OTP 29, with PostgreSQL
18.1 for the database feature. The environment was observed rather than a
portable pinned devshell. No Nix/Nerves comparison was part of this study;
projects should retain their existing reproducible environments and conventions.

## Snapshot corpus

These commit links identify the studied source baseline, not package versions
or assertions about present-day upstream status.

| Repository | Studied commit |
|---|---|
| AITrace | [4577718f3525](https://github.com/nshkrdotcom/AITrace/tree/4577718f352541d4582a14518c56d08fe8bd4896) |
| arcana | [502c7751c32c](https://github.com/georgeguimaraes/arcana/tree/502c7751c32cf1721dc66557597004bd93a5a029) |
| ash | [841f8f2eb701](https://github.com/ash-project/ash/tree/841f8f2eb701380077aaa90ea305bf7206d782a6) |
| boundary | [dcbb4023f643](https://github.com/sasa1977/boundary/tree/dcbb4023f643f5179cc17f5b83fb0577793462e3) |
| ecto | [fdf5a7cc3aa7](https://github.com/elixir-ecto/ecto/tree/fdf5a7cc3aa72bc67a68aea75268a028ca0eaba3) |
| oban | [5203d0c7b16e](https://github.com/oban-bg/oban/tree/5203d0c7b16eb97c7cc9cf0a6a34cc6c0ce61701) |
| parent | [8e88b243a7ca](https://github.com/sasa1977/parent/tree/8e88b243a7cabb1e4fff8d9575616fe282678bd7) |
| phoenix | [bbbf31dda6cf](https://github.com/phoenixframework/phoenix/tree/bbbf31dda6cfb08c8e776d1e99a3985d891c7e20) |
| phoenix_test | [5f7395cf681c](https://github.com/germsvel/phoenix_test/tree/5f7395cf681ccbb3b01e138e3e7d15b554a965f6) |
| sagents | [33f6afe90e58](https://github.com/sagents-ai/sagents/tree/33f6afe90e58ca823412579bce28ecaa7118a713) |
| site_encrypt | [02f712e81b2c](https://github.com/sasa1977/site_encrypt/tree/02f712e81b2c0a5c12e5070359aabc4574d2afec) |
| tidewave_phoenix | [e09ac9d64d19](https://github.com/tidewave-ai/tidewave_phoenix/tree/e09ac9d64d1987a199f5e9503d9b3649f504b726) |
| yoke | [c4c566e38db4](https://github.com/Oeditus/yoke/tree/c4c566e38db4d24050edcd14f710746c3dcb2e10) |
| metacredo | [e50ee60341e5](https://github.com/Oeditus/metacredo/tree/e50ee60341e5e6fb59784bf9e5f7f378bc6aefd9) |
| metastatic | [48c79247fa2c](https://github.com/Oeditus/metastatic/tree/48c79247fa2c058310befbb7b9e902298986f89b) |
| ragex | [11406a1ae11c](https://github.com/Oeditus/ragex/tree/11406a1ae11cfbda01257b95582d411e08371c2d) |
| rageg | [328ff8ab2289](https://github.com/Oeditus/rageg/tree/328ff8ab22894aacb6065fda71af0ab076f577f5) |
| dllb_ex | [38a1516732ca](https://github.com/Oeditus/dllb_ex/tree/38a1516732caaf661b7cc85efd87a1d8a6efe0cd) |
| typle | [16f17a5e29b6](https://github.com/Oeditus/typle/tree/16f17a5e29b6729a90f3fadc2fa88a8c5dd2ef86) |
| propwise | [9dba45793d63](https://github.com/Oeditus/propwise/tree/9dba45793d6346307e68ca9a7f8abeb5e7d8c982) |
| lmml | [84df65224497](https://github.com/Oeditus/lmml/tree/84df652244972368b0d80072d49afccde84fb13f) |
| muex | [1d04088dfa78](https://github.com/Oeditus/muex/tree/1d04088dfa7859b11bf95a9e6bc42f43d1806bf6) |
