import Mathlib.Data.Set.Basic

namespace Knock047

theorem unionSwap {α : Type} (A B : Set α) : A ∪ B = B ∪ A := by
  ext x
  change (x ∈ A ∨ x ∈ B) ↔ (x ∈ B ∨ x ∈ A)
  exact or_comm

end Knock047
