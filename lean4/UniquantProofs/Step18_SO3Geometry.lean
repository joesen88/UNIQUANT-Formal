import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic

set_option linter.style.header false
namespace Uniquant.SO3Geometry

open Matrix

/-- **Orthogonale Invarianz des Skalarprodukts in 3D** -/
theorem orthogonal_preserves_dot (R : Matrix (Fin 3) (Fin 3) ℝ)
    (hR : Rᵀ * R = 1) (x y : Fin 3 → ℝ) :
    (R *ᵥ x) ⬝ᵥ (R *ᵥ y) = x ⬝ᵥ y := by
  simp [dotProduct_mulVec, vecMul_transpose, mulVec_mulVec, hR]

/-- **Orthogonale Normerhaltung in 3D (`‖Rx‖² = ‖x‖²`)** -/
theorem orthogonal_preserves_norm_sq (R : Matrix (Fin 3) (Fin 3) ℝ)
    (hR : Rᵀ * R = 1) (x : Fin 3 → ℝ) :
    (R *ᵥ x) ⬝ᵥ (R *ᵥ x) = x ⬝ᵥ x :=
  orthogonal_preserves_dot R hR x x

/-- **Abgeschlossenheit orthogonaler 3D-Transformationen unter Komposition** -/
theorem orthogonal_mul_closed (R₁ R₂ : Matrix (Fin 3) (Fin 3) ℝ)
    (h₁ : R₁ᵀ * R₁ = 1) (h₂ : R₂ᵀ * R₂ = 1) :
    (R₁ * R₂)ᵀ * (R₁ * R₂) = 1 := by
  calc
    (R₁ * R₂)ᵀ * (R₁ * R₂) = R₂ᵀ * (R₁ᵀ * R₁) * R₂ := by
      rw [transpose_mul, Matrix.mul_assoc, Matrix.mul_assoc, Matrix.mul_assoc]
    _ = R₂ᵀ * 1 * R₂ := by rw [h₁]
    _ = 1 := by rw [Matrix.mul_one, h₂]

end Uniquant.SO3Geometry
