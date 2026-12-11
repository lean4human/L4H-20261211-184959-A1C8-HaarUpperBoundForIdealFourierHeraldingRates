import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ≤ n →
    let fourierRate : ℚ :=
      ((-1 : ℚ) / (n : ℚ)) ^ (n - 1) * (Nat.factorial (n - 1) : ℚ) *
        Finset.sum (Finset.range n) (fun t =>
          ((n : ℚ) - (t : ℚ)) * (-(n : ℚ)) ^ t / (Nat.factorial t : ℚ))
    (fourierRate : ℝ) ≤ 1 / (4 * (1 - 1 / (2 * (n : ℝ))))
