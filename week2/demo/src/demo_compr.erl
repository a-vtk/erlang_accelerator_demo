-module(demo_compr).

-export([
    capitalise/1
]).

capitalise(Xs) when is_list(Xs) ->
    [X - 32 || X <- Xs];
capitalise(Xs) when is_binary(Xs) ->
    << <<(X - 32)>> || <<X>> <= Xs >>.
