import Mathlib.Analysis.Complex.Exponential
import Mathlib.Tactic

namespace Lemniscate22
noncomputable section

def expPoly (n : ℕ) (x : ℝ) : ℝ := ∑ k ∈ Finset.range n, x^k/k.factorial

/-- Rigorous Taylor enclosures at the reduced nonnegative argument. -/
theorem exp_taylor_enclosure {x : ℝ} (hx : 0 ≤ x) (h1 : x ≤ 1)
    {n : ℕ} (hn : 0 < n) :
    expPoly n x ≤ Real.exp x ∧
    Real.exp x ≤ expPoly n x + x^n*(n+1)/(n.factorial*n) := by
  exact ⟨Real.sum_le_exp_of_nonneg hx n, Real.exp_bound' hx h1 hn⟩

theorem exp_rescale_enclosure {x lo hi : ℝ} (m : ℕ)
    (l0 : 0 ≤ lo) (hl : lo ≤ Real.exp x) (hh : Real.exp x ≤ hi) :
    lo^m ≤ Real.exp (m*x) ∧ Real.exp (m*x) ≤ hi^m := by
  rw [Real.exp_nat_mul]
  exact ⟨pow_le_pow_left₀ l0 hl m,pow_le_pow_left₀ (Real.exp_pos x).le hh m⟩

theorem exp_reciprocal_enclosure {x lo hi : ℝ}
    (l0 : 0 < lo) (hl : lo ≤ Real.exp x) (hh : Real.exp x ≤ hi) :
    hi⁻¹ ≤ Real.exp (-x) ∧ Real.exp (-x) ≤ lo⁻¹ := by
  rw [Real.exp_neg]
  exact ⟨inv_anti₀ (Real.exp_pos x) hh,inv_anti₀ l0 hl⟩

/-- Positivity of the lower bound used in the reciprocal step. -/
theorem expPoly_one_le {x : ℝ} (hx : 0 ≤ x) {n : ℕ} (hn : 0 < n) :
    1 ≤ expPoly n x := by
  unfold expPoly
  have h := Finset.single_le_sum (s:=Finset.range n)
    (f:=fun k => x^k / (k.factorial:ℝ))
    (fun i _ => by positivity)
    (show 0∈Finset.range n from Finset.mem_range.mpr hn)
  simpa using h

end
end Lemniscate22
#print axioms Lemniscate22.exp_taylor_enclosure
#print axioms Lemniscate22.exp_rescale_enclosure
#print axioms Lemniscate22.exp_reciprocal_enclosure
