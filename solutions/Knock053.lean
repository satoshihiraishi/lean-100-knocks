import Std

namespace Knock053

theorem add_assoc_induction (a b c : Nat) :
    (a + b) + c = a + (b + c) := by
  induction c with
  | zero => simp
  | succ c ih => simp only [Nat.add_succ, ih]

end Knock053
