import Std

namespace Knock050

def addOne (x : Int) : Int := x + 1

theorem injective_addOne : Function.Injective addOne := by
  intro x y h
  unfold addOne at h
  omega

theorem surjective_addOne : Function.Surjective addOne := by
  intro y
  refine ⟨y - 1, ?_⟩
  unfold addOne
  omega

end Knock050
