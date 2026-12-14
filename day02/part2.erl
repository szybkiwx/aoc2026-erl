-module(part2).
-export([part2/1,  run/1]).
-define(DIST_MAP, #{$r => 0, $o => 1, $y => 2, $g => 3, $b => 4, $v => 5}).

part2(FileName) ->
	{ok, Bin} = file:read_file(FileName),
	Cleaned  = re:replace(Bin, "[\\r\\n]+$", "", [{return, binary}]),
	run(Cleaned).

run(Bin) -> 
	WpMap = get_inst_map(Bin, #{}),
	NewProgram = build_new_program(WpMap),
	run(<<$r, NewProgram/binary>>, 0).

build_new_program(Map) ->
	Bin1 = add_char($o, <<>>, maps:get($o, Map, 0)),
	Bin2 = add_char($y, Bin1, maps:get($y, Map, 0)),
	Bin3 = add_char($g, Bin2, maps:get($g, Map, 0)),
	Bin4 = add_char($b, Bin3, maps:get($b, Map, 0)),
	Bin5 = add_char($v, Bin4, maps:get($v, Map, 0)),
	add_char($r, Bin5, maps:get($r, Map, 0)).

add_char(Char, Bin, Cnt) when Cnt > 0 ->
	add_char(Char, <<Char:8, Bin/binary>>, Cnt - 1);

add_char(_Char, Bin, 0) -> Bin.

get_inst_map(<<Wp:8, Rest/binary>>, Map) ->
	get_inst_map(Rest, Map#{Wp => maps:get(Wp, Map, 0) + 1});

get_inst_map(<<>>, Map) -> Map.	

run(<<Wp1:8, Wp2:8, Rest/binary>>, Acc) ->
     Dist = calc_dist(Wp1, Wp2),
     run(<<Wp2, Rest/binary>>, Acc + Dist);

run(<<_Wp:8>>, Acc) -> Acc;

run(<<>>, Acc) -> Acc.

calc_dist(Wp1, Wp2) ->
	D1 = maps:get(Wp1, ?DIST_MAP),
	D2 = maps:get(Wp2, ?DIST_MAP),
	calc(D1, D2).

calc(D1, D2) when D2 > D1 -> D2 - D1;
calc(D1, D2) when D2 < D1 -> 6 - (D1 - D2);
calc(D1, D2) when D2 =:= D1 -> 6.
