-module(demo_wk8_udp_server).
-export([
    start_server/1
]).

%% demo_wk8_udp_server:start_server(8002).
start_server(Port) ->
    spawn(fun () ->
        {ok, Socket} = gen_udp:open(Port, [binary, {active, once}, {reuseaddr, true}]),
        io:format("Server: listening on ~b~n", [Port]),
        handle_message(Socket)
    end).

handle_message(Socket) ->
    inet:setopts(Socket, [{active, once}]), %% enabling/re-enabling to receive only one message
    receive
        {udp, _Socket, Ip, InPort, Data} ->
            io:format("Server: data: ~tp~n", [Data]),
            gen_udp:send(Socket, Ip, InPort, Data),
            handle_message(Socket)
    end.
