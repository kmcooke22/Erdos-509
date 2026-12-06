import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

namespace Lemniscate22
open Set
open scoped Topology

theorem exterior_sinh_le_mul_cosh {x : ℝ} (hx : 0 ≤ x) :
    Real.sinh x ≤ x * Real.cosh x := by
  let f (y : ℝ) := y * Real.cosh y - Real.sinh y
  have hD (y : ℝ) : HasDerivAt f (y * Real.sinh y) y := by
    convert ((hasDerivAt_id y).mul (Real.hasDerivAt_cosh y)).sub
      (Real.hasDerivAt_sinh y) using 1 <;> (try simp [f]) <;> first | rfl | ring
  have hc : Convex ℝ (Ici (0:ℝ)) := convex_Ici _
  have hM : MonotoneOn f (Ici (0:ℝ)) :=
    monotoneOn_of_deriv_nonneg hc (fun y _ => (hD y).continuousAt.continuousWithinAt)
      (fun y _ => (hD y).differentiableAt.differentiableWithinAt)
      (fun y hy => by
        rw [(hD y).deriv]
        have hy' : 0 ≤ y := mem_Ici.mp (interior_subset hy)
        exact mul_nonneg hy' (Real.sinh_nonneg_iff.mpr hy'))
  have H := hM (show (0:ℝ) ∈ Ici 0 from mem_Ici.mpr le_rfl) hx hx
  simpa [f, sub_nonneg] using H

theorem exterior_log_cosh_sub_le {u v : ℝ} (hu : 0 ≤ u) (huv : u ≤ v) :
    Real.log (Real.cosh v) - Real.log (Real.cosh u) ≤ (v^2-u^2)/2 := by
  let f (y : ℝ) := y^2/2 - Real.log (Real.cosh y)
  have hD (y : ℝ) : HasDerivAt f (y - Real.sinh y / Real.cosh y) y := by
    convert (((hasDerivAt_id y).pow 2).div_const (2:ℝ)).sub
      ((Real.hasDerivAt_cosh y).log (Real.cosh_pos y).ne') using 1 <;> (try simp [f]) <;> first | rfl | ring
  have hM : MonotoneOn f (Ici (0:ℝ)) :=
    monotoneOn_of_deriv_nonneg (convex_Ici _)
      (fun y _ => (hD y).continuousAt.continuousWithinAt)
      (fun y _ => (hD y).differentiableAt.differentiableWithinAt)
      (fun y hy => by
        rw [(hD y).deriv]
        have hy' : 0 ≤ y := mem_Ici.mp (interior_subset hy)
        exact sub_nonneg.mpr ((div_le_iff₀ (Real.cosh_pos y)).mpr
          (exterior_sinh_le_mul_cosh hy')))
  have H := hM hu (hu.trans huv) huv
  dsimp [f] at H
  linarith

theorem exterior_neg_log_cos_ge {v : ℝ} (hv : 0 ≤ v) (hV : v < Real.pi/2) :
    v^2/2 ≤ -Real.log (Real.cos v) := by
  let f (y : ℝ) := -Real.log (Real.cos y) - y^2/2
  have hC {y : ℝ} (hy : y ∈ Ico (0:ℝ) (Real.pi/2)) : 0 < Real.cos y :=
    Real.cos_pos_of_mem_Ioo ⟨(neg_lt_zero.mpr (half_pos Real.pi_pos)).trans_le hy.1,hy.2⟩
  have hD (y : ℝ) (hy : y ∈ Ico (0:ℝ) (Real.pi/2)) :
      HasDerivAt f (Real.tan y-y) y := by
    convert (((Real.hasDerivAt_cos y).log (hC hy).ne').neg).sub
      (((hasDerivAt_id y).pow 2).div_const (2:ℝ)) using 1 <;>
      (try simp [f, Real.tan_eq_sin_div_cos]) <;> first | rfl | ring
  have hM : MonotoneOn f (Ico (0:ℝ) (Real.pi/2)) :=
    monotoneOn_of_deriv_nonneg (convex_Ico _ _)
      (fun y hy => (hD y hy).continuousAt.continuousWithinAt)
      (fun y hy => (hD y (interior_subset hy)).differentiableAt.differentiableWithinAt)
      (fun y hy => by
        rw [(hD y (interior_subset hy)).deriv, sub_nonneg]
        rw [interior_Ico] at hy
        exact (Real.lt_tan hy.1 hy.2).le)
  have H := hM (show (0:ℝ) ∈ Ico 0 (Real.pi/2) from ⟨le_rfl,half_pos Real.pi_pos⟩)
    (show v ∈ Ico 0 (Real.pi/2) from ⟨hv,hV⟩) hv
  simpa [f,sub_nonneg] using H

end Lemniscate22
#print axioms Lemniscate22.exterior_log_cosh_sub_le
#print axioms Lemniscate22.exterior_neg_log_cos_ge
