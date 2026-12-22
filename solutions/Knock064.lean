import Std

namespace Knock064

abbrev Positive := { n : Nat // 0 < n }

def toPositive (n : Nat) : Positive := by
  exact ⟨n + 1, by omega⟩

end Knock064
