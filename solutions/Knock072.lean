import Std

namespace Knock072

theorem filter_complete {α : Type} (p : α → Bool) (xs : List α) (x : α)
    (hm : x ∈ xs) (hp : p x = true) : x ∈ xs.filter p := by
  exact List.mem_filter.mpr ⟨hm, hp⟩

end Knock072
