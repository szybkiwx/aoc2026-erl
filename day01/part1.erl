-module(part1).
-export([part1/1]).

part1(FileName) ->
	Lines = read_lines(FileName),
	Nums = [binary_to_integer(Line) || Line <- Lines],
	Map = count_ids(Nums, #{}),
	TopIds = top_ids(Map, 3),
	mul_result(TopIds, 1).

mul_result([X|Rest], Acc) ->
	mul_result(Rest, Acc * X);

mul_result([], Acc) -> Acc.

top_ids(Map, N) -> 
	Sorted = lists:sort(
		fun({_, V1}, {_, V2}) -> V1 > V2 end,
		maps:to_list(Map)
	),

	[K || {K, _} <- lists:sublist(Sorted, 1, N)].


count_ids([X|Rest], Map) ->
	count_ids(Rest, Map#{X => maps:get(X, Map, 0) + 1});

count_ids([], Map) -> Map.


read_lines(FileName) ->
	{ok, Bin} = file:read_file(FileName),
	binary:split(Bin, <<"\n">>, [global, trim_all]).



