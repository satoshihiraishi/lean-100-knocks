import Std

namespace Knock091

def canAccess (hasRole resourceAllowed : Bool) : Bool :=
  hasRole && resourceAllowed

theorem defaultDeny (hasRole : Bool) :
    canAccess hasRole false = false := by
  cases hasRole <;> rfl

end Knock091
