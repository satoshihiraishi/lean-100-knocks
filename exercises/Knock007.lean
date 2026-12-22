import Std

namespace Knock007

inductive Weekday where
  | mon | tue | wed | thu | fri | sat | sun

def dayKind (d : Weekday) : String := sorry

-- #eval dayKind .sat

end Knock007
