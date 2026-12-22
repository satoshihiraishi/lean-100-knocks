import Std

namespace Knock081

inductive Light where
  | red | green | yellow
  deriving DecidableEq

def next : Light → Light
  | .red => .green
  | .green => .yellow
  | .yellow => .red

theorem cycle3 (s : Light) : next (next (next s)) = s := by
  cases s <;> rfl

end Knock081
