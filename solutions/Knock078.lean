import Std

namespace Knock078

def insert (n : Nat) : List Nat → List Nat
  | [] => [n]
  | x :: xs => if n ≤ x then n :: x :: xs else x :: insert n xs

def sort : List Nat → List Nat
  | [] => []
  | x :: xs => insert x (sort xs)

def occurs (v : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (if x = v then 1 else 0) + occurs v xs

theorem count_insert (v n : Nat) (xs : List Nat) :
    occurs v (insert n xs) = (if n = v then 1 else 0) + occurs v xs := by
  induction xs with
  | nil => simp [insert, occurs]
  | cons x xs ih =>
    by_cases h : n ≤ x
    · simp [insert, h, occurs]
    · simp [insert, h, occurs, ih] <;> omega

theorem count_sort (v : Nat) (xs : List Nat) :
    occurs v (sort xs) = occurs v xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [sort, count_insert, occurs, ih]

end Knock078
