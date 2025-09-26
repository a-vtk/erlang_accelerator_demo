-module(demo_recur).

-export([
    length/1,
    count_words/1,
    print_n_times/2
]).

length(Xs) ->
    length(Xs, 0).

length([], Len) ->
    Len;
length([_ | Xs], Len) ->
    length(Xs, Len + 1).

count_words(Sentence) ->
    Words = string:split(Sentence, " ", all),
    count_words(Words, #{}).

count_words([], Acc) ->
    Acc;
count_words([Word | Words], Acc) when is_map_key(Word, Acc) ->
    Count = maps:get(Word, Acc),
    count_words(Words, Acc#{Word := Count + 1});
count_words([Word | Words], Acc) ->
    count_words(Words, Acc#{Word => 1}).

print_n_times(Times, _What) when Times =< 0 ->
    ok;
print_n_times(Times, What) ->
    io:format("~tp~n", [What]),
    print_n_times(Times - 1, What).

%% Try to implement

map(_Fun, [_X | _Xs]) ->
    ok.

filter(_Fun, [_X | _Xs]) ->
    ok.

fold(Fun, Acc, [_X | _Xs]) ->
    ok.
