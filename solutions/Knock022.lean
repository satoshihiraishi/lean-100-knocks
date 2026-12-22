import Std

namespace Knock022

theorem implicationTrans (P Q R : Prop) (hpq : P → Q) (hqr : Q → R) : P → R := by
  intro hp
  exact hqr (hpq hp)

end Knock022
