import Std

namespace Knock059

inductive Tree where
  | leaf
  | branch (left right : Tree)

def leaves : Tree → Nat
  | .leaf => 1
  | .branch l r => leaves l + leaves r

def branches : Tree → Nat
  | .leaf => 0
  | .branch l r => branches l + branches r + 1

theorem leaf_count (t : Tree) : leaves t = branches t + 1 := by
  induction t with
  | leaf => rfl
  | branch l r ihL ihR => simp [leaves, branches, ihL, ihR] <;> omega

end Knock059
