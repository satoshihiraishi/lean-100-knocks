import Std

namespace Knock098

structure Order where
  paid : Bool
  shipped : Bool

def Valid (o : Order) : Prop := o.shipped = true → o.paid = true

def ship (o : Order) : Order :=
  if o.paid then { o with shipped := true } else o

theorem ship_valid (o : Order) (h : Valid o) : Valid (ship o) := by
  unfold ship
  split
  · simp_all [Valid]
  · exact h

end Knock098
