import Mathlib.Algebra.BigOperators.Intervals

/-! Proof of the Mathlib trial challenge, by the Mathlib lemma `Finset.sum_range_id_mul_two`. -/
namespace CiTrial

theorem sum_range_id_mul_two (n : ℕ) : (∑ i ∈ Finset.range n, i) * 2 = n * (n - 1) :=
  Finset.sum_range_id_mul_two n

end CiTrial
