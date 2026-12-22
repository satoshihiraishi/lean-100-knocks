import Std

namespace Knock033

theorem simplifyAppend {α : Type} (xs : List α) : ([] ++ xs) ++ [] = xs := by
  simp

end Knock033
