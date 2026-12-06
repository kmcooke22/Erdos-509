import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Tactic

namespace Lemniscate22
noncomputable section
open scoped BigOperators

def finiteReciprocal (N : ℕ) (r q : ℝ) : ℝ :=
  (∑ j ∈ Finset.range N, r^j) + q^N/(1-q)

/-- Evaluating the reciprocal at a point costs just a finite geometric
series and a uniform rational upper bound on its tail. -/
theorem reciprocal_majorant {r q : ℝ} (r0 : 0 ≤ r) (rq : r ≤ q) (q1 : q < 1)
    (N : ℕ) : (1-r)⁻¹ ≤ finiteReciprocal N r q := by
  have lt : r < 1 := rq.trans_lt q1
  have exactGeom : (1-r)⁻¹ = (∑ j ∈ Finset.range N, r^j) + r^N/(1-r) := by
    rw [← one_div]
    apply (div_eq_iff (ne_of_gt (sub_pos.mpr lt))).2
    rw [add_mul,div_mul_cancel₀ _ (ne_of_gt (sub_pos.mpr lt))]
    nlinarith only [geom_sum_mul r N]
  rw [exactGeom]
  unfold finiteReciprocal
  exact add_le_add_right ((div_le_div_of_nonneg_left (pow_nonneg r0 _) (sub_pos.mpr q1)
    (sub_le_sub_left rq 1)).trans (div_le_div_of_nonneg_right
      (pow_le_pow_left₀ r0 rq _) (sub_nonneg.mpr q1.le))) _

/-- One pointwise bound for the polynomial replacement of the angular
clock integrand. A lower enclosure on the denominator and an upper
enclosure on the numerator suffice. -/
theorem quotient_majorant {a aLo v vHi q : ℝ} (v0 : 0≤v) (vB : v≤vHi)
    (aB : aLo≤a) (d0 : 0≤1-aLo) (dq : 1-aLo≤q) (q1 : q<1) (N : ℕ) :
    v/a ≤ vHi * finiteReciprocal N (1-aLo) q := by
  have p : 0<aLo := by linarith
  have hrec := reciprocal_majorant d0 dq q1 N
  rw [show 1-(1-aLo)=aLo by ring] at hrec
  calc
    v/a ≤ v/aLo := div_le_div_of_nonneg_left v0 p aB
    _ ≤ vHi/aLo := div_le_div_of_nonneg_right vB p.le
    _ = vHi*aLo⁻¹ := by rw [div_eq_mul_inv]
    _ ≤ _ := mul_le_mul_of_nonneg_left hrec (v0.trans vB)

end
end Lemniscate22
#print axioms Lemniscate22.reciprocal_majorant
#print axioms Lemniscate22.quotient_majorant
