defmodule ExServer do
  @moduledoc """
  A simple GenServer-based echo server
  """

  use GenServer

  # Client

  @doc """
  Starts ExServer

  ## Parameters
    - `opts`: A list of options passed to `GenServer.start_link/3`
      (e.g., `[name: :my_echo]`). Defaults to an empty list.

  ## Returns
    - `{:ok, pid}` on success.
    - `{:error, reason}` on failure.
  """
  def start_link(opts \\ []), do: GenServer.start_link(__MODULE__, :ok, opts)

  @doc """
  Sends a `:ping` message to the server

  ## Examples

      iex> {:ok, pid} = ExServer.start_link()
      iex> ExServer.ping(pid)
      {:pong, :nonode@nohost}

  """
  def ping(pid), do: GenServer.call(pid, :ping)

  # Server (callbacks)

  @impl true
  @doc false
  def init(:ok), do:  {:ok, %{}}

  @impl true
  @doc false
  def handle_call(:ping, _from, state), do: {:reply, {:pong, node()}, state}
end
