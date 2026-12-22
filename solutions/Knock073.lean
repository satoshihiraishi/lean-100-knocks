import Std

namespace Knock073

theorem reverse_twice {α : Type} (xs : List α) :
    xs.reverse.reverse = xs := by
  exact List.reverse_reverse xs

end Knock073
