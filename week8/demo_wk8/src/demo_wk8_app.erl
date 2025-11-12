%%%-------------------------------------------------------------------
%% @doc demo_wk8 public API
%% @end
%%%-------------------------------------------------------------------

-module(demo_wk8_app).

-behaviour(application).

-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    demo_wk8_sup:start_link().

stop(_State) ->
    ok.

%% internal functions
