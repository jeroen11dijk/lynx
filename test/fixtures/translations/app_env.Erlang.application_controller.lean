module

public import Lynx
import Lynx.Runner.Elab
public import Erlang.application_controller._cutoffs

@[expose] public section

namespace Erlang.application_controller

section

set_option «match».ignoreUnusedAlts true

def «get_env/2» (_0 : Lynx.Term) (_1 : Lynx.Term) : Except Lynx.Exception Lynx.Term :=
  match _0, _1 with
  | Lynx.Term.atom "app_env", Lynx.Term.atom "zone" =>
    pure
      (Lynx.Term.tuple
        #[Lynx.Term.atom "ok",
          Lynx.Term.bitstring
            ⟨#[69, 117, 114, 111, 112, 101, 47, 65, 109, 115, 116, 101, 114, 100, 97, 109]⟩ 0
            (Lynx.Term.Bitstring.valid_aligned _)])
  | Lynx.Term.atom "app_env", Lynx.Term.atom "years" =>
    pure
      (Lynx.Term.tuple
        #[Lynx.Term.atom "ok", Lynx.Term.tuple #[Lynx.Term.integer 2000, Lynx.Term.integer 2100]])
  | Lynx.Term.atom "app_env", _5 => pure (Lynx.Term.atom "undefined")
  | _7, _8 => Erlang.application_controller.«undeclared_env/1» _0

def «get_env/3» (_0 : Lynx.Term) (_1 : Lynx.Term) (_2 : Lynx.Term) :
    Except Lynx.Exception Lynx.Term :=
  match _0, _1 with
  | Lynx.Term.atom "app_env", Lynx.Term.atom "zone" =>
    pure
      (Lynx.Term.bitstring
        ⟨#[69, 117, 114, 111, 112, 101, 47, 65, 109, 115, 116, 101, 114, 100, 97, 109]⟩ 0
        (Lynx.Term.Bitstring.valid_aligned _))
  | Lynx.Term.atom "app_env", Lynx.Term.atom "years" =>
    pure (Lynx.Term.tuple #[Lynx.Term.integer 2000, Lynx.Term.integer 2100])
  | Lynx.Term.atom "app_env", _7 => pure _2
  | _9, _10 => Erlang.application_controller.«undeclared_env/1» _0

end

end Erlang.application_controller
