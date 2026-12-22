import Std

namespace Knock069

structure PortRange where
  start : Nat
  finish : Nat
  ordered : start ≤ finish

def widen (r : PortRange) : PortRange := by
  exact ⟨r.start, r.finish + 1, Nat.le_trans r.ordered (Nat.le_succ r.finish)⟩

end Knock069
