import Std

namespace Knock034

theorem calcExample (a b : Nat) (h : a = b) : a + 0 = b := by
  calc
    a + 0 = a := Nat.add_zero a
    _ = b := h

end Knock034
