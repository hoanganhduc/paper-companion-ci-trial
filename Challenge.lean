import Challenge.Basic
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Intervals

/-!
# The main results as statements to check

This file states the main results of `SamplePaper.Cubes`, each with `sorry` in place of its proof.
The files in `Challenge/` repeat every definition of this project that these statements use.
They import nothing from the project, so they can be read on their own.

`lake comparator --config comparator.json` compares this file with `SamplePaper.Cubes`. The
configuration names all theorems below. The comparison succeeds only if

* every theorem below is proved in `SamplePaper.Cubes` with the same statement;
* every definition behind the statements has the same type and the same body on both sides;
* the proofs use no axioms except `propext`, `Quot.sound` and `Classical.choice`;
* the Lean kernel accepts the proofs.

A reader who wants to know what has been proved therefore needs to read only this file and its imports.
The comparison ignores comments and the names of bound variables. Whether the definitions express the
notions of the paper remains a question for the reader. The `sorry`s here are intentional. No other
file of the project imports this one or contains a `sorry`.

## How to read the statements

* The variable `n : ℕ` represents a nonnegative integer.
* `Finset.range (n + 1)` consists of the integers from zero through `n`.
* `SamplePaper.triangular n` is the sum of those integers, as in Definition 2.1.
* The statement has no external hypothesis.
-/

open Finset

/-- Theorem 1.1 (Nicomachus's theorem).

“For every integer $n \ge 0$,
\[
  \sum_{i=0}^{n} i^3 = \Bigl( \sum_{i=0}^{n} i \Bigr)^2 .
\]”

Both sums start at zero and include the term with index `n`. The definition
of `SamplePaper.triangular` supplies the sum inside the square. -/
theorem SamplePaper.nicomachus (n : ℕ) :
    ∑ i ∈ range (n + 1), i ^ 3 = SamplePaper.triangular n ^ 2 := by sorry
