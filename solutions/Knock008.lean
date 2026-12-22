import Std

namespace Knock008

def count (xs : List Nat) : Nat := xs.length

#eval count [1, 2, 3]
example : count ([] : List Nat) = 0 := rfl

end Knock008
