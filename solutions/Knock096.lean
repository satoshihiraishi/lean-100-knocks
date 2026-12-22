import Std

namespace Knock096

def rolloutStep (ready minimum : Nat) : Nat :=
  if minimum < ready then ready - 1 else ready

theorem preserve_minimum (ready minimum : Nat) (h : minimum ≤ ready) :
    minimum ≤ rolloutStep ready minimum := by
  unfold rolloutStep
  split <;> omega

end Knock096
