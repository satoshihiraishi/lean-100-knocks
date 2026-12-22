import Std

namespace Knock083

inductive Event where
  | deposit (amount : Nat)
  | withdraw (amount : Nat)

def step (balance : Int) : Event → Int
  | .deposit n => balance + Int.ofNat n
  | .withdraw n => if Int.ofNat n ≤ balance then balance - Int.ofNat n else balance

theorem reject_insufficient (b : Int) (n : Nat) (h : b < Int.ofNat n) :
    step b (.withdraw n) = b := by
  simp only [step]
  split <;> omega

end Knock083
