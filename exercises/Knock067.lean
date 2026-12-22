import Std

namespace Knock067

structure SizedList (α : Type) (n : Nat) where
  items : List α
  length_eq : items.length = n

def cons {α : Type} {n : Nat} (x : α) (xs : SizedList α n) :
    SizedList α (n + 1) := by
  sorry -- TODO

end Knock067
