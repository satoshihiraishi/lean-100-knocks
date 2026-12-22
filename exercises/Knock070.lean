import Std

namespace Knock070

inductive Expr : Type → Type where
  | nat : Nat → Expr Nat
  | bool : Bool → Expr Bool
  | add : Expr Nat → Expr Nat → Expr Nat
  | isZero : Expr Nat → Expr Bool

def eval : Expr α → α
  | .nat n => n
  | .bool b => b
  | .add x y => sorry -- TODO: evaluate two natural expressions
  | .isZero x => sorry -- TODO: check if a natural expression evaluates to zero

theorem eval_example :
    eval (.isZero (.add (.nat 2) (.nat 3))) = false := by
  sorry -- TODO

end Knock070
