import Std

namespace Knock027

theorem contrapositive (P Q : Prop) (h : P → Q) : ¬Q → ¬P := by
  intro hnq hp
  exact hnq (h hp)

end Knock027
