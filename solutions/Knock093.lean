import Std

namespace Knock093

inductive Service where
  | frontend | api | db
  deriving DecidableEq

def Policy (src dst : Service) : Prop :=
  (src = .frontend ∧ dst = .api) ∨ (src = .api ∧ dst = .db)

def canConnect : Service → Service → Bool
  | .frontend, .api => true
  | .api, .db => true
  | _, _ => false

theorem policy_exact (src dst : Service) :
    canConnect src dst = true ↔ Policy src dst := by
  cases src <;> cases dst <;> simp [canConnect, Policy]

end Knock093
