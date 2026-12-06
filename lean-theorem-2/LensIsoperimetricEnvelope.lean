import LensProfileAnalytic
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.Calculus.Deriv.Inverse

namespace Lemniscate22
open Set Filter
open scoped Topology
noncomputable section

theorem lens_sin_sub_angle_cos_pos {θ : ℝ} (h0 : 0<θ) (hπ : θ≤Real.pi/2) :
    0<Real.sin θ-θ*Real.cos θ := by
  have Hp : StrictMonoOn (fun q : ℝ => Real.sin q-q*Real.cos q) (Icc 0 (Real.pi/2)) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc _ _) (by fun_prop)
    rw [interior_Icc]
    intro x hx
    have D := (Real.hasDerivAt_sin x).sub ((hasDerivAt_id x).mul (Real.hasDerivAt_cos x))
    change 0 < deriv (Real.sin - id * Real.cos) x
    rw [D.deriv]
    have hs := Real.sin_pos_of_pos_of_lt_pi hx.1 (by linarith [hx.2,Real.pi_pos])
    simp only [id_eq,one_mul]
    nlinarith [mul_pos hx.1 hs]
  simpa using Hp (left_mem_Icc.mpr (by positivity : (0:ℝ)≤Real.pi/2)) ⟨h0.le,hπ⟩ h0

