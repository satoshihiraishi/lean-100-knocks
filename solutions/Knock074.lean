import Std

namespace Knock074

theorem map_id_induction {α : Type} (xs : List α) :
    xs.map id = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih]

end Knock074
