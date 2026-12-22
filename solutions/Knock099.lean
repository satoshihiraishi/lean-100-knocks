import Std

namespace Knock099

inductive Event where
  | put (n : Nat)
  | increment

def applyEvent (state : Nat) : Event → Nat
  | .put n => n
  | .increment => state + 1

def recover (state : Nat) : List Event → Nat
  | [] => state
  | e :: es => recover (applyEvent state e) es

theorem recover_append (s : Nat) (events : List Event) (e : Event) :
    recover s (events ++ [e]) = applyEvent (recover s events) e := by
  induction events generalizing s with
  | nil => rfl
  | cons x xs ih => simp [recover, ih]

end Knock099
