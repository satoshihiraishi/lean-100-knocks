import Std

namespace Knock085

inductive State where
  | pending | paid | shipped | cancelled
  deriving Repr

inductive Event where
  | pay | ship | cancel

def step : State → Event → State
  | .pending, .pay => .paid
  | .paid, .ship => .shipped
  | .pending, .cancel => .cancelled
  | .paid, .cancel => .cancelled
  | s, _ => s

theorem cannot_ship_pending : step .pending .ship = .pending := by
  sorry -- TODO

end Knock085
