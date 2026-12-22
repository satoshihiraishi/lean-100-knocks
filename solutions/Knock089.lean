import Std

namespace Knock089

def replay (balance : Int) : List Int → Int
  | [] => balance
  | delta :: es => replay (balance + delta) es

theorem checkpoint_equivalent (s : Int) (xs ys : List Int) :
    replay s (xs ++ ys) = replay (replay s xs) ys := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih => simp [replay, ih]

end Knock089
