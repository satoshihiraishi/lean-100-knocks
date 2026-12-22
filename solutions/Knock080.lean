import Std

namespace Knock080

structure Queue where
  front : List Nat
  back : List Nat

def contents (q : Queue) : List Nat := q.front ++ q.back.reverse

def enqueue (q : Queue) (x : Nat) : Queue := ⟨q.front, x :: q.back⟩

theorem enqueue_spec (q : Queue) (x : Nat) :
    contents (enqueue q x) = contents q ++ [x] := by
  simp [contents, enqueue, List.append_assoc]

def dequeue (q : Queue) : Option (Nat × Queue) :=
  match q.front with
  | x :: xs => some (x, ⟨xs, q.back⟩)
  | [] => match q.back.reverse with
    | [] => none
    | x :: xs => some (x, ⟨xs, []⟩)

def observe (out : Option (Nat × Queue)) : Option (Nat × List Nat) :=
  out.map (fun (x, q) => (x, contents q))

def popList : List Nat → Option (Nat × List Nat)
  | [] => none
  | x :: xs => some (x, xs)

theorem dequeue_spec (q : Queue) :
    observe (dequeue q) = popList (contents q) := by
  cases q with
  | mk front back =>
    cases front with
    | nil =>
      cases h : back.reverse <;> simp [dequeue, contents, observe, popList, h]
    | cons x xs => simp [dequeue, contents, observe, popList]

end Knock080
