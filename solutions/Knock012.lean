import Std

namespace Knock012

def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

#eval factorial 5
example : factorial 5 = 120 := rfl

end Knock012
