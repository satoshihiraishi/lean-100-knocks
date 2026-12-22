import Std

namespace Knock082

inductive Light where
  | red | green | yellow

def next : Light → Light
  | .red => .green
  | .green => .yellow
  | .yellow => .red

inductive Allowed : Light → Light → Prop where
  | rg : Allowed .red .green
  | gy : Allowed .green .yellow
  | yr : Allowed .yellow .red

theorem next_allowed (s : Light) : Allowed s (next s) := by
  cases s <;> constructor

end Knock082
