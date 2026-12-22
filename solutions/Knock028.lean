import Std

namespace Knock028

theorem contradiction (P : Prop) (hp : P) (hnp : ¬P) : False := by
  exact hnp hp

end Knock028
