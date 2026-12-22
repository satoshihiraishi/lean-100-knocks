import Std

namespace Knock045

theorem counterexample : ¬(∀ n : Nat, n < 3) := by
  intro h
  exact (by decide : ¬(4 < 3)) (h 4)

end Knock045
