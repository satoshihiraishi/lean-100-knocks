import Std

namespace Knock024

theorem andSwap (P Q : Prop) (h : P ∧ Q) : Q ∧ P := by
  exact ⟨h.right, h.left⟩

end Knock024
