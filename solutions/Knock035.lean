import Std

namespace Knock035

theorem leChain (a b c : Nat) (hab : a ≤ b) (hbc : b ≤ c) : a ≤ c := by
  apply Nat.le_trans hab
  exact hbc

end Knock035
