import Std

namespace Knock068

structure Meters where
  value : Nat

structure Seconds where
  value : Nat

def addMeters (a b : Meters) : Meters := by
  exact ⟨a.value + b.value⟩

end Knock068
