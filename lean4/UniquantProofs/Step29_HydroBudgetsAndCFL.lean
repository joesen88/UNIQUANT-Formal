import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic

set_option linter.style.header false
namespace Uniquant.HydroBudgetsAndCFL

/-- **Hydrostatisches Flächenmoment (`I₁(h) = b·h²/2 + m·h³/3` in `quant_native_solver.cpp`)**
Die Ableitung des hydrostatischen Druckmoments `I₁(h)` nach der Wassertiefe `h`
ergibt exakt die Trapez-Querschnittsfläche `A(h) = b * h + m * h²`. -/
theorem hydrostatic_moment_deriv (b m h : ℝ) :
    HasDerivAt (fun s => b * s ^ 2 / 2 + m * s ^ 3 / 3) (b * h + m * h ^ 2) h := by
  have h2 : HasDerivAt (fun s => s ^ 2) (2 * h) h := by
    convert (hasDerivAt_id h).pow 2 using 1; norm_num
  have h3 : HasDerivAt (fun s => s ^ 3) (3 * h ^ 2) h := by
    convert (hasDerivAt_id h).pow 3 using 1; norm_num
  convert ((h2.const_mul b).div_const 2).add ((h3.const_mul m).div_const 3) using 1
  ring

/-- **Positivität und Schranke der hydraulischen Tiefe im Trapezprofil**
Für `b > 0`, `m ≥ 0` und `h > 0` gilt `0 < (b * h + m * h²) / (b + 2 * m * h) ≤ h`. -/
theorem trapezoid_hydraulic_depth_bounds (b m h : ℝ) (hb : 0 < b) (hm : 0 ≤ m) (hh : 0 < h) :
    0 < (b * h + m * h ^ 2) / (b + 2 * m * h) ∧
    (b * h + m * h ^ 2) / (b + 2 * m * h) ≤ h := by
  have hden : 0 < b + 2 * m * h := by positivity
  refine ⟨div_pos (by positivity) hden, ?_⟩
  rw [div_le_iff₀ hden]
  nlinarith

/-- **Positivität des CFL-Zeitschritts (`cfl` in `quant_native_solver.cpp`)** -/
theorem cfl_step_positive (dt_cap dx c u : ℝ)
    (hcap : 0 < dt_cap) (hdx : 0 < dx) (hc : 0 < c) :
    0 < min dt_cap (0.3 * dx / (c + 2 * |u|)) := by
  have hden : 0 < c + 2 * |u| := by positivity
  exact lt_min hcap (div_pos (by positivity) hden)

end Uniquant.HydroBudgetsAndCFL
