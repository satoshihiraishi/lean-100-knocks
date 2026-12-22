import Std

namespace Knock090

def run (n : Nat) : Nat → Nat
  | 0 => n
  | k + 1 => run (n - 1) k

theorem safe (n k : Nat) : run n k ≤ n := by
  induction k generalizing n with
  | zero => exact Nat.le_refl n
  | succ k ih =>
    simp only [run]
    exact Nat.le_trans (ih (n - 1)) (by omega)

theorem finishes (n : Nat) : run n n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simpa [run] using ih

end Knock090
