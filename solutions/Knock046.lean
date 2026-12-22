import Mathlib.Data.Set.Basic

namespace Knock046

theorem subsetInter {α : Type} (A B C : Set α) (h : A ⊆ B) : A ∩ C ⊆ B ∩ C := by
  intro x hx
  exact ⟨h hx.1, hx.2⟩

end Knock046
