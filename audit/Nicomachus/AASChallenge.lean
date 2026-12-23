-- SPDX-License-Identifier: Apache-2.0
import SamplePaper.Basic
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Intervals

/-! Challenge for `SamplePaper.nicomachus`, Theorem 1.1 of the paper. `SamplePaper/Basic.lean`
repeats the library's module of the same name. The Mathlib imports are those that the library file
`SamplePaper/Cubes.lean` has through its imports, so that the statement elaborates as it does there. -/

open Finset

theorem SamplePaper.nicomachus (n : ℕ) :
    ∑ i ∈ range (n + 1), i ^ 3 = SamplePaper.triangular n ^ 2 := by
  sorry
