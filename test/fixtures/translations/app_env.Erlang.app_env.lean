module

public import Lynx
import Lynx.Runner.Elab
public import Erlang.application
public import Lynx.Modules.Erlang.erlang

@[expose] public section

namespace Erlang.app_env

section

set_option «match».ignoreUnusedAlts true

def «zone/0» : Except Lynx.Exception Lynx.Term :=
  Erlang.application.«get_env/2» (Lynx.Term.atom "app_env") (Lynx.Term.atom "zone")

def «setting/1» (_0 : Lynx.Term) : Except Lynx.Exception Lynx.Term :=
  Erlang.application.«get_env/3» (Lynx.Term.atom "app_env") _0 (Lynx.Term.atom "unset")

def «unset_requires/1» (_0 : Lynx.Term) : Except Lynx.Exception Lynx.Term :=
  Lynx.Except.andAlso (Erlang.erlang.«is_atom/1» _0)
    (Lynx.Except.andAlso (Erlang.erlang.«=/=/2» _0 (Lynx.Term.atom "zone"))
      (Erlang.erlang.«=/=/2» _0 (Lynx.Term.atom "years")))

def «unset_ensures/1» (_0 : Lynx.Term) : Except Lynx.Exception Lynx.Term := do
  let _2 ← «setting/1» _0
  Lynx.Except.andAlso (Erlang.erlang.«=:=/2» _2 (Lynx.Term.atom "unset")) do
      let _3 ← «zone/0»
      Erlang.erlang.«=:=/2» _3
          (Lynx.Term.tuple
            #[Lynx.Term.atom "ok",
              Lynx.Term.bitstring
                ⟨#[69, 117, 114, 111, 112, 101, 47, 65, 109, 115, 116, 101, 114, 100, 97, 109]⟩ 0
                (Lynx.Term.Bitstring.valid_aligned _)])

end

end Erlang.app_env
