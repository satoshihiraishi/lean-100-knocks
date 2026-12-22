import Std

namespace Knock019

def compose {α β γ : Type} (f : β → γ) (g : α → β) : α → γ := sorry

-- #eval compose (fun n : Nat => n * 2) (fun n : Nat => n + 1) 3

end Knock019
