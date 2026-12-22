import Std

namespace Knock049

def Reflexive {α : Type} (r : α → α → Prop) : Prop := ∀ x, r x x

def Symmetric {α : Type} (r : α → α → Prop) : Prop := ∀ x y, r x y → r y x

def Transitive {α : Type} (r : α → α → Prop) : Prop := ∀ x y z, r x y → r y z → r x z

theorem eqEquivalence {α : Type} : Reflexive (@Eq α) ∧ Symmetric (@Eq α) ∧ Transitive (@Eq α) := by
  constructor
  · intro x
    rfl
  · constructor
    · intro x y h
      exact Eq.symm h
    · intro x y z hxy hyz
      exact Eq.trans hxy hyz

end Knock049
