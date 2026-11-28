import UniquantProofs.Step01_TimeCore
import UniquantProofs.Step02_LunarAxis
import Mathlib.Tactic

set_option linter.style.header false
namespace Uniquant.NumericalVerification

open Uniquant.TimeCore Uniquant.LunarAxis

/-- **Exaktes Zertifikat 1: Kalibrierung des Zeitquants `q = 75 / 1012 s`**
`1012 * q = 75` exakt, und `1012 = 4 * 11 * 23`. -/
theorem quantum_calibration_exact :
    (1012 : ℝ) * q = 75 ∧ (1012 : ℕ) = 4 * 11 * 23 := by
  constructor
  · unfold q; norm_num
  · decide

/-- **Exaktes Zertifikat 2: Großkarten-Wert `τ(529)` aus `zyklus23.py`**
Nach exakt 529 Anker-Jahren beträgt die verstrichene Quantenzahl
`τ(529) = 225 252 117 154 q` ohne jeden Restbruch. -/
theorem great_chart_529_exact_quants :
    tau_rat 529 = (225252117154 : ℚ) := by
  unfold tau_rat Y_anchor b_anchor g_anchor d_anchor
  norm_num

/-- **Exaktes Zertifikat 3: Modulares Inverses der Schrittweite 9 modulo 23**
Da `9 * 18 = 162 = 7 * 23 + 1`, existiert ein eindeutiger Rückschritt-Faktor `18`
auf dem 23er-Phasenring (`b_anchor * 18 ≡ 1 [ZMOD 23]`). -/
theorem anchor_step_modular_inverse :
    (b_anchor * 18) ≡ 1 [ZMOD 23] := by
  decide

/-- **Exaktes Zertifikat 4: Exakter Startwert der Lunar-Parabel (`k = 0`)**
Die erste Lunation (`k = 0`) dauert exakt `34 427 469 + 114 010 / 279 841` Quants. -/
theorem first_lunation_exact_quants :
    nu_rat 1 - nu_rat 0 = (34427469 : ℚ) + (114010 : ℚ) / (279841 : ℚ) := by
  unfold nu_rat A_lunar G_lunar d_lunar
  norm_num

end Uniquant.NumericalVerification
