module

public import Lynx
import Lynx.Runner.Elab
public import Erlang.application_controller

@[expose] public section

namespace Erlang.application

section

set_option «match».ignoreUnusedAlts true

def «get_env/2» (_0 : Lynx.Term) (_1 : Lynx.Term) : Except Lynx.Exception Lynx.Term :=
  Erlang.application_controller.«get_env/2» _0 _1

def «get_env/3» (_0 : Lynx.Term) (_1 : Lynx.Term) (_2 : Lynx.Term) :
    Except Lynx.Exception Lynx.Term :=
  Erlang.application_controller.«get_env/3» _0 _1 _2

end

end Erlang.application
