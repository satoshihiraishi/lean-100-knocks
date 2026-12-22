import Std

namespace Knock009

def first (xs : List Nat) : Option Nat :=
  match xs with
  | [] => none
  | x :: _ => some x

#eval first []
#eval first [9, 2]

end Knock009
