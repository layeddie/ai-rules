# GenServer Router Pattern

Adapted from ityonemo's “Router Pattern for GenServers” in
[ce_ce/CLAUDE.md](https://github.com/ityonemo/ce_ce/blob/1e3ef9c2339d1f37812915c7deb5d29126a5affd/CLAUDE.md#router-pattern-for-genservers),
reviewed on 2026-12-08. This is an adapted example, not a verbatim source snapshot.

An optional organisation pattern: place each client API function beside its
private server-side implementation, then group callbacks at the bottom as
message dispatchers. This keeps the operation and its implementation close
while giving readers one place to inspect the messages the server accepts.

## Structure

```elixir
defmodule MyGenServer do
  use GenServer

  # 1. Startup and initial state

  def start_link(args) do
    GenServer.start_link(__MODULE__, args, name: via_tuple(args.id))
  end

  @impl true
  def init(args) do
    {:ok, %{id: args.id, data: nil}}
  end

  # 2. Client API and adjacent server-side implementations

  @spec get_data(term()) :: term()
  def get_data(id) do
    GenServer.call(via_tuple(id), :get_data)
  end

  defp get_data_impl(_from, state) do
    {:reply, state.data, state}
  end

  @spec set_data(term(), term()) :: :ok
  def set_data(id, data) do
    GenServer.call(via_tuple(id), {:set_data, data})
  end

  defp set_data_impl(data, _from, state) do
    {:reply, :ok, %{state | data: data}}
  end

  # 3. Shared helpers

  defp via_tuple(id) do
    {:via, Registry, {MyRegistry, id}}
  end

  # 4. Server callbacks: dispatch accepted messages

  @impl true
  def handle_call(:get_data, from, state) do
    get_data_impl(from, state)
  end

  def handle_call({:set_data, data}, from, state) do
    set_data_impl(data, from, state)
  end
end
```

`use GenServer` supplies the default `child_spec/1`. Start `MyRegistry` under
supervision before any server using it. For one example instance, a parent's
children could be:

```elixir
children = [
  {Registry, keys: :unique, name: MyRegistry},
  {MyGenServer, %{id: :example}}
]

Supervisor.start_link(children, strategy: :one_for_one)
```

Then `MyGenServer.set_data(:example, %{status: :ready})` returns `:ok`, and
`MyGenServer.get_data(:example)` returns `%{status: :ready}`. Multiple instances
under one supervisor need distinct child-spec IDs or a DynamicSupervisor;
Registry names alone do not distinguish static child specs.

## Organisation rules

1. Keep client wrappers thin and give public operations useful typespecs.
2. Place an operation's private implementation immediately below its wrapper.
3. Group callback clauses by name and arity in the router section; annotate
   each implemented callback with `@impl true` before its first clause.
4. A delegated `handle_call/3` implementation takes `(args..., from, state)`.
   Delegated `handle_cast/2` and `handle_info/2` implementations do not receive
   `from`; pass the message payload and state they need.
5. Implementations return valid callback tuples such as `{:reply, value, state}`,
   `{:noreply, state}` or the appropriate `{:stop, ...}` form. A call that returns
   `{:noreply, state}` must arrange a later `GenServer.reply/2` when a reply is
   required.
6. Use `GenServer.call/3` when the caller needs a reply or confirmation. Use
   `GenServer.cast/2` when the contract permits asynchronous delivery without
   acknowledgement; returning `:ok` from a cast does not confirm processing.
   Ordinary messages use `send/2` and arrive at `handle_info/2`; there is no
   `GenServer.info` function. Choose timeouts and failure handling deliberately.

## Process boundaries and testing

The public wrapper runs in the **calling process**. The callback and its private
implementation run in the **GenServer process**. Their adjacency in this file
does not remove the message boundary or make server state available to callers.
Keep blocking work and external effects explicit.

Test through `get_data/1` and `set_data/2` with a supervised Registry and server.
Check initial state, acknowledged updates, instance isolation and relevant
failure/restart behavior. Private functions are not directly callable from
ordinary tests. Extract substantial pure business logic into a separate module
when it benefits from independent tests.

## When this layout helps

- Readers can find an operation's message and implementation together.
- The callback section makes the accepted messages easy to scan.
- A consistent arrangement can help people and agents navigate larger servers.

Avoid adding a delegation layer solely to satisfy this pattern when a small
callback is already clear. Avoid passing redundant arguments or hiding important
work behind mechanical names. Prefer domain operation names in real code;
`get_data` and `set_data` are illustrative.

This is not a requirement for every GenServer or LiveView. LiveView callbacks
have their own contracts; apply the locality idea only where it improves the
existing module. The source's blanket mandate and testability claim are narrowed
here, callback annotations are added, and its `call/cast/info` wording is corrected.

See the [shared coding standard](../docs/elixir-coding-standard.md) and
[official GenServer documentation](https://hexdocs.pm/elixir/GenServer.html)
for the underlying client/server and callback contracts.
