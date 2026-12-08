/-!
# Spec: a bank balance never goes negative

Failure mode: the assumptions contain the conclusion. The theorem takes the
hard part as a hypothesis, and the proof only moves it around.

Below is an implementation with a bug, and a theorem about it that Lean accepts
anyway.
-/

namespace Foolproof.NonNegativeBalance

def withdraw (bal amt : Int) : Int :=
  bal - amt   -- bug: no overdraft check

/-- Looks like a real induction, but the inductive step is the hypothesis
`step`, which is false: `withdraw 0 1 = -1`. Nobody can ever use this theorem. -/
theorem balance_never_negative
    (step : ∀ b a, 0 ≤ b → 0 ≤ withdraw b a)
    (b : Int) (amts : List Int) (h : 0 ≤ b) :
    0 ≤ amts.foldl withdraw b := by
  induction amts generalizing b with
  | nil => simpa using h
  | cons a rest ih => exact ih _ (step b a h)

#eval [70].foldl withdraw 50   -- -20

-- The balance does go negative.
#guard [70].foldl withdraw 50 = -20

-- The hypothesis `step` is false, so `balance_never_negative` is vacuous.
example : ¬ ∀ b a, 0 ≤ b → 0 ≤ withdraw b a := by
  intro step
  have := step 0 1 (by decide)
  simp [withdraw] at this

end Foolproof.NonNegativeBalance
