import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Tactic
namespace Lemniscate22
open Complex Set MeasureTheory Metric
noncomputable section

def contourKernelIntegral (γ D : ℝ → ℂ) (L R : ℝ) (w : ℂ) : ℂ :=
  ∫ t in L..R, D t / (γ t-w)

/-- The contour index is unchanged by moving the center less than its distance
to every point of the closed contour. The difference has a single-valued
primitive along the contour, the logarithm of the ratio of the denominators. -/
theorem contourKernelIntegral_eq_of_shift {γ D : ℝ → ℂ}
    {L R : ℝ} (hLR : L ≤ R) (hc : ContinuousOn γ (Icc L R))
    (hD : ContinuousOn D (Icc L R)) (hγ : ∀ t ∈ Icc L R, HasDerivAt γ (D t) t)
    (hclose : γ L = γ R) (w v : ℂ)
    (hnear : ∀ t ∈ Icc L R, ‖v-w‖ < ‖γ t-w‖) :
    contourKernelIntegral γ D L R v = contourKernelIntegral γ D L R w := by
  have hw (t : ℝ) (ht : t ∈ Icc L R) : γ t-w ≠ 0 := norm_pos_iff.mp
    ((norm_nonneg (v-w)).trans_lt (hnear t ht))
  have hv (t : ℝ) (ht : t ∈ Icc L R) : γ t-v ≠ 0 := by
    intro hz
    have H : γ t = v := sub_eq_zero.mp hz
    have hh := hnear t ht
    rw [H] at hh
    exact (lt_irrefl _) hh
  let g : ℝ → ℂ := fun t => (γ t-v)/(γ t-w)
  have hslit (t : ℝ) (ht : t ∈ Icc L R) : g t ∈ slitPlane := by
    have Heq : g t = 1 + (w-v)/(γ t-w) := by
      dsimp [g]
      field_simp [hw t ht]
      ring
    rw [Heq]
    apply mem_slitPlane_of_norm_lt_one
    rw [norm_div, div_lt_one ((norm_nonneg (v-w)).trans_lt (hnear t ht)),norm_sub_rev]
    exact hnear t ht
  have hdg (t : ℝ) (ht : t ∈ Icc L R) :
      HasDerivAt (fun t => Complex.log (g t)) (D t/(γ t-v) - D t/(γ t-w)) t := by
    have d₀ := ((hγ t ht).sub_const v).div ((hγ t ht).sub_const w) (hw t ht)
    have d₁ := (Complex.hasDerivAt_log (hslit t ht)).scomp t d₀
    have E : (g t)⁻¹ * ((D t*(γ t-w) - (γ t-v)*D t)/(γ t-w)^2) =
        D t/(γ t-v) - D t/(γ t-w) := by
      dsimp [g]
      field_simp [hw t ht,hv t ht] <;> ring
    rw [← E]
    rw [smul_eq_mul, mul_comm _ ((g t)⁻¹)] at d₁
    change HasDerivAt (fun t => Complex.log (g t)) _ t at d₁
    exact d₁
  have h1 : IntervalIntegrable (fun t => D t/(γ t-v)) volume L R :=
    (hD.div (hc.sub continuous_const.continuousOn) hv).intervalIntegrable_of_Icc hLR
  have h2 : IntervalIntegrable (fun t => D t/(γ t-w)) volume L R :=
    (hD.div (hc.sub continuous_const.continuousOn) hw).intervalIntegrable_of_Icc hLR
  have H := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (by simpa only [uIcc_of_le hLR] using hdg) (h1.sub h2)
  rw [intervalIntegral.integral_sub h1 h2] at H
  have hend : g R = g L := by dsimp [g]; rw [hclose]
  rw [hend,sub_self] at H
  exact sub_eq_zero.mp H
/-- The contour index is constant on any preconnected set that misses the
contour. The proof only uses smoothness along the contour, not a Jordan theorem. -/
theorem contourKernelIntegral_eq_on_preconnected {γ D : ℝ → ℂ}
    {L R : ℝ} (hLR : L ≤ R) (hc : ContinuousOn γ (Icc L R))
    (hD : ContinuousOn D (Icc L R)) (hγ : ∀ t ∈ Icc L R, HasDerivAt γ (D t) t)
    (hclose : γ L = γ R) {S : Set ℂ} (hS : IsPreconnected S)
    (havoid : ∀ w ∈ S, ∀ t ∈ Icc L R, γ t ≠ w) {v w : ℂ}
    (hv : v ∈ S) (hw : w ∈ S) :
    contourKernelIntegral γ D L R v = contourKernelIntegral γ D L R w := by
  let F : S → ℂ := fun z => contourKernelIntegral γ D L R z
  have hl : IsLocallyConstant F := by
    apply (IsLocallyConstant.iff_exists_open F).mpr
    intro x
    have hc' : ContinuousOn (fun t => ‖γ t-(x : ℂ)‖) (Icc L R) :=
      (hc.sub continuous_const.continuousOn).norm
    obtain ⟨t₀,ht₀,hmin⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.mpr hLR) hc'
    have hpos : 0 < ‖γ t₀-(x : ℂ)‖ :=
      norm_pos_iff.mpr (sub_ne_zero.mpr (havoid x x.property t₀ ht₀))
    refine ⟨Subtype.val ⁻¹' ball (x : ℂ) ‖γ t₀-(x : ℂ)‖,
      isOpen_ball.preimage continuous_subtype_val, mem_ball_self hpos, ?_⟩
    intro y hy
    apply contourKernelIntegral_eq_of_shift hLR hc hD hγ hclose
    intro t ht
    have H : ‖(y : ℂ)-(x : ℂ)‖ < ‖γ t₀-(x : ℂ)‖ := by
      simpa only [mem_preimage,mem_ball,dist_eq_norm] using hy
    exact H.trans_le (hmin ht)
  letI : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
  exact hl.apply_eq_of_preconnectedSpace (⟨v,hv⟩ : S) (⟨w,hw⟩ : S)

end
end Lemniscate22
#print axioms Lemniscate22.contourKernelIntegral_eq_of_shift

#print axioms Lemniscate22.contourKernelIntegral_eq_on_preconnected
