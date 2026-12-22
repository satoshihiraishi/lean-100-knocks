import Std

namespace Knock005

def parity (n : Nat) : String :=
  if n % 2 = 0 then "even" else "odd"

#eval parity 7
#eval parity 8

end Knock005
