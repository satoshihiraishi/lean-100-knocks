import Std

namespace Knock037

theorem doubleNot (b : Bool) : Bool.not (Bool.not b) = b := by
  cases b <;> rfl

end Knock037
