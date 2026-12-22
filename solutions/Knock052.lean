import Std

namespace Knock052

theorem add_comm_induction (a b : Nat) : a + b = b + a := by
  induction b with
  | zero => simp
  | succ b ih => simp only [Nat.add_succ, Nat.succ_add, ih]

end Knock052
