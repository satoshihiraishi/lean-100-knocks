import Std

namespace Knock014

def myMap {α β : Type} (f : α → β) : List α → List β
  | [] => []
  | x :: xs => f x :: myMap f xs

#eval myMap (fun n : Nat => n * 2) [1, 2, 3]

end Knock014
