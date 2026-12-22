import Std

namespace Knock087

structure Warehouse where
  stock : Nat
  capacity : Nat

def Valid (s : Warehouse) : Prop := s.stock ≤ s.capacity

def init (capacity : Nat) : Warehouse := ⟨0, capacity⟩

theorem init_valid (capacity : Nat) : Valid (init capacity) := by
  simp [Valid, init]

end Knock087
