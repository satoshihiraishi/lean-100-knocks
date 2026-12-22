import Std

namespace Knock030

theorem deMorgan (P Q : Prop) : ¬(P ∨ Q) ↔ (¬P ∧ ¬Q) := by
  constructor
  · intro h
    constructor
    · intro hp
      exact h (Or.inl hp)
    · intro hq
      exact h (Or.inr hq)
  · intro h hor
    cases hor with
    | inl hp => exact h.1 hp
    | inr hq => exact h.2 hq

end Knock030
