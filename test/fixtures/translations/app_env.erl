-module(app_env).
-export([zone/0, setting/1, unset_requires/1, unset_ensures/1]).

%% A declared application's environment holds exactly its declared keys, and
%% reading it is pure.
-app_env([{app_env, [{zone, <<"Europe/Amsterdam">>}, {years, {2000, 2100}}]}]).

-law #{name => {unset, [key]}, requires => unset_requires, ensures => unset_ensures,
       proof => ~"""
cases key <;> simp [«unset_requires/1», Erlang.erlang.«is_atom/1»] at requires
simp [Erlang.erlang.«=/=/2»] at requires
simp [«unset_ensures/1», «setting/1», «zone/0», Erlang.application.«get_env/2»,
  Erlang.application.«get_env/3», Erlang.application_controller.«get_env/2»,
  Erlang.application_controller.«get_env/3», Erlang.erlang.«=:=/2», requires]
"""}.

zone() -> application:get_env(app_env, zone).

setting(Key) -> application:get_env(app_env, Key, unset).

unset_requires(Key) -> is_atom(Key) andalso Key =/= zone andalso Key =/= years.

unset_ensures(Key) -> setting(Key) =:= unset andalso zone() =:= {ok, <<"Europe/Amsterdam">>}.
