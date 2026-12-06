import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic

/-! Local formalization of the mathematical checks used by Proposition 15
of the supplied lemniscate manuscript. No analytic enclosure is assumed
to have been certified by this file. -/
namespace Lemniscate22
noncomputable section

def branchCost (u v x : ℝ) : ℝ := u*x^2 + v*(1-x)^2

def clamp (l r x : ℝ) : ℝ := max l (min r x)

theorem clamp_nearest {l r x z : ℝ} (hl : l ≤ x) (hr : x ≤ r) :
    (clamp l r z - z)^2 ≤ (x-z)^2 := by
  by_cases hzl : z ≤ l
  · have h : min r z = z := min_eq_right (hzl.trans (hl.trans hr))
    rw [clamp,h,max_eq_left hzl]
    have hz : 0 ≤ l-z := sub_nonneg.mpr hzl
    have he : l-z ≤ x-z := sub_le_sub_right hl _
    nlinarith [mul_nonneg (sub_nonneg.mpr he) (show 0 ≤ (x-z)+(l-z) by linarith)]
  · have hzl' : l ≤ z := le_of_lt (lt_of_not_ge hzl)
    by_cases hzr : z ≤ r
    · simpa [clamp,min_eq_right hzr,max_eq_right hzl'] using sq_nonneg (x-z)
    · have hzr' : r ≤ z := le_of_lt (lt_of_not_ge hzr)
      rw [clamp,min_eq_left hzr',max_eq_right (hl.trans hr)]
      have hz : 0 ≤ z-r := sub_nonneg.mpr hzr'
      have he : z-r ≤ z-x := sub_le_sub_left hr _
      nlinarith [mul_nonneg (sub_nonneg.mpr he) (show 0 ≤ (z-x)+(z-r) by linarith)]

/-- The clipped unconstrained minimizer is sound on an interval. -/
theorem branchCost_minimizer {u v l r x : ℝ} (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hl : l ≤ x) (hr : x ≤ r) :
    branchCost u v (clamp l r (v/(u+v))) ≤ branchCost u v x := by
  by_cases hs : u+v=0
  · have eu : u=0 := by linarith
    have ev : v=0 := by linarith
    simp [branchCost,eu,ev]
  · have h : ∀ z : ℝ, branchCost u v z =
        (u+v)*(z-v/(u+v))^2 + u*v/(u+v) := by
      intro z
      unfold branchCost
      field_simp
      ring
    rw [h,h]
    exact add_le_add_left
      (mul_le_mul_of_nonneg_left (clamp_nearest hl hr) (add_nonneg hu hv)) _

/-- Replacing the clock coefficients by certified lower enclosures and
the admissible interval by a superset can only weaken its lower bound. -/
theorem box_cost_lower {u v U V l r x : ℝ} (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hU : u ≤ U) (hV : v ≤ V) (hl : l ≤ x) (hr : x ≤ r) :
    branchCost u v (clamp l r (v/(u+v))) ≤ branchCost U V x := by
  apply (branchCost_minimizer hu hv hl hr).trans
  exact add_le_add (mul_le_mul_of_nonneg_right hU (sq_nonneg _))
    (mul_le_mul_of_nonneg_right hV (sq_nonneg _))

/-- The radius discard is valid with any certified lower area bound,
upper capacity, upper constant and upper square-root enclosure. -/
theorem radius_box_discard {A L c C d b bPlus k kPlus s B : ℝ}
    (hL : 0 ≤ L) (hA : L ≤ A) (hc : 0 < c) (hC : c ≤ C)
    (hd : 0 ≤ d) (hdA : d ≤ 1-A/c^2)
    (hb : b ≤ bPlus) (hk : 0 ≤ k) (hkPlus : k ≤ kPlus)
    (hs : 0 ≤ s) (hD : kPlus*(1-L/C^2) ≤ s^2)
    (hB : C*(bPlus+s) ≤ B) (hn : 0 ≤ bPlus+s) :
    ¬ B < c*(b+Real.sqrt (k*d)) := by
  have hcs : 0 < c^2 := sq_pos_of_pos hc
  have hCs : c^2 ≤ C^2 := (sq_le_sq₀ hc.le (hc.le.trans hC)).2 hC
  have hrat : L/C^2 ≤ A/c^2 :=
    (div_le_div_of_nonneg_left hL hcs hCs).trans (div_le_div_of_nonneg_right hA hcs.le)
  have hd' : d ≤ 1-L/C^2 := by linarith
  have hM : k*d ≤ s^2 :=
    ((mul_le_mul_of_nonneg_right hkPlus hd).trans
      (mul_le_mul_of_nonneg_left hd' (hk.trans hkPlus))).trans hD
  have hr : Real.sqrt (k*d) ≤ s :=
    (Real.sqrt_le_iff).2 ⟨hs,hM⟩
  exact not_lt_of_ge (((mul_le_mul_of_nonneg_left (add_le_add hb hr) hc.le).trans
    (mul_le_mul_of_nonneg_right hC hn)).trans hB)

end
end Lemniscate22
#print axioms Lemniscate22.branchCost_minimizer
#print axioms Lemniscate22.box_cost_lower
#print axioms Lemniscate22.radius_box_discard
