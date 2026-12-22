import Std

namespace Knock025

theorem orIntro (P Q : Prop) (hp : P) : P ∨ Q := by
  left
  exact hp

end Knock025
