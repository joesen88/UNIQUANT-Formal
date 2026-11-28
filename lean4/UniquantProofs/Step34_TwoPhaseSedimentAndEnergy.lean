import Mathlib.Tactic

set_option linter.style.header false
namespace Uniquant.TwoPhaseSedimentAndEnergy

/-- **Zweiphasen-Massenerhaltung Schwebstoff + Sohle (`quant_native_solver.cpp`)** -/
theorem sediment_bed_mass_conservation (flux settle pick : ℝ) :
    (-flux - settle + pick) + (settle - pick) = -flux := by
  ring

/-- **Nicht-Negativität des tiefenabhängigen Formfaktors `cellG`** -/
theorem depth_factor_nonneg (depth_beta h href : ℝ) :
    0 ≤ max (0 : ℝ) (1 + depth_beta * (h / href - 1)) :=
  le_max_left 0 _

/-- **Thermodynamische Dissipativität der Zusatz-Slip-Reibung (`addedSlipDissipation`)** -/
theorem added_slip_dissipation_nonneg (c m w g ul v : ℝ)
    (hc : 0 ≤ c) (hm : 0 ≤ m) (hw : 0 ≤ w) (hg : 0 ≤ g) :
    0 ≤ (c * m * w * g * max (ul - v) 0) * (ul - v) := by
  rcases le_total (ul - v) 0 with hle | hge
  · rw [max_eq_right hle]; simp
  · rw [max_eq_left hge]
    have hcoeff : 0 ≤ c * m * w * g := by positivity
    nlinarith

end Uniquant.TwoPhaseSedimentAndEnergy
