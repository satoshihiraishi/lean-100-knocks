import Std

namespace Knock015

def myFilter {α : Type} (p : α → Bool) : List α → List α
  | [] => []
  | x :: xs => if p x then x :: myFilter p xs else myFilter p xs

#eval myFilter (fun n : Nat => n % 2 == 0) [1, 2, 3, 4]

end Knock015
