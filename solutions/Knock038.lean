import Std

namespace Knock038

theorem zeroOrNot (n : Nat) : n = 0 ∨ n ≠ 0 := by
  by_cases h : n = 0
  · exact Or.inl h
  · exact Or.inr h

end Knock038
