import UniquantProofs.Step01_TimeCore
import UniquantProofs.Step02_LunarAxis
import Mathlib.Tactic

set_option linter.style.header false
namespace Uniquant.VerifiedExecutable

open Uniquant.TimeCore Uniquant.LunarAxis

/-- **Ausführbare, exakt gerundete Quantenadresse für rationale Zeitpunkte `t : ℚ`**
Berechnet `⌊t / (75/1012) + 1/2⌋` ohne Gleitkomma-Rundungsfehler. -/
def addr_rat (t : ℚ) : ℤ :=
  ⌊t * (1012 : ℚ) / (75 : ℚ) + 1 / 2⌋

/-- **Korrektheitsbeweis des ausführbaren Programms**
Die ausführbare Funktion `addr_rat` stimmt für jeden rationalen Zeitpunkt `t`
exakt mit der theoretischen Definition `addr (t : ℝ)` überein. -/
theorem addr_rat_matches_real (t : ℚ) :
    (addr_rat t : ℝ) = (addr (t : ℝ) : ℝ) := by
  unfold addr_rat addr q
  congr 1
  push_cast
  ring

/-- **Einstiegspunkt für das verifizierte Kommandozeilen-Programm `uniquant-cli`** -/
def runCli (args : List String) : IO Unit := do
  IO.println "UNIQUANT Verified Engine (Lean 4 Kernel Certified)"
  IO.println s!"Quantum q = 75/1012 s | Anchor period = {d_anchor} years"
  IO.println s!"Great Chart tau(529) = {tau_rat 529} q"
  IO.println s!"First Lunation nu(1)-nu(0) = {nu_rat 1 - nu_rat 0} q"
  match args with
  | [nStr] =>
    match nStr.toInt? with
    | some n => IO.println s!"tau({n}) = {tau_rat n} q"
    | none   => IO.println s!"Unbekanntes Argument: {nStr}"
  | _ => IO.println "Aufruf: lake exe uniquant-cli [Ankerjahr_n]"

end Uniquant.VerifiedExecutable

def main (args : List String) : IO Unit :=
  Uniquant.VerifiedExecutable.runCli args
