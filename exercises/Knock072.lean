import Std

namespace Knock072

theorem filter_complete {α : Type} (p : α → Bool) (xs : List α) (x : α)
    (hm : x ∈ xs) (hp : p x = true) : x ∈ xs.filter p := by
  sorry -- TODO

end Knock072
