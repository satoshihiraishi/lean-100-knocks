import Std

namespace Knock097

def sell (stock qty : Nat) : Option Nat :=
  if qty ≤ stock then some (stock - qty) else none

theorem sell_conserves (stock qty remaining : Nat)
    (h : sell stock qty = some remaining) :
    stock = qty + remaining := by
  sorry -- TODO

end Knock097
