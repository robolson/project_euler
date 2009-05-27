-module(euler_019).
-export([countValidMonths/0, start/0]).

firstDayIsSunday(Y,M) -> calendar:day_of_the_week(Y,M,1) =:= 7.

countValidMonths() -> 
    YEARS = lists:seq(1901,2000),
    MONTHS = lists:seq(1,12),
    length( [1 || Y <- YEARS, M <- MONTHS, firstDayIsSunday(Y,M)] ).

start() -> io:format("~w~n", [countValidMonths()]).
