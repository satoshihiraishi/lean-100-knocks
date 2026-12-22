import Std

namespace Knock003

def add (a b : Int) : Int := a + b

#eval add (-2) 5
example : add (-2) 5 = 3 := rfl

end Knock003
