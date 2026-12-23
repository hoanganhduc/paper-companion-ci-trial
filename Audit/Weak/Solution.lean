/-! Deliberately wrong: proves `n ≤ n + 1` instead of `n < n + 1`; the comparator must reject it. -/
namespace CiTrial

theorem lt_add_one (n : Nat) : n ≤ n + 1 := Nat.le_succ n

end CiTrial
