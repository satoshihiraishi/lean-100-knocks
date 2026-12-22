import Std

namespace Knock056

def rev : List Nat → List Nat
  | [] => []
  | x :: xs => rev xs ++ [x]

theorem rev_length (xs : List Nat) :
    (rev xs).length = xs.length := by
  sorry -- TODO

end Knock056
