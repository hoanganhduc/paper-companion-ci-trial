<!-- SPDX-License-Identifier: Apache-2.0 -->
# Correspondence between the paper and the Lean code

One section per main theorem, in the order of `companion/correspondence.json`.
No machine checks that a Lean statement means the same as the printed one; each
section records the comparison made by a person. Editing the paper passage or
the Challenge sets the status back to "pending".

## Theorem 1.1 (thm:main)

- Printed statement: for every integer $n \ge 0$,
  $\sum_{i=0}^{n} i^3 = \bigl( \sum_{i=0}^{n} i \bigr)^2$.
- Lean statement: `SamplePaper.nicomachus` in `SamplePaper/Cubes.lean`:
  `∑ i ∈ range (n + 1), i ^ 3 = triangular n ^ 2` for `n : ℕ`, where
  `triangular n = ∑ i ∈ range (n + 1), i` (`SamplePaper/Basic.lean`).
- Challenge: `audit/Nicomachus/`, digest
  `4a06f9aa9dc012b817146218944f9c453818ef599a04d25fbbcbdf405eb5894c`
- Differences from the printed statement: the Lean statement writes the sum
  $0 + 1 + \dots + n$ as `triangular n`, and the integers $n \ge 0$ are
  natural numbers.
- Not yet compared by a person; status: pending.
