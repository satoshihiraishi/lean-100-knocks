import Std

namespace Knock060

def countDown (n : Nat) : Nat :=
  if n = 0 then 0 else countDown (n - 1) + 1
termination_by n
decreasing_by
  sorry -- TODO

end Knock060
