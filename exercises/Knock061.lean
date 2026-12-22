import Std

namespace Knock061

inductive Day where
  | mon | tue | wed | thu | fri | sat | sun
  deriving Repr

def next (d : Day) : Day := by
  sorry -- TODO

-- TODO: Uncomment after implementing: #eval next .sun

end Knock061
