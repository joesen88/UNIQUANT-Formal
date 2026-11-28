import Mathlib.Tactic

set_option linter.style.header false
namespace Uniquant.HydroAndIntegerAudit

/-- **Symmetrische Trunc-Division (Ungerade Vorzeichen-Symmetrie, `quant_integer_ledger.py`)**
Die ganzzahlige Division zur Null hin `Int.tdiv` erfüllt exakt `(-N).tdiv D = -(N.tdiv D)`,
was die exakte Reversibilität unter Flussumkehr `Q ↦ -Q` garantiert. -/
theorem trunc_div_odd_symmetry (N D : ℤ) :
    (-N).tdiv D = -(N.tdiv D) :=
  Int.neg_tdiv N D

/-- **Exakte `_trunc_divmod`-Zerlegung (`quant_integer_ledger.py`)**
Für `q = N.tdiv D` und `r = N - D * q` gilt exakt `D * q + r = N`. -/
theorem trunc_div_mod_exact (N D : ℤ) :
    let q := N.tdiv D
    let r := N - D * q
    D * q + r = N := by
  dsimp only
  ring

/-- **CUSUM-Rekursion: Nicht-Negativität und Epochen-Reset (`quant_integer_diagnostics.py`)** -/
theorem cusum_nonneg_and_reset (S_prev u k : ℚ) (huk : u ≤ k) :
    0 ≤ max (0 : ℚ) (S_prev + u - k) ∧ max (0 : ℚ) (0 + u - k) = 0 := by
  refine ⟨le_max_left 0 _, max_eq_left ?_⟩
  linarith

/-- **Tridiagonale M-Matrix-Diagonaldominanz (`quant_integer_solver.py`)** -/
theorem tridiag_m_matrix_strict_dominance (d l u : ℝ)
    (hl : l ≤ 0) (hu : u ≤ 0) (hδ : 0 < d + l + u) :

    |l| + |u| < d := by
  rw [abs_of_nonpos hl, abs_of_nonpos hu]
  linarith

/-- **Impuls-Kontrolllängen-Teleskopsumme (`review_quant_boundary_reaches.py`)** -/
theorem impulse_control_lengths_sum (dx₀ dx₁ dx₂ : ℝ) :
    dx₀ / 2 + (dx₀ + dx₁) / 2 + (dx₁ + dx₂) / 2 + dx₂ / 2 = dx₀ + dx₁ + dx₂ := by
  ring

end Uniquant.HydroAndIntegerAudit
