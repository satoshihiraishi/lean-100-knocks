import Std

namespace Knock044

theorem existsLarger (h : ∃ n : Nat, n = 3) : ∃ n : Nat, n > 2 := by
  obtain ⟨n, hn⟩ := h
  refine ⟨n, ?_⟩
  rw [hn]
  decide

end Knock044
