-- SPDX-License-Identifier: Apache-2.0
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Triangular numbers

The definition that the statement of the main theorem uses. The Challenge
`audit/Nicomachus` holds a copy of this file under the same module name.
-/

namespace SamplePaper

open Finset

/-- The `n`-th triangular number `0 + 1 + ⋯ + n` (Definition 2.1 of the paper). -/
def triangular (n : ℕ) : ℕ := ∑ i ∈ range (n + 1), i

end SamplePaper
