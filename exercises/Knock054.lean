import Std

namespace Knock054

def sumTo : Nat → Nat
  | 0 => 0
  | n + 1 => sumTo n + (n + 1)

theorem sum_formula (n : Nat) :
    2 * sumTo n = n * (n + 1) := by
  sorry -- TODO

end Knock054
