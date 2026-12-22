import Std

namespace Knock067

structure SizedList (α : Type) (n : Nat) where
  items : List α
  length_eq : items.length = n

def cons {α : Type} {n : Nat} (x : α) (xs : SizedList α n) :
    SizedList α (n + 1) := by
  exact ⟨x :: xs.items, by simp [xs.length_eq]⟩

end Knock067
