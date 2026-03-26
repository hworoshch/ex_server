defmodule ExServerTest do
  use ExUnit.Case
  doctest ExServer

  setup do
    {:ok, pid} = ExServer.start_link()
    %{server_pid: pid}
  end

  test "responds with :pong and the current node name", %{server_pid: pid} do
    assert ExServer.ping(pid) == {:pong, node()}
  end
end
