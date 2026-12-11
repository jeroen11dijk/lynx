module

public import Lynx.Term

@[expose] public section

/-! The functions Elixir's `Logger` macros expand to, with logging disabled,
as `config :logger, level: :none` disables it. A call such as
`Logger.info("hi #{x}")` expands to a case on `Logger.__should_log__/2`, which
returns `nil` for every level, so it returns `:ok` without building the
message or its metadata, and without calling a function given for them.
Laws therefore hold for code that logs as they hold with logging disabled:
they do not see a message whose building would raise, nor `Logger`'s own
configuration, handlers or process metadata. `Logger`'s implementation is
not translated. -/

namespace Elixir.Logger

open Lynx

/-- The level to log at, or `nil` to skip the message, as the `Logger` macros
ask: `nil` for each of Elixir's levels and the deprecated `:warn`, as with
logging disabled. Other terms raise `function_clause`, as
`logger_config:allow/2` does. -/
def «__should_log__/2» (level _module : Term) : Except Exception Term :=
  match level with
  | .atom "emergency" | .atom "alert" | .atom "critical" | .atom "error" | .atom "warning"
  | .atom "warn" | .atom "notice" | .atom "info" | .atom "debug" => .ok (.atom "nil")
  | _ => .error (.error (.atom "function_clause"))

/-- Log a message the `Logger` macros were told to log, returning `ok`. They
are never told to (`«__should_log__/2»`), so the message, which may be a
function, is not evaluated. -/
def «__do_log__/4» (_level _message _location _metadata : Term) : Except Exception Term :=
  .ok (.atom "ok")

/-- Log a message without the macros' checks, returning `ok`: with logging
disabled, the message, which may be a function, and the metadata are not
evaluated. Levels `«__should_log__/2»` rejects raise `function_clause`, as
`logger_config:allow/1` does. -/
def «bare_log/3» (level _message _metadata : Term) : Except Exception Term :=
  match «__should_log__/2» level .nil with
  | .ok _ => .ok (.atom "ok")
  | .error exception => .error exception

/-- `bare_log/3` without metadata. -/
def «bare_log/2» (level message : Term) : Except Exception Term :=
  «bare_log/3» level message .nil

end Elixir.Logger

end
