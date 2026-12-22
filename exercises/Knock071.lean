import Std

namespace Knock071

theorem filter_sound {α : Type} (p : α → Bool) (xs : List α) (x : α)
    (h : x ∈ xs.filter p) : p x = true := by
  sorry -- TODO

end Knock071
