%%%-------------------------------------------------------------------
%%% @copyright (C) 2025, <COMPANY>
%%% @doc
%%% @end
%%% Created : 08. May 2025 13:00
%%%-------------------------------------------------------------------
-module(car_Dealership).

%% API
-export([listPrices/1]).

listPrices(Currency) ->
  CarList = getCarList(),
  printPrice(CarList, Currency).

printPrice([], Currency) ->
  true;

printPrice([Car | Rest], Currency) ->
  CarMap = getCarMap(),
  Price = maps:get(Car, CarMap),
  ConvertedPrice = convertPrice(Price, Currency),
  io:fwrite("The price for " ++ Car ++ "is " ++ integer_to_list(ConvertedPrice) ++ "\n"),
  printPrice(Rest, Currency).

convertPrice(Price, Currency) ->
  case Currency of
    euro -> round(Price * 1.12);
    gdp -> round(Price * 0.75);
    usd -> Price
  end.

getCarList() ->
  ["BMW", "Laborghini", "Ferrari"].

getCarMap() ->
  #{"BMW" => 150000, "Laborghini" => 50000, "Ferrari" => 70000}.

