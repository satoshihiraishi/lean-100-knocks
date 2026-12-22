import Std

namespace Knock076

def sumRec : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumRec xs

def sumAcc : List Nat → Nat → Nat
  | [], acc => acc
  | x :: xs, acc => sumAcc xs (acc + x)

theorem sumAcc_spec (xs : List Nat) (acc : Nat) :
    sumAcc xs acc = acc + sumRec xs := by
  induction xs generalizing acc with
  | nil => simp [sumAcc, sumRec]
  | cons x xs ih => simp [sumAcc, sumRec, ih, Nat.add_assoc]

theorem sums_agree (xs : List Nat) :
    sumAcc xs 0 = sumRec xs := by
  simp [sumAcc_spec]

end Knock076
