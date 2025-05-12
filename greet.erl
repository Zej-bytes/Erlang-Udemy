%%%-------------------------------------------------------------------
%%% @copyright (C) 2025, <COMPANY>
%%% @doc
%%% @end
%%% Created : 07. May 2025 14:28
%%%-------------------------------------------------------------------
-module(greet).

%% API
-export([greet/1]).
greet([])->
  true;

greet([First | Rest]) ->
  io:fwrite("Hello " ++ First ++ "\n"),
  greet(Rest).
