import UniquantProofs.Step01_TimeCore
import UniquantProofs.Step02_LunarAxis
import Mathlib.Tactic

set_option linter.style.header false
namespace Uniquant.NumericalVerification

open Uniquant.TimeCore Uniquant.LunarAxis

theorem quantum_calibration_exact :
    (1012 : ℝ) * q = 75 ∧ (1012 : ℕ) = 4 * 11 * 23 := by
  constructor
  · unfold q; norm_num
  · norm_num

theorem great_chart_529_exact_quants :
    tau_rat 529 = (225252117154 : ℚ) := by
  unfold tau_rat Y_anchor b_anchor g_anchor d_anchor
  norm_num

theorem anchor_step_modular_inverse :
    (b_anchor * 18) ≡ 1 [ZMOD 23] := by
  decide

theorem first_lunation_exact_quants :
    nu_rat 1 - nu_rat 0 = (34427469 : ℚ) + (114010 : ℚ) / (279841 : ℚ) := by
  unfold nu_rat A_lunar G_lunar d_lunar
  norm_num

end Uniquant.NumericalVerification
