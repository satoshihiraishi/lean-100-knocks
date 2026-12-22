import Std

namespace Knock006

def swap (p : Nat × String) : String × Nat := (p.2, p.1)

#eval swap (42, "Lean")

end Knock006
