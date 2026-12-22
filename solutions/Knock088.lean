import Std

namespace Knock088

inductive Event where
  | receive | remove

def step (capacity stock : Nat) : Event → Nat
  | .receive => if stock < capacity then stock + 1 else stock
  | .remove => if 0 < stock then stock - 1 else stock

def run (capacity stock : Nat) : List Event → Nat
  | [] => stock
  | e :: es => run capacity (step capacity stock e) es

theorem single_step (capacity stock : Nat) (e : Event)
    (h : stock ≤ capacity) : step capacity stock e ≤ capacity := by
  cases e <;> simp only [step] <;> split <;> omega

theorem run_valid (capacity stock : Nat) (events : List Event)
    (h : stock ≤ capacity) : run capacity stock events ≤ capacity := by
  induction events generalizing stock with
  | nil => exact h
  | cons e es ih => exact ih (step capacity stock e) (single_step capacity stock e h)

end Knock088
