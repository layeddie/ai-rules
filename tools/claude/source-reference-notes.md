# Collected Claude guidance: source notes

These are on-demand research references, not runtime configuration or an
instruction overlay. The [shared standard](../../docs/elixir-coding-standard.md)
and project-local instructions govern implementation. Commands in collected
material describe the source project; do not run migrations, resets, dependency
installation or provider calls just because an example includes them.

## Codicil

[Collected guide](CLAUDE.md.codicil), attributed to
[layeddie/codicil](https://github.com/layeddie/codicil/blob/mother/CLAUDE.md).
The original collection did not record a commit, so this is an unpinned
historical reference. Its MIT license notice was retrieved from the source
repository on 2026-12-08 and is included in [codicil-LICENSE.txt](codicil-LICENSE.txt).

Review findings before reuse:

- The router example calls `set_data_impl/3` but defines `/2`. Its call path
  returns `{:noreply, state}` without arranging a later reply. Do not copy it;
  test the actual caller reply and callback contract.
- `GenServer.info` is not a GenServer API. Use documented message handling.
- Multi-alias syntax is valid in source files; banning it is a project preference.
- Untested code can be required behavior. Passing tests alone do not justify
  deleting it. Use requirements and callers as evidence.
- Library configuration, database layout, callback delegation and commit timing
  are source-project choices, not universal Elixir rules.
- Versions, provider capabilities and integration examples have not been
  validated against a current application in this change.

## Pepper / ityonemo

The local collected `CLAUDE.md.ityonemo` points to
[ityonemo/pepper](https://github.com/ityonemo/pepper/blob/master/CLAUDE.md).
On 2026-12-08 GitHub returned 404 for that repository; the local source checkout
had no license declaration. The raw copy is preserved locally and ignored,
rather than redistributed as part of ai-rules.

Useful review themes are explicit retrieval contracts, source-aware debugging,
and tests through public interfaces. These fit the shared standard. Project
preferences about aliases, changesets, migrations and UI styling need their
own justification. Known errors in the collected copy include a prepend
example using `at: -1` and an empty-state template using `@stream.tasks`;
verify against the project's LiveView docs instead of treating it as a template.
