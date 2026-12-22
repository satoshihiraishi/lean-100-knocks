import Std

namespace Knock054

def sumTo : Nat → Nat
  | 0 => 0
  | n + 1 => sumTo n + (n + 1)

theorem sum_formula (n : Nat) :
    2 * sumTo n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    calc
      2 * sumTo (n + 1) = 2 * sumTo n + 2 * (n + 1) := by
        rw [sumTo, Nat.mul_add]
      _ = (n + 1) * (n + 1 + 1) := by
        rw [ih]
        simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
        omega

end Knock054
