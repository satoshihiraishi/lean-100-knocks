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
  | .add x y => eval x + eval y
  | .isZero x => decide (eval x = 0)

theorem eval_example :
    eval (.isZero (.add (.nat 2) (.nat 3))) = false := by
  rfl

end Knock070
