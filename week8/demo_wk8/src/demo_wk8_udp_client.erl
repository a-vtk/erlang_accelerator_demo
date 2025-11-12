-module(demo_wk8_udp_client).

-export([
    send/2
]).

%% API

send(Port, Data) ->
    {ok, Socket} = gen_udp:open(0, [binary, {active, false}]),
    gen_udp:send(Socket, {127, 0, 0, 1}, Port, Data),
    %% Length =:= 0 --> read all data
    Response = gen_udp:recv(Socket, 0, timer:seconds(5)),
    gen_udp:close(Socket),
    Response.
