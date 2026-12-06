import LensDerivatives
import LensTwoPhaseClock
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc
import Mathlib.MeasureTheory.Integral.DominatedConvergence

namespace Lemniscate22
open Set MeasureTheory
open scoped Topology
noncomputable section

def extendedLensArea (θ : ℝ) : ℝ :=
  4*θ*(∫ t in (0:ℝ)..1,(t * Real.sinc (θ*t))^2)/(Real.sinc θ)^2

def extendedLensPerimeter (θ : ℝ) : ℝ := 4 / Real.sinc θ

theorem sinc_pos_lens_angle {θ : ℝ} (hθ : θ ∈ Icc 0 (Real.pi/2)) : 0<Real.sinc θ := by
  rcases hθ.1.eq_or_lt with h|h
  · subst θ; simp
  · rw [Real.sinc_of_ne_zero h.ne']
    exact div_pos (Real.sin_pos_of_pos_of_lt_pi h (by linarith [hθ.2,Real.pi_pos])) h

theorem extendedLensArea_eq (θ : ℝ) (hθ : 0<θ) (hs : Real.sin θ≠0) :
    extendedLensArea θ = lensArea θ := by
  have E (t : ℝ) : (t * Real.sinc (θ*t))^2 = θ⁻¹^2 * (Real.sin (θ*t))^2 := by
    by_cases ht : t=0
    · simp [ht]
    · rw [Real.sinc_of_ne_zero (mul_ne_zero hθ.ne' ht)]
      field_simp
  unfold extendedLensArea lensArea
  simp_rw [E,intervalIntegral.integral_const_mul,Real.sinc_of_ne_zero hθ.ne']
  rw [intervalIntegral.integral_comp_mul_left (fun x => Real.sin x ^ 2) hθ.ne',
    smul_eq_mul,mul_zero,mul_one,integral_sin_sq,Real.sin_zero,zero_mul,zero_sub,sub_zero]
  field_simp
  <;> ring

theorem extendedLensArea_continuousOn :
    ContinuousOn extendedLensArea (Icc 0 (Real.pi/2)) := by
  have H : Continuous (fun θ : ℝ => ∫ t in (0:ℝ)..1,(t * Real.sinc (θ*t))^2) := by
    apply intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
    unfold Function.uncurry
    fun_prop
  unfold extendedLensArea
  exact ((continuous_const.mul continuous_id).mul H).continuousOn.div
    ((Real.continuous_sinc.pow 2).continuousOn) (fun θ h => pow_ne_zero _ (sinc_pos_lens_angle h).ne')

theorem extendedLensArea_zero : extendedLensArea 0 = 0 := by simp [extendedLensArea]

theorem extendedLensArea_top : extendedLensArea (Real.pi/2) = Real.pi := by
  rw [extendedLensArea_eq _ (by positivity) (by simp),lensArea,Real.sin_pi_div_two,Real.cos_pi_div_two]
  ring

theorem extendedLensArea_strictMonoOn : StrictMonoOn extendedLensArea (Icc 0 (Real.pi/2)) := by
  have Hp : StrictMonoOn (fun θ : ℝ => Real.sin θ-θ*Real.cos θ) (Icc 0 (Real.pi/2)) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc _ _) (by fun_prop)
    rw [interior_Icc]
    intro x hx
    have D := (Real.hasDerivAt_sin x).sub ((hasDerivAt_id x).mul (Real.hasDerivAt_cos x))
    change 0 < deriv (Real.sin - id * Real.cos) x
    rw [D.deriv]
    have hs := Real.sin_pos_of_pos_of_lt_pi hx.1 (by linarith [hx.2,Real.pi_pos])
    simp only [id_eq,one_mul]
    nlinarith [mul_pos hx.1 hs]
  apply strictMonoOn_of_deriv_pos (convex_Icc _ _) extendedLensArea_continuousOn
  rw [interior_Icc]
  intro θ hθ
  have hs := Real.sin_pos_of_pos_of_lt_pi hθ.1 (by linarith [hθ.2,Real.pi_pos])
  have E : extendedLensArea =ᶠ[𝓝 θ] lensArea := by
    filter_upwards [lt_mem_nhds hθ.1,gt_mem_nhds (show θ<Real.pi by linarith [hθ.2,Real.pi_pos])]
      with x h0 hπ
    exact extendedLensArea_eq x h0 (Real.sin_pos_of_pos_of_lt_pi h0 hπ).ne'
  rw [((lensArea_hasDerivAt hs.ne').congr_of_eventuallyEq E).deriv]
  have H := Hp (left_mem_Icc.mpr (by positivity : (0:ℝ)≤Real.pi/2)) ⟨hθ.1.le,hθ.2.le⟩ hθ.1
  have hn : 0<Real.sin θ-θ*Real.cos θ := by simpa using H
  positivity

theorem extendedLensArea_range :
    extendedLensArea '' Icc 0 (Real.pi/2) = Icc 0 Real.pi := by
  rw [extendedLensArea_continuousOn.image_Icc_of_monotoneOn (by positivity) extendedLensArea_strictMonoOn.monotoneOn,
    extendedLensArea_zero,extendedLensArea_top]

def areaToLensAngleHomeo : Icc (0:ℝ) Real.pi ≃ₜ Icc (0:ℝ) (Real.pi/2) := by
  classical
  let f : Icc (0:ℝ) (Real.pi/2) → Icc (0:ℝ) Real.pi :=
    fun x => ⟨extendedLensArea x,extendedLensArea_range ▸ mem_image_of_mem _ x.2⟩
  have hi : Function.Injective f := by
    intro x y e
    exact Subtype.ext (extendedLensArea_strictMonoOn.injOn x.2 y.2 (congrArg Subtype.val e))
  have hs : Function.Surjective f := by
    intro y
    obtain ⟨x,hx,hy⟩ := show y.val ∈ extendedLensArea '' Icc 0 (Real.pi/2) from extendedLensArea_range.symm ▸ y.2
    exact ⟨⟨x,hx⟩,Subtype.ext hy⟩
  let e := Equiv.ofBijective f ⟨hi,hs⟩
  have C : Continuous e :=
    (continuousOn_iff_continuous_restrict.mp extendedLensArea_continuousOn).subtype_mk _
  letI : CompactSpace (Icc (0:ℝ) (Real.pi/2)) := isCompact_iff_compactSpace.mp isCompact_Icc
  exact (C.homeoOfEquivCompactToT2).symm

def clippedLensArea (y : ℝ) : Icc (0:ℝ) Real.pi :=
  ⟨max 0 (min Real.pi y),le_max_left _ _,max_le Real.pi_pos.le (min_le_left _ _)⟩

def actualLensPerimeterProfile (y : ℝ) : ℝ :=
  extendedLensPerimeter (areaToLensAngleHomeo (clippedLensArea y))

theorem actualLensPerimeterProfile_continuous : Continuous actualLensPerimeterProfile := by
  have H : Continuous (fun y : Icc (0:ℝ) Real.pi => Real.sinc ((areaToLensAngleHomeo y).val)) :=
    Real.continuous_sinc.comp (continuous_subtype_val.comp areaToLensAngleHomeo.continuous)
  have M : Continuous clippedLensArea :=
    (continuous_const.max (continuous_const.min continuous_id)).subtype_mk _
  exact continuous_const.div (H.comp M) (fun y => (sinc_pos_lens_angle
    (areaToLensAngleHomeo (clippedLensArea y)).2).ne')

theorem actualLensPerimeterProfile_pos (y : ℝ) : 0<actualLensPerimeterProfile y :=
  div_pos (by norm_num) (sinc_pos_lens_angle (areaToLensAngleHomeo (clippedLensArea y)).2)

theorem actualLensProfile_at_angle {θ : ℝ} (hθ : θ∈Icc 0 (Real.pi/2)) :
    actualLensPerimeterProfile (extendedLensArea θ) = extendedLensPerimeter θ := by
  have hy : extendedLensArea θ ∈ Icc 0 Real.pi :=
    extendedLensArea_range ▸ mem_image_of_mem _ hθ
  have E : clippedLensArea (extendedLensArea θ) = ⟨extendedLensArea θ,hy⟩ :=
    Subtype.ext (by simp [clippedLensArea,min_eq_right hy.2,max_eq_right hy.1])
  rw [actualLensPerimeterProfile,E]
  congr 1
  change (areaToLensAngleHomeo.symm.symm ⟨extendedLensArea θ,hy⟩).val = θ
  have F : areaToLensAngleHomeo.symm (⟨θ,hθ⟩ : Icc 0 (Real.pi/2)) = ⟨extendedLensArea θ,hy⟩ := rfl
  rw [← F,Homeomorph.symm_symm,Homeomorph.apply_symm_apply]

theorem actualLensPerimeterProfile_saturation :
    actualLensPerimeterProfile Real.pi = 2*Real.pi := by
  rw [← extendedLensArea_top]
  have H := actualLensProfile_at_angle (θ := Real.pi/2) ⟨by positivity,le_rfl⟩
  rw [H,extendedLensArea_top]
  unfold extendedLensPerimeter
  rw [Real.sinc_of_ne_zero (by positivity : (0:ℝ)<Real.pi/2).ne',Real.sin_pi_div_two]
  field_simp [Real.pi_pos.ne']
  <;> ring

end
end Lemniscate22
#print axioms Lemniscate22.extendedLensArea_range
#print axioms Lemniscate22.extendedLensArea_strictMonoOn

#print axioms Lemniscate22.actualLensPerimeterProfile_continuous
#print axioms Lemniscate22.actualLensPerimeterProfile_saturation
