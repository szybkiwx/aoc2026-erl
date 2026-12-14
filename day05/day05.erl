-module(day05).
-export([part1/0, op/2, calc_number/1]).
part1() ->
	%Input = ["9", "*9" ,"/2", "1->9", "oct", "bksp"],
	
	% [1->9] [*6] [6] [*9] [oct] [3] [bksp] [0->9] [/2]
	Input = ["1->9", "*6" ,"6", "*9", "oct", "3", "bksp", "0->9", "/2"],
	Combs3 = comb_rep(3, Input),
	Result3 = sum_all(Combs3),
	
	%io:format("~w~n", [Result3]),
	%Combs2= comb_rep(2, Input),
	%Result2 = sum_all(Combs2),
	%Combs1 = comb_rep(1, Input),
	%Result1 = sum_all(Combs1),
	Result3 .




sum_all(Lst) -> 
	sum_all(Lst, sets:new()).

sum_all([Head | Rest], Acc) ->
	%io:format("~p~n", [Head]),
	Result = calc_number(Head),
	Number = to_int(Result),
	if 
		Number > 0 -> io:format("Number: ~w~n", [Number]);
		true -> ok
	end,	
	sum_all(Rest, sets:add_element(Number, Acc));

sum_all([], Acc) -> lists:sum(sets:to_list(Acc)).

calc_number(Lst) -> calc_number(Lst, "0").

calc_number([H | Rest], Val) ->
	NewVal = op(H, Val),
	calc_number(Rest, NewVal);

calc_number([], Val) -> Val.

to_int(Val) ->
	{Num, _} = string:to_integer(Val),
	Num.

op([C], "0") -> [C];
op([C], Val) -> Val ++ [C];

op([$* | Rest], Val) -> 
	integer_to_list(to_int(Rest) * to_int(Val));

op([$/ | Rest], Val) ->
	integer_to_list(to_int(Val) div to_int(Rest));

op([From, $-, $>, To], Val) ->
	lists:map(fun(C) when C =:= From -> To; (C) -> C end, Val);


op("oct", Val) -> 
	Num = to_int(Val),
	integer_to_list(Num, 8);

op("bksp", Str) when length(Str) > 1->
	 Str -- [lists:last(Str)];

op("bksp", [_]) -> "0".

	
comb_rep(0, _) -> [[]];
comb_rep(N, S) -> [[H|L] || H <- S, L <- comb_rep(N-1, S)].   
	
	


%% Combinations with repetition: choose N items from S, repeats allowed.
%comb_rep(0, _) -> [[]];
%comb_rep(_, []) -> [];
%comb_rep(N, [H|T]=S) ->
%    [[H|L] || L <- comb_rep(N-1, S)] ++ comb_rep(N, T).


