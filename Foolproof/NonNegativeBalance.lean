/-!
# Spec: a bank balance never goes negative

Failure mode: the assumptions contain the conclusion. The theorem takes the
hard part as a hypothesis, and the proof only moves it around.

Below is an implementation with a bug, and a theorem about it that Lean accepts
anyway.
-/

namespace Foolproof.NonNegativeBalance

def withdraw (balance amount : Int) : Int :=
  balance - amount   -- bug: no overdraft check

/-- Looks like a real induction, but the inductive step is the hypothesis
`step`, which is false: `withdraw 0 1 = -1`. Nobody can ever use this theorem. -/
theorem balance_never_negative
    (step : ∀ balance amount, 0 ≤ balance → 0 ≤ withdraw balance amount)
    (balance : Int) (amounts : List Int) (startsNonnegative : 0 ≤ balance) :
    0 ≤ amounts.foldl withdraw balance := by
  induction amounts generalizing balance with
  | nil => simpa using startsNonnegative
  | cons amount rest inductionHypothesis =>
    exact inductionHypothesis _ (step balance amount startsNonnegative)

#eval [70].foldl withdraw 50   -- -20

-- The balance does go negative.
#guard [70].foldl withdraw 50 = -20

-- The hypothesis `step` is false, so `balance_never_negative` is vacuous.
example : ¬ ∀ balance amount, 0 ≤ balance → 0 ≤ withdraw balance amount := by
  intro step
  have overdrawn := step 0 1 (by decide)
  simp [withdraw] at overdrawn

end Foolproof.NonNegativeBalance
