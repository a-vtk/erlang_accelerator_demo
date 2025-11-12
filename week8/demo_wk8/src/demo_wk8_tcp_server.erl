-module(demo_wk8_tcp_server).
%% Echo server

-export([
    start_server/1
]).

-export([
    handle_connection/1
]).

%% API

%% demo_wk8_tcp_server:start_server(8001).
start_server(Port) ->
    erlang:spawn(fun () ->
        {ok, ListenSocket} = gen_tcp:listen(Port, [
            binary, %% or list of bytes
            {packet, line},
            {active, false}, %% nothing is delivered as messages; you have to call gen_tcp:recv/2,3 or gen_udp:recv/2,3.
            %% {active, true}, %% every inbound packet becomes a message to the controlling process. No backpressure!
            %% {active, once}, %% deliver one data message, then auto-revert to passive ({active, false})
            %% {active, N}, %% deliver N data message, then auto-revert to passive ({active, false})
            {reuseaddr, true}
        ]),
        io:format("Server: listening on ~b~n", [Port]),
        handle_accept(ListenSocket)
    end).

%% Internals

handle_accept(ListenSocket) ->
    {ok, Socket} = gen_tcp:accept(ListenSocket),
    Pid = spawn(?MODULE, handle_connection, [Socket]),
    ok = gen_tcp:controlling_process(Socket, Pid),
    %%inet:setopts(Socket, [{active, true}]),
    %%inet:setopts(Socket, [{active, once}]),
    %%inet:setopts(Socket, [{active, 5}]),
    io:format("Server: new connection: ~p~n", [Socket]),
    handle_accept(ListenSocket).

handle_connection(Socket) ->
    inet:setopts(Socket, [{active, once}]), %% enabling/re-enabling to receive only one message
    receive
        {tcp, _Socket, Data} ->
            io:format("Server: data: ~tp~n", [Data]),
            gen_tcp:send(Socket, Data),
            handle_connection(Socket);
        {tcp_closed, _Socket} ->
            io:format("Server: connection closed: ~p~n", [Socket]),
            ok;
        {tcp_passive,_Socket} -> %% {active, N}
            %% inet:setopts(Socket, [{active, 2}]), %% enabling/re-enabling to receive only one message
            handle_connection(Socket);
        {tcp_error, _Socket, Reason} ->
            exit(Reason)
    end.
