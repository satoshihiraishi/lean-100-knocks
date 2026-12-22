import Std

namespace Knock097

def sell (stock qty : Nat) : Option Nat :=
  if qty ≤ stock then some (stock - qty) else none

theorem sell_conserves (stock qty remaining : Nat)
    (h : sell stock qty = some remaining) :
    stock = qty + remaining := by
  unfold sell at h
  split at h
  · simp at h
    omega
  · simp at h

end Knock097
