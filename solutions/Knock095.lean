import Std

namespace Knock095

def admitPod (request limit : Nat) : Bool := decide (request ≤ limit)

theorem admitPod_exact (request limit : Nat) :
    admitPod request limit = true ↔ request ≤ limit := by
  simp [admitPod]

end Knock095
