-module(part1).
-export([part1/1,  run/1]).
-define(DIST_MAP, #{$r => 0, $o => 1, $y => 2, $g => 3, $b => 4, $v => 5}).

part1(FileName) ->
	{ok, Bin} = file:read_file(FileName),
	Cleaned  = re:replace(Bin, "[\\r\\n]+$", "", [{return, binary}]),
	run(Cleaned).

%roygbv


run(Bin) -> 
	run(<<$r, Bin/binary>>, 0).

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





	
