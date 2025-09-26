-module(demo_terms).

-export([
    list_of_terms/0
]).

-record(position, {x, y}).

list_of_terms() ->
    [
        1 * (2 + 3),

        2 / 3.0,

        my_atom,

        [
            <<"Hello, ">>,
            "world",
            $!,
            "\n",
            [["Hello"]]
        ],
        """
            Hello, world!
        """,
        lists:flatten(["Hello, ", [$w, [[$o]], $r], $l, [$d, $!]]),
        iolist_to_binary([<<"Hello, ">>, [$w, [<<$o>>], $r], $l, [$d, $!]]),
        [0, $h, $e, $l, $l, $o],

        make_ref(),

        fun (X) -> X + 1 end,

        spawn(fun () -> receive stop -> ok end end),

        {position, 0, 0},
        #position{x = 0, y = 0},
        #{x => 0, y => 0},

        true or false,

        1 == 1.0,
        1 =:= 1.0
    ].
