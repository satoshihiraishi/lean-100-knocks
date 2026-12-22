import Std

namespace Knock092

inductive Role where
  | viewer | editor | admin
  deriving DecidableEq

def canDelete : Role → Bool
  | .admin => true
  | _ => false

theorem delete_only_admin (r : Role) :
    canDelete r = true ↔ r = .admin := by
  cases r <;> simp [canDelete]

end Knock092
