import Std

namespace Knock020

structure Item where
  qty : Nat
  unitPrice : Nat

def total (items : List Item) : Nat :=
  items.foldl (fun acc item => acc + item.qty * item.unitPrice) 0

#eval total [{qty := 2, unitPrice := 100}, {qty := 1, unitPrice := 50}]
example : total [{qty := 2, unitPrice := 100}, {qty := 1, unitPrice := 50}] = 250 := rfl

end Knock020
