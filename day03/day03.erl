-module(day03).
-export([part1/1]).

part1(FileName) ->
    {ok, Bin} = file:read_file(FileName),
 	Lines = binary:split(Bin, <<"\n">>, [global, trim_all]),

	%Grid = array:from_list([array:from_list(Row) || Row <- Lines]),
	Grid = array:from_list(
    	[array:from_list([<<C:8>> || C <- binary_to_list(Row)]) || Row <- Lines]
	),
	run(Grid).
	  %NiceLines = [X || X <:- Lines, is_nice(X)].
      
run(Grid) ->
	walk(Grid, fun find_squares/4).


find_squares(Row, Col, _Grid, Size) when Row =:= Size - 1 orelse Col =:= Size -1 -> 0;

find_squares(Row, Col, Grid, Size) -> 
	io:format("finding for: Row ~w Col ~w~n", [Row, Col]),	
	%Found = [ 1 || Curr <- lists:seq(Y + 1, R - 1), array:get(Curr, Row) =:= <<"#">> andalso array:get(Y, array:get(Curr, Grid)) =:= <<"#">> andalso array:get(Curr, array:get(Curr, Grid)) =:= <<"#">>],

	Max = if
		Col > Row -> Size - Col;
		true -> Size - Row
	end,


	%Found = [1 || Curr <- lists:seq(Col + 1, Size - 1),
	%			   get_value(Row, Curr, Grid) =:= <<"#">> 
	%			   andalso get_value(Row + Curr, Col, Grid) =:= <<"#">> 
	%			   andalso get_value(Row+Curr, Curr, Grid) =:= <<"#">>],

	Found = [1 || Curr <- lists:seq(1, Max -1 ), 
				  get_value(Row, Col + Curr, Grid) =:= <<"#">>
				  andalso get_value(Row + Curr, Col, Grid) =:= <<"#">>
				  andalso get_value(Row + Curr, Col + Curr, Grid) =:= <<"#">>],


	F = lists:sum(Found),
	io:format("Row: ~w Col: ~w Found: ~w~n", [Row, Col, F]),
	F.


get_value(Row, Col, Grid) -> 
	io:format("get value: Row ~w Col ~w~n", [Row, Col]),
	array:get(Col, array:get(Row, Grid)).


walk(Grid, Fun) ->
    R = array:size(Grid),
    Found = [ Fun(Row, Col, Grid, R) || Row <- lists:seq(0, R - 2),
                       Col <- lists:seq(0, R - 2), % grid is square
                       array:get(Col, array:get(Row, Grid)) =:= <<"#">> ],  		
	lists:sum(Found).

