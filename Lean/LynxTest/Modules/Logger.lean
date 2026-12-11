module

import Lynx.Modules.Elixir.Logger
meta import LynxTest.ProofAudit

namespace LynxTest.Modules.Logger
open Lynx Elixir.Logger

/-- The `Logger` macros skip the message at every level, as with logging disabled. -/
theorem should_log_skips (module : Term) :
    «__should_log__/2» (.atom "emergency") module = .ok (.atom "nil") ∧
    «__should_log__/2» (.atom "alert") module = .ok (.atom "nil") ∧
    «__should_log__/2» (.atom "critical") module = .ok (.atom "nil") ∧
    «__should_log__/2» (.atom "error") module = .ok (.atom "nil") ∧
    «__should_log__/2» (.atom "warning") module = .ok (.atom "nil") ∧
    «__should_log__/2» (.atom "warn") module = .ok (.atom "nil") ∧
    «__should_log__/2» (.atom "notice") module = .ok (.atom "nil") ∧
    «__should_log__/2» (.atom "info") module = .ok (.atom "nil") ∧
    «__should_log__/2» (.atom "debug") module = .ok (.atom "nil") := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Other levels raise `function_clause`, as `Logger.__should_log__(:bogus, Foo)`
and `Logger.bare_log(:bogus, "x")` do in Elixir 1.20 on OTP 29. -/
theorem unknown_levels_raise (module message : Term) :
    «__should_log__/2» (.atom "bogus") module = .error (.error (.atom "function_clause")) ∧
    «__should_log__/2» (.integer 1) module = .error (.error (.atom "function_clause")) ∧
    «bare_log/2» (.atom "bogus") message = .error (.error (.atom "function_clause")) := by
  refine ⟨rfl, rfl, rfl⟩

/-- Logging returns `ok` without evaluating the message or the metadata. -/
theorem logging_returns_ok (level message location metadata : Term) :
    «__do_log__/4» level message location metadata = .ok (.atom "ok") ∧
    «bare_log/3» (.atom "info") message metadata = .ok (.atom "ok") ∧
    «bare_log/2» (.atom "debug") message = .ok (.atom "ok") := by
  refine ⟨rfl, rfl, rfl⟩

run_cmd do
  LynxTest.ProofAudit.checkModule `Lynx.Modules.Elixir.Logger
  LynxTest.ProofAudit.checkModule `LynxTest.Modules.Logger

end LynxTest.Modules.Logger
