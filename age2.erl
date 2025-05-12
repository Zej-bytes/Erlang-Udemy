%%%-------------------------------------------------------------------
%%% @doc
%%%
%%% @end
%%% Created : 12. May 2025 08:44
%%%-------------------------------------------------------------------
-module(age2).

%% API
-export([getType/1]).

getType(N) when N =< 12 ->
  child;
getType(N) when N =< 17  ->
  teen;
getType(N) when N >= 18 ->
  adult.