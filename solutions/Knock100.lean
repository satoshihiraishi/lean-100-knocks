import Std

namespace Knock100

structure State where
  available : Nat
  reserved : Nat
  paid : Nat
  shipped : Nat

inductive Event where
  | reserve | pay | ship

def Valid (capacity : Nat) (s : State) : Prop :=
  s.available + s.reserved = capacity ∧
  s.paid ≤ s.reserved ∧ s.shipped ≤ s.paid

def init (capacity : Nat) : State := ⟨capacity, 0, 0, 0⟩

def step (s : State) : Event → State
  | .reserve =>
      if 0 < s.available then
        { s with available := s.available - 1, reserved := s.reserved + 1 }
      else s
  | .pay => if s.paid < s.reserved then { s with paid := s.paid + 1 } else s
  | .ship => if s.shipped < s.paid then { s with shipped := s.shipped + 1 } else s

def run (s : State) : List Event → State
  | [] => s
  | e :: es => run (step s e) es

theorem init_valid (c : Nat) : Valid c (init c) := by
  simp [Valid, init]

theorem step_valid (c : Nat) (s : State) (e : Event) (h : Valid c s) :
    Valid c (step s e) := by
  cases s with
  | mk available reserved paid shipped =>
    cases e <;> simp only [step] <;> split <;> simp_all [Valid] <;> omega

theorem run_valid (c : Nat) (s : State) (es : List Event) (h : Valid c s) :
    Valid c (run s es) := by
  induction es generalizing s with
  | nil => exact h
  | cons e es ih => exact ih (step s e) (step_valid c s e h)

theorem system_valid (c : Nat) (es : List Event) :
    Valid c (run (init c) es) :=
  run_valid c (init c) es (init_valid c)

end Knock100
