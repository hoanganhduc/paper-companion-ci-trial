-- SPDX-License-Identifier: Apache-2.0
import SamplePaper.Sums
import Mathlib.Algebra.BigOperators.Intervals

/-!
# Sums of cubes

Lemma 3.1, Theorem 1.1 (Nicomachus's theorem) and Corollaries 3.2 and 3.3 of
the paper.
-/

namespace SamplePaper

open Finset

/-- Lemma 3.1: `triangular (n + 1) ^ 2 = triangular n ^ 2 + (n + 1) ^ 3`. -/
theorem triangular_sq_succ (n : ℕ) :
    triangular (n + 1) ^ 2 = triangular n ^ 2 + (n + 1) ^ 3 := by
  have h := two_mul_triangular n
  calc triangular (n + 1) ^ 2 = (triangular n + (n + 1)) ^ 2 := by rw [triangular_succ]
    _ = triangular n ^ 2 + (n + 1) * (2 * triangular n) + (n + 1) ^ 2 := by ring
    _ = triangular n ^ 2 + (n + 1) * (n * (n + 1)) + (n + 1) ^ 2 := by rw [h]
    _ = triangular n ^ 2 + (n + 1) ^ 3 := by ring

/-- Theorem 1.1 (Nicomachus's theorem): the sum of the first `n + 1` cubes is
the square of the `n`-th triangular number. -/
theorem nicomachus (n : ℕ) : ∑ i ∈ range (n + 1), i ^ 3 = triangular n ^ 2 := by
  induction n with
  | zero => simp [triangular]
  | succ n ih => rw [sum_range_succ, ih, triangular_sq_succ]

/-- Corollary 3.2: the cube `(n + 1) ^ 3` is the sum of the odd numbers `2 i + 1`
with `triangular n ≤ i < triangular (n + 1)`. -/
theorem cube_eq_sum_odd (n : ℕ) :
    ∑ i ∈ Ico (triangular n) (triangular (n + 1)), (2 * i + 1) = (n + 1) ^ 3 := by
  have hle : triangular n ≤ triangular (n + 1) := by
    rw [triangular_succ]
    exact Nat.le_add_right _ _
  have h : ∑ i ∈ range (triangular n), (2 * i + 1)
      + ∑ i ∈ Ico (triangular n) (triangular (n + 1)), (2 * i + 1)
      = ∑ i ∈ range (triangular (n + 1)), (2 * i + 1) :=
    sum_range_add_sum_Ico _ hle
  rw [sum_odd, sum_odd, triangular_sq_succ] at h
  exact Nat.add_left_cancel h

/-- Corollary 3.3: `4 (0 ^ 3 + 1 ^ 3 + ⋯ + n ^ 3) = (n (n + 1)) ^ 2`. -/
theorem four_mul_sum_cubes (n : ℕ) :
    4 * ∑ i ∈ range (n + 1), i ^ 3 = (n * (n + 1)) ^ 2 := by
  rw [nicomachus, ← two_mul_triangular]
  ring

end SamplePaper
