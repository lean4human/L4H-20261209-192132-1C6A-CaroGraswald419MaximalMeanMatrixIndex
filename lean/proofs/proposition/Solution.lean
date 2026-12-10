-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.QuantumChannels.MarkovianDivisibilityMaximalIndex

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro conjecture
  have boundary := D5.S3.Quantum.QuantumChannels.MarkovianDivisibilityMaximalIndex.result.2
  have admissibleTwo : (2 : ℤ) ∈ CaroGraswald419.admissibleIndices 3 :=
    ⟨by decide, by decide, boundary.1⟩
  have impossible : (2 : ℤ) ≤ 1 := (conjecture 3 (by decide)).2 admissibleTwo
  exact (by decide : ¬ (2 : ℤ) ≤ 1) impossible
