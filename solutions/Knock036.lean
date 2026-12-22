import Std

namespace Knock036

theorem intermediate (a b c : Nat) (hab : a = b) (hbc : b = c) : a + 1 = c + 1 := by
  have hac : a = c := Eq.trans hab hbc
  rw [hac]

end Knock036
