import Std

namespace Knock089

def replay (balance : Int) : List Int → Int
  | [] => balance
  | delta :: es => replay (balance + delta) es

theorem checkpoint_equivalent (s : Int) (xs ys : List Int) :
    replay s (xs ++ ys) = replay (replay s xs) ys := by
  sorry -- TODO

end Knock089
