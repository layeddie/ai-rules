# Elixir coding standard

Application-development defaults for planning, implementation and review. Apply them with the project's framework, existing conventions and documented exceptions. Read this compact guide for Elixir work; consult [the evidence companion](elixir-coding-standard-evidence.md) and relevant patterns on demand. These are project recommendations, not official language requirements.

## Code people and agents can navigate

| Decision | Default | Review question |
|---|---|---|
| Capability boundary | Group related rules/resources behind a named context or established Ash Domain/Resource/Action interface. Keep web representation separate. | Where should this business decision live? |
| Module split | Give a module a concrete responsibility, data concept or effect/lifetime contract. Keep related implementation beneath its namespace. | What becomes easier to understand or change independently after splitting? |
| Supported API | Expose domain operations; document inputs, normal outcomes, expected errors and material effects. Keep internal exported helpers distinguishable. | Can a caller use it without reconstructing the internals? |
| Process or function | Use ordinary functions over explicit data for policy/transformation. Add a process for ownership, concurrency, isolation, scheduling or resource lifetime. | Which requirement needs a process, and who supervises/cleans it up? |
| GenServer layout | Put caller operations and server callbacks in clearly distinguishable sections; annotate callbacks with `@impl`. A separate Client module is optional. See the optional [Router Pattern](../patterns/genserver-router.md) for adjacent caller functions and server-side implementations. | In which process does this function execute? |
| Function heads | Match the variant, required fields and invariant that select a clause. Use guards when concise; use body validation/shared work when clearer. Group related clauses. | Does the head reveal the decision without unrelated destructuring? |
| Maps and structs | Use named data for stable concepts. Choose required versus optional lookup deliberately. Use explicit updates for established state. Validate boundary input. | Which keys/types are actually guaranteed, and by whom? |
| Effects and failures | Validate known failures before effects. Keep expected domain errors explicit; make technical/contract failures observable. Carry partial/unknown/unavailable state honestly. | Could this empty or successful-looking result conceal work that did not run? |
| Persistence and transactions | State the authoritative representation and recovery policy. Commit related database effects together; define recovery/duplicates for external or later effects. | What survives a crash, what may repeat, and what cannot be rolled back? |
| Time and retained data | Name whether a limit bounds admission, inactivity, one wait or the full operation. Bound retained count/size as needed; report discarded work. | Can nested calls/retries/queues or payloads exceed the advertised bound? |
| Abstraction and dependency | Reuse ordinary library/platform facilities. Use protocols for real type dispatch, behaviours for real configured variation/effect isolation, macros for concrete declaration-time work. | What demonstrated requirement earns the extra machinery? |
| Filesystem and tests | Match module namespaces to paths, colocate capability code/tests, maintain a short entry map and exclude generated/dependency trees from ordinary searches. Test meaningful behavior and relevant failure/lifetime cases. | Can a new reader locate the entry, owner, effect and test without guessing? |

Section heading spelling and file length are secondary to responsibility and contracts. Context names and directories express intent; they do not automatically enforce dependencies, authorization, process isolation or atomicity. Structs and typespecs do not replace runtime validation.

## Ready for review

A reviewer should be able to answer:

1. What operation is supported, and what does the caller observe on success/failure?
2. Where do policy, state ownership and external effects live?
3. What happens after partial failure, timeout, cancellation or restart where relevant?
4. Which concrete requirement justifies each added process/module/behaviour/macro/dependency?
5. Which test verifies the important contract, and what remains untested?

## Testing philosophy

Before implementing, identify the observable behavior, relevant failure case and invariant. Inspect existing tests, then choose the smallest scope that establishes the contract:

| Scope | Use when | What it does not establish alone |
|---|---|---|
| Unit | A transformation, policy or value can be checked in isolation | Real wiring, ownership, database effects or external integration |
| Integration | Correctness depends on components working across a real boundary | Every input combination or broader deployment guarantees |
| Property | A meaningful invariant applies across a generated input domain | Soundness beyond the generator's domain and preconditions |

- Add a focused regression for changed behavior or a reproduced bug. Where practical, demonstrate failure before the fix and success afterward.
- Exercise relevant failure, cancellation, restart and partial-completion paths. Use real boundary checks where wiring, ownership, transactions or persistence matters. Name fixture/mock substitutions and what they leave unverified.
- State property preconditions. Ensure generators produce the intended cases and assert nonempty results when producing results is required: `Enum.all?([], predicate)` is true. Preserve useful shrunk counterexamples as regressions.
- Define round-trip equivalence: exact text for required formatting preservation, structural/canonical comparison for a structural contract, behavioral checks for required semantic preservation. One form does not automatically establish the others.
- Use coverage to find gaps. A percentage or passing-test count alone does not establish correctness. Require all three scopes only when the behavior warrants them.
- Before trusting a score or analysis, establish that its baseline is valid and relevant work actually ran. Keep clean, failed, skipped, unavailable and partial outcomes distinguishable.
- Report commands, actual results, exclusions and material warnings. Distinguish inspected tests from executed tests. Passing characterisations can reproduce defects rather than certify correct behavior.

Follow configured formatting, test and Credo/Dialyzer gates. Use the project's Nix devshell or other pinned environment when provided. Keep billable/live provider tests behind the existing explicit-authorization guardrail. See [test reliability](../AGENTS.md#test-reliability-rules) and [ExUnit patterns](../patterns/exunit_testing.md).

## Use in a coding repository

Make this repository available as `ai-rules/` using the project's chosen checkout/link arrangement. Add this to the coding repository's root `AGENTS.md`:

```markdown
## Elixir coding standard

For Elixir planning, implementation and review, read
`ai-rules/docs/elixir-coding-standard.md`.
Apply its defaults with this project's framework, conventions
and documented exceptions. Consult its evidence links on demand.
```

Keep project-specific commands, architecture and exceptions in the consuming repository. A directory/link alone is not an instruction to read its contents. Make the chosen ai-rules revision available reproducibly for team/CI use; an absolute local symlink is machine-specific.

The new-project initializer creates this root pointer when `AGENTS.md` is absent and preserves an existing one. For an existing coding repository, add the pointer directly: the initializer performs broader scaffolding and is not an adoption/update command.

Scribe's one-action-per-file layout is optional. Split by a concrete responsibility or contract, not a required folder depth, file length or wrapper count. Consult framework-specific patterns when relevant.

This guide is a review standard, not a certification of production reliability or a measured human/AI navigation or token-use improvement. [Evidence and limits](elixir-coding-standard-evidence.md).
