import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic

namespace Lemniscate22
open scoped BigOperators

/-- The closed unit sublevel of a complex polynomial. -/
def unitLemniscate (P : Polynomial ℂ) : Set ℂ := {z | ‖P.eval z‖ ≤ 1}

/-- Actual attainment by a finite closed-disk cover, not merely a
content infimum. -/
def CoveredAtCost (E : Set ℂ) (B : ℝ) : Prop :=
  ∃ (n : ℕ) (c : Fin n → ℂ) (r : Fin n → ℝ),
    (∀ i, 0 ≤ r i) ∧ E ⊆ ⋃ i, Metric.closedBall (c i) (r i) ∧ (∑ i, r i) ≤ B

/-- Exact target for Theorem 2(a). Positive degree is essential, since
the monic constant 1 has the entire plane as its closed unit sublevel. -/
def Theorem2a : Prop :=
  ∀ P : Polynomial ℂ, P.Monic → 0 < P.natDegree → CoveredAtCost (unitLemniscate P) (11/5)

theorem unitLemniscate_one : unitLemniscate (1 : Polynomial ℂ) = Set.univ := by
  ext z
  simp [unitLemniscate]

end Lemniscate22
#print axioms Lemniscate22.unitLemniscate_one