theorem extendedLensPerimeter_eq_of_interior {θ : ℝ} (h0 : 0<θ) (hπ : θ<Real.pi) :
    extendedLensPerimeter θ = lensPerimeter θ := by
  unfold extendedLensPerimeter lensPerimeter
  rw [Real.sinc_of_ne_zero h0.ne']
  have hs := (Real.sin_pos_of_pos_of_lt_pi h0 hπ).ne'
  field_simp

theorem extendedLensPerimeter_hasDerivAt {θ : ℝ} (h0 : 0<θ) (hπ : θ<Real.pi) :
    HasDerivAt extendedLensPerimeter (4*(Real.sin θ-θ*Real.cos θ)/(Real.sin θ)^2) θ := by
  have E : extendedLensPerimeter =ᶠ[𝓝 θ] lensPerimeter := by
    filter_upwards [lt_mem_nhds h0,gt_mem_nhds hπ] with x hx hx'
    exact extendedLensPerimeter_eq_of_interior hx hx'
  exact (lensPerimeter_hasDerivAt (Real.sin_pos_of_pos_of_lt_pi h0 hπ).ne').congr_of_eventuallyEq E

theorem extendedLensPerimeter_continuousOn :
    ContinuousOn extendedLensPerimeter (Icc 0 (Real.pi/2)) :=
  continuousOn_const.div Real.continuous_sinc.continuousOn (fun _ h => (sinc_pos_lens_angle h).ne')

theorem extendedLensPerimeter_strictMonoOn : StrictMonoOn extendedLensPerimeter (Icc 0 (Real.pi/2)) := by
  apply strictMonoOn_of_deriv_pos (convex_Icc _ _) extendedLensPerimeter_continuousOn
  rw [interior_Icc]
  intro θ hθ
  have hπ : θ<Real.pi := by linarith [hθ.2,Real.pi_pos]
  rw [(extendedLensPerimeter_hasDerivAt hθ.1 hπ).deriv]
  have H := lens_sin_sub_angle_cos_pos hθ.1 hθ.2.le
  have hs := Real.sin_pos_of_pos_of_lt_pi hθ.1 hπ
  positivity

theorem extendedLensPerimeter_zero : extendedLensPerimeter 0=4 := by simp [extendedLensPerimeter]
theorem extendedLensPerimeter_top : extendedLensPerimeter (Real.pi/2)=2*Real.pi := by
  have H := actualLensProfile_at_angle (right_mem_Icc.mpr (by positivity : (0:ℝ)≤Real.pi/2))
  rw [extendedLensArea_top,actualLensPerimeterProfile_saturation] at H
  exact H.symm

theorem extendedLensPerimeter_range :
    extendedLensPerimeter '' Icc 0 (Real.pi/2) = Icc 4 (2*Real.pi) := by
  rw [extendedLensPerimeter_continuousOn.image_Icc_of_monotoneOn (by positivity)
    extendedLensPerimeter_strictMonoOn.monotoneOn,extendedLensPerimeter_zero,extendedLensPerimeter_top]

def perimeterToLensAngleHomeo : Icc (4:ℝ) (2*Real.pi) ≃ₜ Icc (0:ℝ) (Real.pi/2) := by
  classical
  let f : Icc (0:ℝ) (Real.pi/2) → Icc (4:ℝ) (2*Real.pi) :=
    fun x => ⟨extendedLensPerimeter x,extendedLensPerimeter_range ▸ mem_image_of_mem _ x.2⟩
  have hi : Function.Injective f := by
    intro x y e
    exact Subtype.ext (extendedLensPerimeter_strictMonoOn.injOn x.2 y.2 (congrArg Subtype.val e))
  have hs : Function.Surjective f := by
    intro y
    obtain ⟨x,hx,hy⟩ := show y.val ∈ extendedLensPerimeter '' Icc 0 (Real.pi/2) from extendedLensPerimeter_range.symm ▸ y.2
    exact ⟨⟨x,hx⟩,Subtype.ext hy⟩
  let e := Equiv.ofBijective f ⟨hi,hs⟩
  have C : Continuous e :=
    (continuousOn_iff_continuous_domRestrict.mp extendedLensPerimeter_continuousOn).subtype_mk _
  letI : CompactSpace (Icc (0:ℝ) (Real.pi/2)) := isCompact_iff_compactSpace.mp isCompact_Icc
  exact (C.homeoOfEquivCompactToT2).symm

theorem lower_le_lensPerimeter_top : (4:ℝ)≤2*Real.pi := by
  rw [← extendedLensPerimeter_zero,← extendedLensPerimeter_top]
  have H : (0:ℝ)≤Real.pi/2 := by positivity
  exact extendedLensPerimeter_strictMonoOn.monotoneOn (left_mem_Icc.mpr H) (right_mem_Icc.mpr H) H

def clippedLensPerimeter (x : ℝ) : Icc (4:ℝ) (2*Real.pi) :=
  ⟨max 4 (min (2*Real.pi) x),le_max_left _ _,max_le lower_le_lensPerimeter_top (min_le_left _ _)⟩

def lensAngleOfPerimeter (x : ℝ) : ℝ := (perimeterToLensAngleHomeo (clippedLensPerimeter x)).val

def lensAreaEnvelope (x : ℝ) : ℝ := extendedLensArea (lensAngleOfPerimeter x)

theorem lensAngleOfPerimeter_continuous : Continuous lensAngleOfPerimeter :=
  continuous_subtype_val.comp (perimeterToLensAngleHomeo.continuous.comp
    ((continuous_const.max (continuous_const.min continuous_id)).subtype_mk _))

theorem lensAreaEnvelope_continuous : Continuous lensAreaEnvelope :=
  extendedLensArea_continuousOn.comp_continuous lensAngleOfPerimeter_continuous
    (fun x => (perimeterToLensAngleHomeo (clippedLensPerimeter x)).2)

theorem extendedLensPerimeter_lensAngleOfPerimeter {x : ℝ} (hx : x ∈ Icc 4 (2*Real.pi)) :
    extendedLensPerimeter (lensAngleOfPerimeter x) = x := by
  have E : clippedLensPerimeter x = ⟨x,hx⟩ :=
    Subtype.ext (by simp [clippedLensPerimeter,min_eq_right hx.2,max_eq_right hx.1])
  change (perimeterToLensAngleHomeo.symm (perimeterToLensAngleHomeo (clippedLensPerimeter x))).val=x
  rw [Homeomorph.symm_apply_apply,E]

theorem lensAngleOfPerimeter_strictMonoOn : StrictMonoOn lensAngleOfPerimeter (Icc 4 (2*Real.pi)) := by
  intro x hx y hy hxy
  have h₁ := (perimeterToLensAngleHomeo (clippedLensPerimeter x)).2
  have h₂ := (perimeterToLensAngleHomeo (clippedLensPerimeter y)).2
  by_contra! H
  have F := extendedLensPerimeter_strictMonoOn.monotoneOn h₂ h₁ H
  change extendedLensPerimeter (lensAngleOfPerimeter y) ≤ extendedLensPerimeter (lensAngleOfPerimeter x) at F
  rw [extendedLensPerimeter_lensAngleOfPerimeter hy,extendedLensPerimeter_lensAngleOfPerimeter hx] at F
  exact hxy.not_ge F

theorem lensAreaEnvelope_hasDerivAt {x : ℝ} (hx : x ∈ Ioo 4 (2*Real.pi)) :
    HasDerivAt lensAreaEnvelope (Real.sin (lensAngleOfPerimeter x))⁻¹ x := by
  let θ := lensAngleOfPerimeter x
  have hθ : θ ∈ Icc 0 (Real.pi/2) := (perimeterToLensAngleHomeo (clippedLensPerimeter x)).2
  have h0 : 0<θ := by
    rcases hθ.1.eq_or_lt with h|h
    · have E := extendedLensPerimeter_lensAngleOfPerimeter (Ioo_subset_Icc_self hx)
      change extendedLensPerimeter θ=x at E
      rw [← h,extendedLensPerimeter_zero] at E
      exact (hx.1.ne E).elim
    · exact h
  have hπ : θ<Real.pi := by linarith [hθ.2,Real.pi_pos]
  have hs := Real.sin_pos_of_pos_of_lt_pi h0 hπ
  have hN := lens_sin_sub_angle_cos_pos h0 hθ.2
  have V := extendedLensPerimeter_hasDerivAt h0 hπ
  have Vp : 0<4*(Real.sin θ-θ*Real.cos θ)/(Real.sin θ)^2 := by positivity
  have E : ∀ᶠ y in 𝓝 x, extendedLensPerimeter (lensAngleOfPerimeter y)=y := by
    filter_upwards [isOpen_Ioo.mem_nhds hx] with y hy
    exact extendedLensPerimeter_lensAngleOfPerimeter (Ioo_subset_Icc_self hy)
  have iD := HasDerivAt.of_local_left_inverse lensAngleOfPerimeter_continuous.continuousAt
    V Vp.ne' E
  have A : extendedLensArea =ᶠ[𝓝 θ] lensArea := by
    filter_upwards [lt_mem_nhds h0,gt_mem_nhds hπ] with y h h'
    exact extendedLensArea_eq y h (Real.sin_pos_of_pos_of_lt_pi h h').ne'
  have D := ((lensArea_hasDerivAt hs.ne').congr_of_eventuallyEq A).comp x iD
  have K : 4*(Real.sin θ-θ*Real.cos θ)/(Real.sin θ)^3 *
      (4*(Real.sin θ-θ*Real.cos θ)/(Real.sin θ)^2)⁻¹ = (Real.sin θ)⁻¹ := by
    field_simp [hs.ne',hN.ne']
  rw [K] at D
  exact D

theorem lensAreaEnvelope_concave : ConcaveOn ℝ (Icc 4 (2*Real.pi)) lensAreaEnvelope := by
  apply AntitoneOn.concaveOn_of_deriv (convex_Icc _ _) lensAreaEnvelope_continuous.continuousOn
  · rw [interior_Icc]
    exact fun x hx => (lensAreaEnvelope_hasDerivAt hx).differentiableAt.differentiableWithinAt
  · rw [interior_Icc]
    intro x hx y hy hxy
    rw [(lensAreaEnvelope_hasDerivAt hx).deriv,(lensAreaEnvelope_hasDerivAt hy).deriv]
    have h₁ : lensAngleOfPerimeter x ∈ Icc 0 (Real.pi/2) := (perimeterToLensAngleHomeo (clippedLensPerimeter x)).2
    have h₂ : lensAngleOfPerimeter y ∈ Icc 0 (Real.pi/2) := (perimeterToLensAngleHomeo (clippedLensPerimeter y)).2
    have hxy' := lensAngleOfPerimeter_strictMonoOn.monotoneOn (Ioo_subset_Icc_self hx) (Ioo_subset_Icc_self hy) hxy
    rcases h₁.1.eq_or_lt with h0|h0
    · have E := extendedLensPerimeter_lensAngleOfPerimeter (Ioo_subset_Icc_self hx)
      rw [← h0,extendedLensPerimeter_zero] at E
      exact (hx.1.ne E).elim
    · have hpos := Real.sin_pos_of_pos_of_lt_pi h0 (by linarith [h₁.2,Real.pi_pos])
      have hsin := Real.strictMonoOn_sin.monotoneOn
        ⟨by linarith [h₁.1,Real.pi_pos],h₁.2⟩ ⟨by linarith [h₂.1,Real.pi_pos],h₂.2⟩ hxy'
      exact inv_anti₀ hpos hsin

theorem lensAreaEnvelope_nonneg (x : ℝ) : 0≤lensAreaEnvelope x :=
  (show extendedLensArea (lensAngleOfPerimeter x) ∈ Icc 0 Real.pi from
    extendedLensArea_range ▸ mem_image_of_mem _ (perimeterToLensAngleHomeo (clippedLensPerimeter x)).2).1

theorem lensAreaEnvelope_monoOn : MonotoneOn lensAreaEnvelope (Icc 4 (2*Real.pi)) := by
  intro x hx y hy e
  apply extendedLensArea_strictMonoOn.monotoneOn
    (perimeterToLensAngleHomeo (clippedLensPerimeter x)).2
    (perimeterToLensAngleHomeo (clippedLensPerimeter y)).2
  exact lensAngleOfPerimeter_strictMonoOn.monotoneOn hx hy e

theorem actualLensPerimeterProfile_le_saturation (y : ℝ) :
    actualLensPerimeterProfile y ≤ 2*Real.pi :=
  (show extendedLensPerimeter (areaToLensAngleHomeo (clippedLensArea y)) ∈ Icc 4 (2*Real.pi)
    from extendedLensPerimeter_range ▸ mem_image_of_mem _ (areaToLensAngleHomeo (clippedLensArea y)).2).2

theorem areaToLensAngleHomeo_mono :
    Monotone (fun y : Icc (0:ℝ) Real.pi => (areaToLensAngleHomeo y).val) := by
  intro x y e
  apply le_of_not_gt
  intro h
  have V := extendedLensArea_strictMonoOn (areaToLensAngleHomeo y).2 (areaToLensAngleHomeo x).2 h
  change (areaToLensAngleHomeo.symm (areaToLensAngleHomeo y)).val <
    (areaToLensAngleHomeo.symm (areaToLensAngleHomeo x)).val at V
  rw [Homeomorph.symm_apply_apply,Homeomorph.symm_apply_apply] at V
  exact V.not_ge e

theorem actualLensPerimeterProfile_monoOn :
    MonotoneOn actualLensPerimeterProfile (Icc 0 Real.pi) := by
  intro x hx y hy e
  apply extendedLensPerimeter_strictMonoOn.monotoneOn
    (areaToLensAngleHomeo (clippedLensArea x)).2 (areaToLensAngleHomeo (clippedLensArea y)).2
  apply areaToLensAngleHomeo_mono
  change max 0 (min Real.pi x) ≤ max 0 (min Real.pi y)
  exact max_le_max le_rfl (min_le_min le_rfl e)

theorem actualLensProfile_envelope_inverse {x : ℝ} (hx : x ∈ Icc 4 (2*Real.pi)) :
    actualLensPerimeterProfile (lensAreaEnvelope x) = x := by
  have E := actualLensProfile_at_angle (perimeterToLensAngleHomeo (clippedLensPerimeter x)).2
  change actualLensPerimeterProfile (lensAreaEnvelope x) =
    extendedLensPerimeter (lensAngleOfPerimeter x) at E
  rw [E,extendedLensPerimeter_lensAngleOfPerimeter hx]

theorem lensAreaEnvelope_scale_sign {x : ℝ} (hx : x ∈ Ioo 4 (2*Real.pi)) :
    2*lensAreaEnvelope x-x*deriv lensAreaEnvelope x ≤ 0 := by
  let θ := lensAngleOfPerimeter x
  have hθ : θ ∈ Icc 0 (Real.pi/2) := (perimeterToLensAngleHomeo (clippedLensPerimeter x)).2
  have h0 : 0<θ := by
    rcases hθ.1.eq_or_lt with h|h
    · have E := extendedLensPerimeter_lensAngleOfPerimeter (Ioo_subset_Icc_self hx)
      change extendedLensPerimeter θ=x at E
      rw [← h,extendedLensPerimeter_zero] at E
      exact (hx.1.ne E).elim
    · exact h
  have hπ : θ<Real.pi := by linarith [hθ.2,Real.pi_pos]
  have hs := Real.sin_pos_of_pos_of_lt_pi h0 hπ
  have E := extendedLensPerimeter_lensAngleOfPerimeter (Ioo_subset_Icc_self hx)
  change extendedLensPerimeter θ=x at E
  rw [(lensAreaEnvelope_hasDerivAt hx).deriv]
  change 2 * extendedLensArea θ - x * (Real.sin θ)⁻¹ ≤ 0
  rw [extendedLensArea_eq θ h0 hs.ne',← E,extendedLensPerimeter_eq_of_interior h0 hπ,
    ← div_eq_mul_inv,lens_envelope_expression hs.ne']
  exact div_nonpos_of_nonpos_of_nonneg
    (mul_nonpos_of_nonpos_of_nonneg (by norm_num) (Real.cos_nonneg_of_mem_Icc
      ⟨by linarith [hθ.1,Real.pi_pos],hθ.2⟩)) hs.le

theorem lensAreaEnvelope_scaled_le {L S : ℝ} (hS : 1≤S) (hL : 4*S≤L)
    (hU : L<2*Real.pi) : S^2 * lensAreaEnvelope (L/S) ≤ lensAreaEnvelope L := by
  let g (s : ℝ) := s^2 * lensAreaEnvelope (L/s)
  have A : AntitoneOn g (Icc 1 S) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _)
    · unfold g
      exact ((continuous_id.pow 2).continuousOn.mul
        (lensAreaEnvelope_continuous.comp_continuousOn
          (continuousOn_const.div continuousOn_id (fun s h => by linarith [h.1]))))
    · rw [interior_Icc]
      intro s hs
      have sp : 0<s := (by norm_num : (0:ℝ)<1).trans hs.1
      have hp : L/s ∈ Ioo 4 (2*Real.pi) := by
        constructor
        · rw [lt_div_iff₀ sp]
          linarith [hs.2]
        · rw [div_lt_iff₀ sp]
          nlinarith [mul_nonneg Real.pi_pos.le (sub_nonneg.mpr hs.1.le)]
      exact ((hasDerivAt_id s).pow 2 |>.mul
        ((lensAreaEnvelope_hasDerivAt hp).comp s ((hasDerivAt_const (x := s) L).div
          (hasDerivAt_id s) sp.ne'))).differentiableAt.differentiableWithinAt
    · rw [interior_Icc]
      intro s hs
      have sp : 0<s := (by norm_num : (0:ℝ)<1).trans hs.1
      have hp : L/s ∈ Ioo 4 (2*Real.pi) := by
        constructor
        · rw [lt_div_iff₀ sp]
          linarith [hs.2]
        · rw [div_lt_iff₀ sp]
          nlinarith [mul_nonneg Real.pi_pos.le (sub_nonneg.mpr hs.1.le)]
      have D := ((hasDerivAt_id s).pow 2 |>.mul
        ((lensAreaEnvelope_hasDerivAt hp).comp s ((hasDerivAt_const (x := s) L).div
          (hasDerivAt_id s) sp.ne')))
      have K : HasDerivAt g
          (s*(2*lensAreaEnvelope (L/s)-(L/s)*deriv lensAreaEnvelope (L/s))) s := by
        rw [(lensAreaEnvelope_hasDerivAt hp).deriv]
        convert D using 1
        all_goals first | rfl | (simp only [Nat.cast_ofNat,Pi.pow_apply,pow_one,id_eq,zero_mul,one_mul,zero_sub,Function.comp_apply] <;> field_simp <;> ring)
      rw [K.deriv]
      exact mul_nonpos_of_nonneg_of_nonpos sp.le (lensAreaEnvelope_scale_sign hp)
  simpa [g] using A (left_mem_Icc.mpr hS) (right_mem_Icc.mpr hS) hS

end
end Lemniscate22
#print axioms Lemniscate22.lensAreaEnvelope_hasDerivAt
#print axioms Lemniscate22.lensAreaEnvelope_concave

#print axioms Lemniscate22.lensAreaEnvelope_scaled_le
