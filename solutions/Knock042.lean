import Std

namespace Knock042

theorem specialize (P : Nat → Prop) (h : ∀ n : Nat, P n) : P 42 := by
  exact h 42

end Knock042
