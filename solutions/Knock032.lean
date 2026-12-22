import Std

namespace Knock032

theorem rewriteAdd (a b : Nat) (h : a = b) : a + 2 = b + 2 := by
  rw [h]

end Knock032
