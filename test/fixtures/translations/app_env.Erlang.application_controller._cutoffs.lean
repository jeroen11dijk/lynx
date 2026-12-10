module

public import Lynx
import Lynx.Runner.Elab

@[expose] public section

namespace Erlang.application_controller._cutoffs

section

set_option «match».ignoreUnusedAlts true

def _root_.Erlang.application_controller.«undeclared_env/1» (_0 : Lynx.Term) :
    Except Lynx.Exception Lynx.Term :=
  Lynx.Except.cutoff ":application_controller.undeclared_env/1"

end

end Erlang.application_controller._cutoffs
