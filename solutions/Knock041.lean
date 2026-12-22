import Std

namespace Knock041

theorem allAddZero : ∀ n : Nat, n + 0 = n := by
  intro n
  exact Nat.add_zero n

end Knock041
