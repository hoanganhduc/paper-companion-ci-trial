-- SPDX-License-Identifier: Apache-2.0
import SamplePaper.Basic
import Mathlib.Tactic.Ring

/-!
# Triangular numbers and odd numbers

Lemmas 2.2 and 2.3 of the paper, and the step `triangular_succ` of the proof
of Lemma 2.2.
-/

namespace SamplePaper

open Finset

/-- The sum that defines `triangular (n + 1)` is the sum that defines
`triangular n` followed by the term `n + 1` (in the proof of Lemma 2.2). -/
theorem triangular_succ (n : ℕ) : triangular (n + 1) = triangular n + (n + 1) := by
  simp only [triangular]
  exact sum_range_succ (fun i => i) (n + 1)

/-- Lemma 2.2: twice the `n`-th triangular number is `n (n + 1)`. -/
theorem two_mul_triangular (n : ℕ) : 2 * triangular n = n * (n + 1) := by
  induction n with
  | zero => simp [triangular]
  | succ n ih =>
    rw [triangular_succ, mul_add, ih]
    ring

/-- Lemma 2.3: the sum of the first `n` odd numbers is `n ^ 2`. -/
theorem sum_odd (n : ℕ) : ∑ i ∈ range n, (2 * i + 1) = n ^ 2 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, ih]
    ring

end SamplePaper
