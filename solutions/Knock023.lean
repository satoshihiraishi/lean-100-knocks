import Std

namespace Knock023

theorem andIntro (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q := by
  constructor
  · exact hp
  · exact hq

end Knock023
