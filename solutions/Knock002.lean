import Std

namespace Knock002

#check List.map (fun n : Nat => n + 1) [1, 2, 3]

def resultType : Type := List Nat

example : resultType = List Nat := rfl

end Knock002
