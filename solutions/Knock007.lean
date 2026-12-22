import Std

namespace Knock007

inductive Weekday where
  | mon | tue | wed | thu | fri | sat | sun

def dayKind (d : Weekday) : String :=
  match d with
  | .sat => "weekend"
  | .sun => "weekend"
  | _ => "weekday"

#eval dayKind .sat
#eval dayKind .mon

end Knock007
