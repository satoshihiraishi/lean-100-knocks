import Std

namespace Knock062

structure User where
  name : String
  active : Bool
  deriving Repr

def deactivate (u : User) : User := by
  sorry -- TODO

-- TODO: Uncomment after implementing: #eval deactivate ⟨"Alice", true⟩

end Knock062
