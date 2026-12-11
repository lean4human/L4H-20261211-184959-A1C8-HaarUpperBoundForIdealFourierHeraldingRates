import Target

/-- At size three, Eq. (III.9) of Saied et al. gives the Fourier rate `1 / 3`,
while Eq. (D.2) gives the Haar mean `3 / 10`. -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro bound
  unfold wishpool_target_prop at bound
  let n : ℕ := 3
  let fourierRate : ℚ :=
    ((-1 : ℚ) / (n : ℚ)) ^ (n - 1) * (Nat.factorial (n - 1) : ℚ) *
      Finset.sum (Finset.range n) (fun t =>
        ((n : ℚ) - (t : ℚ)) * (-(n : ℚ)) ^ t / (Nat.factorial t : ℚ))
  have fourierAtThree : fourierRate = (1 : ℚ) / 3 := by
    norm_num [fourierRate, n, Finset.sum_range_succ, Nat.factorial]
  have haarAtThree : (1 : ℝ) / (4 * (1 - 1 / (2 * (n : ℝ)))) = 3 / 10 := by
    norm_num [n]
  have atThree := bound n (Nat.le_refl 3)
  change (fourierRate : ℝ) ≤ 1 / (4 * (1 - 1 / (2 * (n : ℝ)))) at atThree
  rw [fourierAtThree, haarAtThree] at atThree
  norm_num [Rat.cast_div] at atThree
