-module(demo_wk8_tcp_ranch).
-behaviour(ranch_protocol).

-export([
    start_server/1
]).

-export([
    start_link/3,
    init/3
]).

%% API

%% demo_wk8_tcp_ranch:start_server(8001).
start_server(Port) ->
    application:ensure_all_started(ranch),
    ranch:start_listener(
        tcp_echo,
        ranch_tcp,
        #{
            socket_opts => [{port, Port}]
        },
        ?MODULE,
        []
    ).

%% ranch_protocol callbacks

start_link(Ref, Transport, Opts) ->
    Pid = spawn_link(?MODULE, init, [Ref, Transport, Opts]),
	{ok, Pid}.

%% internals

init(Ref, Transport, _Opts) ->
    {ok, Socket} = ranch:handshake(Ref),
    io:format("Server: new connection: ~p~n", [Socket]),
    %% Default options are [binary, {active, false}, {packet, raw}, {reuseaddr, true}]
    ok = Transport:setopts(Socket, [binary, {packet, line}, {active, once}, {reuseaddr, true}]),
    handle_connection(Socket, Transport).

handle_connection(Socket, Transport) ->
    Transport:setopts(Socket, [{active, once}]),
    receive
        {tcp, _Socket, Data} ->
            io:format("Server: data: ~tp~n", [Data]),
            Transport:send(Socket, Data),
            handle_connection(Socket, Transport);
        {tcp_closed, _Socket} ->
            io:format("Server: connection closed: ~p~n", [Socket]),
            ok
  end.
