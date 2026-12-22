import Std

namespace Knock061

inductive Day where
  | mon | tue | wed | thu | fri | sat | sun
  deriving Repr

def next (d : Day) : Day := by
  exact match d with
    | .mon => .tue
    | .tue => .wed
    | .wed => .thu
    | .thu => .fri
    | .fri => .sat
    | .sat => .sun
    | .sun => .mon

#eval next .sun

end Knock061
