# Experiential BEAM article shortlist

Twenty-eight candidates for the `ai-rules` coding reference. Each link goes to the original write-up. The descriptions identify the decision or check we could turn into a short reference note.

For a first pass, read **8 Common Causes of Flaky Tests in Elixir**, **How I use Erlang Hot Code Updates**, and **Reproducible Development Environment for Elixir with Nix**. They are closest to the pilot questions about testing a GenServer, debugging a peripheral, and reproducing the development environment.

## Elixir and OTP

1. When an assertion depends on another process delivering a message, choose an assertion that waits for the specific event and isolate shared state between tests. [AppSignal — 8 Common Causes of Flaky Tests in Elixir](https://blog.appsignal.com/2021/12/21/eight-common-causes-of-flaky-tests-in-elixir.html)
2. Decide which behaviour can be tested as a pure function and which needs a live GenServer. Timeouts and retries are good candidates for process-level tests. [Freshcode — You've Built a GenServer. Now Make It Fast, Observable and Bulletproof](https://www.freshcodeit.com/blog/youve-built-a-genserver-now-make-it-fast-observable-and-bulletproof)
3. When throughput drops, use Observer to find which process is backed up and inspect its mailbox before choosing what to optimise. [Sequin — We Used Elixir's Observer to Hunt Down Bottlenecks](https://blog.sequinstream.com/how-we-used-elixirs-observer-to-hunt-down-bottlenecks/)
4. A real-time bidding gateway reduced timeouts by declining work when database capacity was unavailable. The decision applies when requests expire quickly and callers can handle rejection. [Fred Hebert — RTB: Where Erlang BLOOMs](https://ferd.ca/rtb-where-erlang-blooms.html)
5. Discord limited concurrent requests after slow downstream responses led to growing session mailboxes. Look at where to enforce the limit without making its coordinator the next bottleneck. [Discord — How Discord Scaled Elixir to 5,000,000 Concurrent Users](https://discord.com/blog/how-discord-scaled-elixir-to-5-000-000-concurrent-users)
6. For a thin GenServer, isolate business rules for focused tests and run the actual process when message flow, timers, or retries matter. This is the design and testing article that precedes Freshcode’s performance follow-up. [Freshcode — How to Design and Test Elixir GenServers](https://www.freshcodeit.com/blog/how-to-design-and-test-elixir-genservers)
7. Discord’s Mnesia replicas struggled to catch up after failures. The team replaced the functionality with BEAM primitives including GenServer and ETS. Use this case to ask how long your system takes to recover and what state it has to rebuild. [Elixir case study — Real-Time Communication at Scale with Elixir at Discord](https://elixir-lang.org/blog/2020/10/08/real-time-communication-at-scale-with-elixir-at-discord/)

## Nerves and embedded systems


8. A misbehaving real-time clock was investigated with direct I²C calls in IEx on the device. The decision is where to probe so you can distinguish peripheral behaviour from application behaviour. [Underjord — How I use Erlang Hot Code Updates](https://underjord.io/how-i-use-erlang-hot-code-updates.html)
9. Add a narrow BEAM function trace to a running system when existing instrumentation cannot answer a debugging question. The post describes experimental Entrace tooling and an OpenTelemetry bridge. For Nerves, a practical check is to reproduce one symptom on a development device, collect just the timing or outcome needed, and stop the trace. [Underjord — Injecting Tracing the Hot Way](https://underjord.io/injecting-tracing-the-hot-way.html)
10. SparkMeter designed for equipment deployed in places where field maintenance is costly. The case study gives context for deciding what belongs on the device and how to deliver system and application updates together. [Elixir case study — Embedded and Cloud Elixir for Grid Management at SparkMeter](https://elixir-lang.org/blog/2023/03/09/embedded-and-cloud-elixir-at-sparkmeter/)
11. NervesHub maintainers describe delta firmware updates and report a large download reduction for a tiny firmware change. The practical check is to measure delta sizes across your real firmware transitions before counting on bandwidth savings. [Elixir Forum — NervesHub Delta Updates](https://elixirforum.com/t/nerveshub-delta-updates/71726)

## Nix and reproducible BEAM tooling

12. This worked example shows what the author puts in a shared Elixir shell and how a pure shell can expose dependencies supplied by the host machine. It gives us a starting point for checking what our devshell actually provides. [Dany Marcoux — Reproducible Development Environment for Elixir with Nix](https://dmarcoux.com/posts/reproducible-development-environment-for-elixir-with-nix/)
13. This deployment write-up shows why the author pins Erlang explicitly and how the release build and NixOS service fit together. Read it for decisions about what to freeze in a release and what to supply at runtime. [Ian Johannesen — Deploying Elixir/Phoenix on NixOS: What Actually Works](https://perlpimp.net/blog/elixir-phoenix-nixos/)
14. This worked packaging guide shows how Mix dependencies and Phoenix assets feed into a Nix release build. It gives us a concrete case for checking whether a release can build from its declared inputs. [Curiosum — Packaging an Elixir/Phoenix Application with Nix](https://curiosum.com/blog/packaging-elixir-application-with-nix)
15. Keep encrypted secrets in the declarative NixOS configuration and let sops-nix make them available as runtime files. For a tool that requires an environment variable, load it for the process that needs it and check that the plaintext stays out of the repository and Nix store. Zohaib’s example exports the key from shell startup. Check module options against the project’s pinned inputs. [Zohaib Rauf — Managing Secrets in NixOS Home Manager with SOPS](https://zohaib.me/managing-secrets-in-nixos-home-manager-with-sops/)

Check version-specific examples against the project’s installed toolchain, locked dependencies, and pinned Nixpkgs revision before reusing them.

## Phoenix LiveView

16. Sequin shares a form between create and edit flows even though it manages two underlying entities. The transferable decision is to give the UI an explicit form payload and keep validation and persistence rules in Elixir. Check both flows and distinguish field errors from whole-form failures such as a failed database connection. [Sequin — How We Build Forms in LiveView + LiveSvelte](https://blog.sequinstream.com/how-we-build-forms-in-liveview-livesvelte/)
17. Decide how a browser custom element and LiveView share responsibility for DOM state and events. Verify in a real browser that a server patch preserves the intended state and that component events reach LiveView. [Freshcode — How to Use WebComponents Inside Phoenix LiveView](https://www.freshcodeit.com/blog/web-components-in-liveview)
18. Test a user journey across controller-rendered pages and LiveViews in one feature test. Follow links, submit forms, and assert what the user sees. Use a browser-based test when the behaviour depends on client-side JavaScript. [German Velasco — Introducing PhoenixTest](https://www.germanvelasco.com/blog/introducing-phoenix-test)

## Production architecture

19. Veeps uses a GenServer per shopping cart to coordinate payment locking and timed expiration. For a different workload, it packages viewer telemetry ingestion as a separately scalable release while keeping the code in the same umbrella. The first decision is worth testing with an expiration message that arrives while a payment is in progress. The second is worth assessing against each subsystem’s traffic profile. [Elixir case study — Scaling a Streaming Service at Veeps](https://elixir-lang.org/blog/2024/03/05/veeps-elixir-case/)

## OTP testing and workflow design

20. In Finitomata tests, a mock listener reports transitions to the test process. Waiting for a specific state and payload with `assert_receive` makes intermediate transitions observable and gives the test a synchronization point. [Aleksei Matiushkin — Mocks Are Your Friends, Not Your Servants](https://rocket-science.ru/hacking/2026/05/17/mocks-are-your-friends)
21. When workflow rules are spread across status flags and callers, define legal transitions in one place. The article illustrates the approach with Finitomata and an order fulfilment example. A practical check is to exercise illegal events and payment failures and verify what state survives a restart. [Aleksei Matiushkin — Your Orchestrator Is a Finite Automaton in Denial](https://rocket-science.ru/hacking/2026/06/14/status-driven-orchestrator-in-denial)

## AI-assisted coding

22. Matiushkin describes his own workflow with persistent project rules, small tasks, known-good code examples, and explicit checkpoints. Test the approach by giving the assistant a relevant example and checking whether the resulting tests assert the exact behaviour the task requires. [Aleksei Matiushkin — Make Friends With Your AI Assistant](https://rocket-science.ru/hacking/2026/05/18/make-claude-robust)

## LiveView and device operations

23. Curiosum’s widget pattern attaches LiveView lifecycle hooks and keeps widget state in the parent socket, keyed by instance. A concrete check is to mount two widgets and verify that a targeted event changes only the intended instance. [Curiosum — Hooking Up with LiveView: Stateful Widgets with Function Components](https://curiosum.com/blog/hooking-up-with-liveview-stateful-widgets-with-function-components)
24. Curiosum describes using Elixir and LiveView for a robotics control tower that monitors and manages fleets. Use it to ask which state belongs in backend processes and which belongs in an operator’s LiveView, then check what an operator sees when a device or browser connection drops. [Curiosum — Thoro.ai Case Study](https://curiosum.com/case-studies/thoro-ai)

## Phoenix API testing

25. Test an authenticated GraphQL request through the Phoenix endpoint. Assert the response fields a client depends on and, for a mutation, verify the persisted change where relevant. The 2017 article is a worked example. Check the request setup against the installed Phoenix and Absinthe versions. [Tosbourn — Testing Absinthe with ExUnit](https://tosbourn.com/testing-absinthe-exunit/)

## OTP supervision

26. Choose a supervision strategy by asking what state or assumptions survive when a child dies. Trigger a representative crash and check that dependent work recovers while independent workers keep running. [Fred Hébert — The Zen of Erlang](https://ferd.ca/the-zen-of-erlang.html)
27. A named GenServer can reject a second start while its wrapper still runs setup. Preserve the start result and test that a duplicate start adds no side effects. Test a crash and restart separately to check that necessary setup runs again without duplicating external state. [Aleksei Matiushkin — Idempotent Supervision Tree](https://rocket-science.ru/hacking/2018/12/29/idempotent-supervision-tree)

## Software design

28. This opinion essay introduces four follow-up pieces on fault tolerance, decomposition, extension without speculative features, and horizontal scaling. Use it to find questions for a design review, such as which parts can fail independently and which state would prevent adding another node. [Aleksei Matiushkin — Software Development in 2023](https://rocket-science.ru/hacking/2023/11/03/software-development-in-2023)
