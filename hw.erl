%%%-------------------------------------------------------------------
%%% @copyright (C) 2025, <COMPANY>
%%% @doc
%%%
%%% @end
%%% Created : 05. May 2025 13:46
%%%-------------------------------------------------------------------
-module(hw).

%% API
-export([helloworld/0, helloworld/1]).

helloworld() ->
  "Hello World".

helloworld(X)->
  "Hello " ++ X.
