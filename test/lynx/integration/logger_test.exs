defmodule Lynx.Integration.LoggerTest do
  use ExUnit.Case, async: true
  use Lynx.Case

  require Logger

  def classify(value) when is_integer(value) do
    cond do
      value > 0 ->
        Logger.debug("positive #{value}")
        :positive

      value < 0 ->
        Logger.warning("negative #{value}", value: value)
        Logger.error(fn -> {"negative", [value: value]} end)
        :negative

      true ->
        Logger.info(fn -> "zero" end)
        Logger.log(:notice, "zero")
        :ok = Logger.bare_log(:info, "zero")
        :zero
    end
  end

  def sign(value), do: if(value > 0, do: 1, else: if(value < 0, do: -1, else: 0))

  laws "code that logs" do
    # Messages are never built, so interpolating them may be cut off.
    cutoff &String.Chars.to_string/1

    law classify_sign(value),
      requires: is_integer(value),
      ensures:
        classify(value) ==
          (case sign(value) do
             1 -> :positive
             -1 -> :negative
             0 -> :zero
           end),
      proof: ~LEAN"""
      cases value with
      | integer n =>
        rcases Int.lt_trichotomy n 0 with negative | rfl | positive
        · have : ¬0 < n := by omega
          simp [«classify_sign:ensures/1», «classify/1», «sign/1», negative, this,
            Elixir.Logger.«__should_log__/2»]
        · simp [«classify_sign:ensures/1», «classify/1», «sign/1»,
            Elixir.Logger.«__should_log__/2», Elixir.Logger.«bare_log/2», Elixir.Logger.«bare_log/3»]
        · simp [«classify_sign:ensures/1», «classify/1», «sign/1», positive,
            Elixir.Logger.«__should_log__/2»]
      | _ => simp [«classify_sign:requires/1»] at requires
      """
  end

  test "logging runs as usual outside laws" do
    assert classify(3) == :positive
    assert classify(-3) == :negative
    assert classify(0) == :zero
  end
end
