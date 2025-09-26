-module(demo_funs).

-export([
    age_group/1,
    has_alpha/1,
    head/1,
    tail/1,
    add_to_list/2,
    sort_positions/1
]).


age_group(X) when X >= 0 andalso X < 13 ->
    child;
age_group(X) when X >= 13 andalso X < 18 ->
    teenager;
age_group(X) when X >= 18 ->
    adult.

has_alpha({_, _, _}) ->
    false;
has_alpha({_, _, _, _Alpha}) ->
    true.

head([X | _Xs]) ->
    X.

tail([_X | Xs]) ->
    Xs.

add_to_list(X, Xs) when is_list(Xs) ->
    {ok, [X | Xs]};
add_to_list(X, Xs) ->
    {error, {badarg, [X, Xs]}}.

sort_positions([{position, _X, _Y} | _ ] = Positions) ->
    lists:sort(fun (A, B) -> A > B end, Positions).
