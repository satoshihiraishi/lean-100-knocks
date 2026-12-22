import Std

namespace Knock011

def sumTo : Nat → Nat
  | 0 => 0
  | n + 1 => sumTo n + (n + 1)

#eval sumTo 5
example : sumTo 5 = 15 := rfl

end Knock011
