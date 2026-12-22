import Std

namespace Knock069

structure PortRange where
  start : Nat
  finish : Nat
  ordered : start ≤ finish

def widen (r : PortRange) : PortRange := by
  sorry -- TODO

end Knock069
