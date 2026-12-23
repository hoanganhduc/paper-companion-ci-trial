import Mathlib.Algebra.BigOperators.Intervals

/-! Trial challenge that imports Mathlib. -/
namespace CiTrial

theorem sum_range_id_mul_two (n : ℕ) : (∑ i ∈ Finset.range n, i) * 2 = n * (n - 1) := by
  sorry

end CiTrial
