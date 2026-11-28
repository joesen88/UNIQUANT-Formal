import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic

set_option linter.style.header false
namespace Uniquant.SpectralCounterexamples

/-- **all at once - maybe?, Proposition 3.1 (Gewichtete Normerhaltung)**
Für ein Oszillatorsystem mit `x'(t) = ω * y(t)` und `y'(t) = -ω * x(t)`
bleibt die gewichtete quadratische Norm `E_W(t) = w * (x(t)² + y(t)²)`
exakt erhalten (`d/dt E_W(t) = 0`), unabhängig vom Gewicht `w`. -/
theorem weighted_norm_conservation (x y : ℝ → ℝ) (w ω t : ℝ)
    (hx : HasDerivAt x (ω * y t) t)
    (hy : HasDerivAt y (-ω * x t) t) :
    HasDerivAt (fun s => w * (x s ^ 2 + y s ^ 2)) 0 t := by
  have hx2 : HasDerivAt (fun s => x s ^ 2) (2 * x t * (ω * y t)) t := by
    convert hx.pow 2 using 1; norm_num; ring
  have hy2 : HasDerivAt (fun s => y s ^ 2) (2 * y t * (-ω * x t)) t := by
    convert hy.pow 2 using 1; norm_num; ring
  convert (hx2.add hy2).const_mul w using 1
  ring

/-- **all at once - maybe?, Proposition 4.1 (Unbeschränkte Gradienten)**
Zu jeder Schranke `C : ℝ` existiert ein Modenindex `n : ℕ`, sodass das
Gradienten-Energiegewicht `n²` strikt größer als `C` ist. -/
theorem unbounded_gradient_energy (C : ℝ) :
    ∃ n : ℕ, C < (n : ℝ) ^ 2 := by
  obtain ⟨n, hn⟩ := exists_nat_gt (max C 1)
  refine ⟨n, ?_⟩
  have h1 : 1 < (n : ℝ) := lt_of_le_of_lt (le_max_right C 1) hn
  have hC : C < (n : ℝ) := lt_of_le_of_lt (le_max_left C 1) hn
  nlinarith

/-- **all at once - maybe?, Proposition 8.1 (Spektrallücken-Kollaps)**
Obwohl die Lücke `1 / (n + 1)` für jedes endliche `n` positiv ist,
wird sie für hinreichend großes `n` kleiner als jedes beliebige `ε > 0`. -/
theorem spectral_gap_vanishes (ε : ℝ) (hε : 0 < ε) :
    ∃ n : ℕ, 0 < (1 : ℝ) / ((n : ℝ) + 1) ∧ (1 : ℝ) / ((n : ℝ) + 1) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
  refine ⟨n, by positivity, ?_⟩
  rw [div_lt_iff₀ (by positivity)]
  have h1 : 1 < ε * (n : ℝ) := (div_lt_iff₀ hε).mp hn
  nlinarith

end Uniquant.SpectralCounterexamples
