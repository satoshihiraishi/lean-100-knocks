import Std

namespace Knock020

structure Item where
  qty : Nat
  unitPrice : Nat

def total (items : List Item) : Nat := sorry

-- #eval total [{qty := 2, unitPrice := 100}, {qty := 1, unitPrice := 50}]

end Knock020
