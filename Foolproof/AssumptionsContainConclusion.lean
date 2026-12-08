/-!
# 1. The Assumptions Contain the Conclusion

The theorem takes the hard part as a hypothesis, and the proof only moves it
around.

The spec for a bank account is that the balance never goes negative. Below is an
implementation with a bug, and a theorem about it that Lean accepts anyway.
-/

namespace Foolproof.AssumptionsContainConclusion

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

/-!
The smallest variant is the plain tautology, where the conclusion repeats a
hypothesis word for word.
-/

structure Feed where
  posts  : List String
  photos : List String

-- Intent: whoever sees a post also sees its photo.
theorem post_implies_photo (f : Feed) (id : String) :
    id ∈ f.posts → id ∈ f.posts :=   -- typo: f.photos
  fun h => h

end Foolproof.AssumptionsContainConclusion
