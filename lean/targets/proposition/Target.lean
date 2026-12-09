import Mathlib

open scoped BigOperators

/-- The sum of the largest entries, with each ordered position counted separately. -/
noncomputable def CaroGraswald419.topSum {d : ℕ}
    (f : Fin d × Fin d → ℝ) (m : ℕ) : ℝ :=
  (Finset.univ.powersetCard (min m (d * d))).sup'
    (Finset.powersetCard_nonempty.mpr (by simpa using Nat.min_le_right m (d * d)))
    (fun s => ∑ ij ∈ s, f ij)

/-- The admissible entry counts for the two independently sorted mean matrices. -/
def CaroGraswald419.admissibleIndices (d : ℕ) : Set ℤ :=
  {m | 0 ≤ m ∧ m ≤ (d : ℤ) ^ 2 ∧
    ∀ p : Fin d → ℝ, (∀ i, 0 ≤ p i) ∧ (∑ i, p i) = 1 →
      CaroGraswald419.topSum (fun ij => (p ij.1 + p ij.2) / 2) m.toNat +
        CaroGraswald419.topSum (fun ij => Real.sqrt (p ij.1 * p ij.2)) m.toNat ≤ (d : ℝ)}

/-- Caro–Graswald, arXiv:2009.06666v3, Conjecture 4.19, p. 18. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 0 < d → IsGreatest (CaroGraswald419.admissibleIndices d) (2 * (d : ℤ) - 5)
