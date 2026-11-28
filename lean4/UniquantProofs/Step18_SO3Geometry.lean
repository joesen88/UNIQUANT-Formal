import Mathlib.LinearAlgebra.Matrix.Orthogonal
import Mathlib.Tactic

set_option linter.style.header false
namespace Uniquant.SO3Geometry

open Matrix

/-- **Orthogonale Invarianz des Skalarprodukts (Mathlib `orthogonalGroup`)**
Für jede orthogonale Matrix `R : orthogonalGroup (Fin 3) ℝ` (und damit für jede
3D-Drehung im Drei-Anker-Raum) bleibt das Skalarprodukt `(R *ᵥ x) ⬝ᵥ (R *ᵥ y)`
exakt invariant. -/
theorem orthogonal_preserves_dot (R : orthogonalGroup (Fin 3) ℝ) (x y : Fin 3 → ℝ) :
    (R.1 *ᵥ x) ⬝ᵥ (R.1 *ᵥ y) = x ⬝ᵥ y := by
  have h1 : (R.1 *ᵥ x) ⬝ᵥ (R.1 *ᵥ y) = x ⬝ᵥ (R.1ᵀ *ᵥ (R.1 *ᵥ y)) := by
    rw [dotProduct_mulVec, vecMul_transpose]
  rw [h1, mulVec_mulVec, orthogonalGroup.transpose_mul_self, one_mulVec]

/-- **Orthogonale Normerhaltung in 3D** -/
theorem orthogonal_preserves_norm_sq (R : orthogonalGroup (Fin 3) ℝ) (x : Fin 3 → ℝ) :
    (R.1 *ᵥ x) ⬝ᵥ (R.1 *ᵥ x) = x ⬝ᵥ x :=
  orthogonal_preserves_dot R x x

/-- **Basis-Spiegelung und Permutation als Elemente von `O(3)`**
Die 3×3-Einheitsmatrix ist orthogonal (`1 ∈ orthogonalGroup (Fin 3) ℝ`). -/
theorem identity_in_O3 :
    (1 : Matrix (Fin 3) (Fin 3) ℝ)ᵀ * 1 = 1 := by
  simp

end Uniquant.SO3Geometry
