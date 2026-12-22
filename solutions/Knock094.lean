import Std

namespace Knock094

structure Ledger where
  processed : List Nat
  total : Nat

def charge (s : Ledger) (id amount : Nat) : Ledger :=
  if id ∈ s.processed then s else ⟨id :: s.processed, s.total + amount⟩

theorem idempotent (s : Ledger) (id amount : Nat) :
    charge (charge s id amount) id amount = charge s id amount := by
  by_cases h : id ∈ s.processed <;> simp [charge, h]

end Knock094
