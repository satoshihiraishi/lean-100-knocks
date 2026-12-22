import Std

namespace Knock077

def ordered : List Nat → Prop
  | [] => True
  | x :: xs => (∀ y ∈ xs, x ≤ y) ∧ ordered xs

def insert (n : Nat) : List Nat → List Nat
  | [] => [n]
  | x :: xs => if n ≤ x then n :: x :: xs else x :: insert n xs

def sort : List Nat → List Nat
  | [] => []
  | x :: xs => insert x (sort xs)

theorem mem_insert (n y : Nat) (xs : List Nat) :
    y ∈ insert n xs ↔ y = n ∨ y ∈ xs := by
  induction xs with
  | nil => simp [insert]
  | cons x xs ih =>
    by_cases h : n ≤ x
    · simp [insert, h]
    · simp [insert, h, ih, or_left_comm]

theorem insert_ordered (n : Nat) (xs : List Nat) (hs : ordered xs) :
    ordered (insert n xs) := by
  induction xs with
  | nil => simp [insert, ordered]
  | cons x xs ih =>
    simp only [ordered] at hs
    by_cases h : n ≤ x
    · rw [insert, if_pos h]
      refine ⟨?_, hs⟩
      intro y hy
      rcases List.mem_cons.mp hy with heq | hy
      · subst y
        exact h
      · exact Nat.le_trans h (hs.1 y hy)
    · rw [insert, if_neg h]
      refine ⟨?_, ih hs.2⟩
      intro y hy
      rcases (mem_insert n y xs).mp hy with heq | hy
      · subst y
        omega
      · exact hs.1 y hy

theorem sort_ordered (xs : List Nat) : ordered (sort xs) := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact insert_ordered x (sort xs) ih

end Knock077
