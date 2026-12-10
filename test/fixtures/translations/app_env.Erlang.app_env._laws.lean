module

public import Lynx
import Lynx.Runner.Elab
public import Erlang.app_env
meta import Erlang.app_env

@[expose] public section

namespace Erlang.app_env._laws

theorem «unset/1» (key : Lynx.Term) (canonical_key : Lynx.Term.Canonical key)
    (requires : «unset_requires/1» key = Except.ok Lynx.Term.true) :
    «unset_ensures/1» key = Except.ok Lynx.Term.true := by
  cases key <;> simp [«unset_requires/1», Erlang.erlang.«is_atom/1»] at requires
  simp [Erlang.erlang.«=/=/2»] at requires
  simp [«unset_ensures/1», «setting/1», «zone/0», Erlang.application.«get_env/2»,
    Erlang.application.«get_env/3», Erlang.application_controller.«get_env/2»,
    Erlang.application_controller.«get_env/3», Erlang.erlang.«=:=/2», requires]

end Erlang.app_env._laws
