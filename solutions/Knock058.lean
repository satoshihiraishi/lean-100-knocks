import Std

namespace Knock058

theorem twice_is_even (n : Nat) : ∃ k : Nat, 2 * n = k + k := by
  exact ⟨n, by omega⟩

end Knock058
