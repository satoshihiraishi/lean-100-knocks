import Std

namespace Knock063

def validate (n : Nat) : Except String Nat := by
  exact if n = 0 then .error "Value must be positive" else .ok n

#eval validate 0
#eval validate 3

end Knock063
