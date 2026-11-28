import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

set_option linter.style.header false
namespace Uniquant.OptimalityProofs

/-- **Optimalität 1: Primzahl-Eigenschaft der beiden UNIQUANT-Moduli 13 und 23** -/
theorem moduli_13_23_prime :
    Nat.Prime 13 ∧ Nat.Prime 23 := by
  constructor <;> decide

/-- **Optimalität 2: Teilerfremdheit und kleinstes gemeinsames Vielfaches 299** -/
theorem coprime_and_lcm_299 :
    Nat.Coprime 13 23 ∧ Nat.lcm 13 23 = 299 := by
  constructor <;> decide

/-- **Minimalität des Gitter-Nenners 299 (Unmöglichkeit eines kleineren Nenners)** -/
theorem no_smaller_common_denominator (m : ℕ) (hm0 : 0 < m)
    (h13 : 13 ∣ m) (h23 : 23 ∣ m) : 299 ≤ m := by
  have hlcm : Nat.lcm 13 23 ∣ m := Nat.lcm_dvd h13 h23
  rw [coprime_and_lcm_299.2] at hlcm
  exact Nat.le_of_dvd hm0 hlcm

/-- **Exakte Grenzpunkt-Zählung für das 35-Klassen-Gitter** -/
theorem lattice_boundary_counts :
    13 + 23 - 1 = 35 ∧ 13 + 23 = 36 := by
  decide

end Uniquant.OptimalityProofs
