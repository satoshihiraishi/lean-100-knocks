import Std

namespace Knock086

inductive State where
  | pending | paid | shipped | cancelled

inductive Event where
  | pay | ship | cancel

def step : State → Event → State
  | .pending, .pay => .paid
  | .paid, .ship => .shipped
  | .pending, .cancel => .cancelled
  | .paid, .cancel => .cancelled
  | s, _ => s

theorem cancelled_absorbing (e : Event) :
    step .cancelled e = .cancelled := by
  cases e <;> rfl

end Knock086
