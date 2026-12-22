import Std

namespace Knock065

def rotate (n : Nat) (i : Fin (n + 1)) : Fin (n + 1) := by
  exact ⟨(i.val + 1) % (n + 1), Nat.mod_lt _ (by omega)⟩

end Knock065
