import Std

namespace Knock066

structure NonemptyList (α : Type) where
  head : α
  tail : List α

def asList {α : Type} (xs : NonemptyList α) : List α :=
  xs.head :: xs.tail

theorem nonempty_length {α : Type} (xs : NonemptyList α) :
    0 < (asList xs).length := by
  simp [asList]

end Knock066
