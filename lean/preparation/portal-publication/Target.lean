import Mathlib

open Filter Asymptotics

/-- Every sufficiently large natural number is a prime plus a member of the set. -/
def erdos32IsPrimeComplement (A : Set ℕ) : Prop :=
  ∀ᶠ n in atTop, ∃ p : ℕ, p.Prime ∧ ∃ a ∈ A, n = p + a

/-- The number of positive members up to and including the cutoff. -/
noncomputable def erdos32Count (A : Set ℕ) (N : ℕ) : ℝ := by
  classical
  exact ((Finset.Icc 1 N).filter (fun a => a ∈ A)).card

def wishpool_target_prop : Prop :=
  ∀ A : Set ℕ, erdos32IsPrimeComplement A →
    (1 : EReal) < Filter.liminf
      (fun N : ℕ => ((erdos32Count A N / Real.log (N : ℝ) : ℝ) : EReal)) atTop
