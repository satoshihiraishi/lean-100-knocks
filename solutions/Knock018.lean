import Std

namespace Knock018

def myZip {α β : Type} : List α → List β → List (α × β)
  | x :: xs, y :: ys => (x, y) :: myZip xs ys
  | _, _ => []

#eval myZip [1, 2, 3] ["a", "b"]

end Knock018
