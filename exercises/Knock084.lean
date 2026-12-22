import Std

namespace Knock084

inductive Event where
  | deposit (amount : Nat)
  | withdraw (amount : Nat)

def step (balance : Int) : Event → Int
  | .deposit n => balance + Int.ofNat n
  | .withdraw n => if Int.ofNat n ≤ balance then balance - Int.ofNat n else balance

theorem preserve_nonnegative (b : Int) (e : Event) (h : 0 ≤ b) :
    0 ≤ step b e := by
  sorry -- TODO

end Knock084
