import Std

namespace Knock079

inductive Tree where
  | empty
  | node (left : Tree) (key : Nat) (right : Tree)

def contains : Tree → Nat → Prop
  | .empty, _ => False
  | .node l k r, q => q = k ∨ contains l q ∨ contains r q

def ordered : Tree → Prop
  | .empty => True
  | .node l k r =>
      ordered l ∧ ordered r ∧
      (∀ x, contains l x → x < k) ∧
      (∀ x, contains r x → k < x)

def search : Tree → Nat → Bool
  | .empty, _ => false
  | .node l k r, q =>
      if q = k then true else if q < k then search l q else search r q

theorem search_correct (t : Tree) (q : Nat) (h : ordered t) :
    search t q = true ↔ contains t q := by
  induction t with
  | empty => simp [search, contains]
  | node l k r ihL ihR =>
    simp only [ordered] at h
    rcases h with ⟨hl, hr, hlt, hgt⟩
    by_cases e : q = k
    · simp [search, contains, e]
    · by_cases lt : q < k
      · simp only [search, if_neg e, if_pos lt, contains]
        rw [ihL hl]
        constructor
        · intro hc
          exact Or.inr (Or.inl hc)
        · intro hc
          rcases hc with heq | hc | hc
          · contradiction
          · exact hc
          · have := hgt q hc
            omega
      · simp only [search, if_neg e, if_neg lt, contains]
        rw [ihR hr]
        constructor
        · intro hc
          exact Or.inr (Or.inr hc)
        · intro hc
          rcases hc with heq | hc | hc
          · contradiction
          · have := hlt q hc
            omega
          · exact hc

end Knock079
