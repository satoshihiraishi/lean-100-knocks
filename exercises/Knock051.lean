import Std

namespace Knock051

def addR (a : Nat) : Nat → Nat
  | 0 => a
  | n + 1 => Nat.succ (addR a n)

theorem zero_addR (n : Nat) : addR 0 n = n := by
  sorry -- TODO

end Knock051
