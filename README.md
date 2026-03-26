# ExServer

```
iex lib/ex_server.ex
```

## Run server and send message
```iex
iex> {:ok, pid} = ExServer.start_link()
iex> ExServer.ping(pid)
```
