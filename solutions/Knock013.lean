import Std

namespace Knock013

def fib : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => fib (n + 1) + fib n

#eval fib 8
example : fib 8 = 21 := rfl

end Knock013
