%%%-------------------------------------------------------------------
%%% @author
%%% @copyright (C) 2025, <COMPANY>
%%% @doc
%%%
%%% @end
%%% Created : 06. May 2025 10:19
%%%-------------------------------------------------------------------
-module(factorial).

%% API
-export([factorial/1]).

factorial(1)->
  1;
factorial(N)->
  N * factorial(N-1).

