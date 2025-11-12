-module(demo_wk8_tcp_client).

-export([
    send/2
]).

%% API

send(Port, Data) ->
    {ok, Socket} = gen_tcp:connect({127,0,0,1}, Port, [binary, {active, false}]),
    gen_tcp:send(Socket, Data),
    %% Length =:= 0 --> read all data
    Response = gen_tcp:recv(Socket, 0, timer:seconds(5)),
    gen_tcp:close(Socket),
    Response.
