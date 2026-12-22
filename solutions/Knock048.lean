import Mathlib.Data.Set.Basic

namespace Knock048

theorem interAssoc {α : Type} (A B C : Set α) : (A ∩ B) ∩ C = A ∩ (B ∩ C) := by
  ext x
  change ((x ∈ A ∧ x ∈ B) ∧ x ∈ C) ↔ (x ∈ A ∧ (x ∈ B ∧ x ∈ C))
  exact and_assoc

end Knock048
