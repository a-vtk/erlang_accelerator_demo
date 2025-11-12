-module(demo_wk8_http_server).
-behaviour(cowboy_handler).

-export([
    start_server/1
]).

-export([
    init/2
]).

%% API

%% demo_wk8_http_server:start_server(8080).
start_server(Port) ->
    application:ensure_all_started(cowboy),
    Dispatch = cowboy_router:compile([
        {'_', [
            {"/echo", ?MODULE, #{}}
        ]}
    ]),
    %% start_clear for http
    %% start_tls for https
    cowboy:start_clear(
        http_listener,
        [{port, Port}],
        #{env => #{dispatch => Dispatch}}
    ).

%% cowboy_handler callbacks

init(Req0, State) ->
	Req1 = handle_request(Req0),
    {ok, Req1, State}.

%% internals

handle_request(Req0) ->
    {Body, Req1} = read_body(Req0),
    Response = [
        cowboy_req:method(Req1),
        " ",
        cowboy_req:uri(Req1),
        Body
    ],
    Headers0 = cowboy_req:headers(Req1),
    Headers1 = Headers0#{
        <<"content-type">> => <<"text/plain">>
    },
    cowboy_req:reply(200, Headers1, Response, Req1).

read_body(Req0) ->
    case cowboy_req:has_body(Req0) of
        true ->
            {ok, Body, Req1} = cowboy_req:read_body(Req0),
            {[$\n, Body], Req1};
        false ->
            {<<>>, Req0}
    end.
