import Std

namespace Knock016

def myFoldl {α β : Type} (f : β → α → β) (acc : β) : List α → β
  | [] => acc
  | x :: xs => myFoldl f (f acc x) xs

#eval myFoldl (fun a x : Nat => a + x) 0 [1, 2, 3]

end Knock016
