import GreenSheetInsideRootCount
import PolynomialContourTargetIndex
import PolynomialContourExteriorRegion
open scoped Polynomial
namespace Lemniscate22
open Set Complex Real Polynomial Function
noncomputable section

def greenSheetAngleDerivative {P : ℂ[X]} {a b : ℝ} (F : C(GreenStrip a b,ℂ))
    (t : Ioo a b) (θ : ℝ) : ℂ :=
  Complex.I*(P.eval (F (t,θ))/P.derivative.eval (F (t,θ)))

theorem greenSheet_target_circleMap (n t θ : ℝ) :
    greenLevelTarget n t θ = circleMap 0 (Real.exp (n*t)) θ := by
  simp [greenLevelTarget,circleMap,Complex.exp_add,Complex.ofReal_exp]

/-- The actual least-period contour has positive unit index in the
sublevel component it bounds, and zero index in the outside region. -/
theorem green_sheet_normalized_index {P : ℂ[X]} (hd : 0<P.natDegree)
    {a b n : ℝ} (hn : 0<n) {ι : Type*} [Finite ι]
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hi : ∀ s,Injective (fun i => F i s))
    (hf : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z)
    (hr : ∀ i s,P.derivative.eval (F i s) ≠ 0)
    (σ : Equiv.Perm ι)
    (hσ : ∀ i (u : Ioo a b) θ, F i (u,θ+2*Real.pi)=F (σ i) (u,θ))
    (s t : Ioo a b) (hst : s.val<t.val)
    (hs : Real.exp (n*s.val) ∉ criticalNormValues P)
    (ht : Real.exp (n*t.val) ∉ criticalNormValues P)
    {x : ℂ} (hx : ‖P.eval x‖ < Real.exp (n*t.val))
    (i : ι) (hU : frontier (connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} x)
      = range (fun θ => F i (t,θ))) :
    let U := connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} x
    let γ : ℝ → ℂ := fun θ => F i (t,θ)
    let R : ℝ := (minimalPeriod σ i:ℝ)*(2*π)
    letI : DecidablePred (· ∈ U) := Classical.decPred _
    ∀ w ∉ range γ,
      contourKernelIntegral γ (greenSheetAngleDerivative (P := P) (F i) t) 0 R w =
        if w ∈ U then ((2*π : ℝ):ℂ)*Complex.I else 0 := by
  classical
  intro U γ R
  let D := greenSheetAngleDerivative (P := P) (F i) t
  let ρ := Real.exp (n*t.val)
  let C := range γ
  let m := minimalPeriod σ i
  have hρ : 0<ρ := Real.exp_pos _
  have hm : 0 < m := minimalPeriod_pos_of_mem_periodicPts (σ.injective.mem_periodicPts i)
  have hR : 0<R := mul_pos (by exact_mod_cast hm) (by positivity)
  have hc : Continuous γ := (F i).continuous.comp (continuous_const.prodMk continuous_id)
  have hD : Continuous D := by
    unfold D greenSheetAngleDerivative
    exact continuous_const.mul ((P.continuous.comp hc).div
      (P.derivative.continuous.comp hc) (fun θ => hr i (t,θ)))
  have hγ (θ : ℝ) : HasDerivAt γ (D θ) θ := green_sheet_hasDerivAt_angle (F i) (he i) (hr i) t θ
  have hclose : γ 0 = γ R := by
    have base : (σ^m) i=i := by rw [Equiv.Perm.coe_pow]; exact isPeriodicPt_minimalPeriod σ i
    change F i (t,0)=F i (t,(m:ℝ)*(2*π))
    rw [← zero_add ((m:ℝ)*(2*π)),green_sheet_shift_nat F σ hσ,base]
  have hlevel : C ⊆ {z : ℂ | ‖P.eval z‖ = ρ} := by
    rintro _ ⟨θ,rfl⟩
    exact green_sheet_point_norm F he i t θ
  have hJ : MovingSofa.IsJordanCurve (Complex.orthonormalBasisOneI.repr '' C) := by
    letI : Fact (0<R) := ⟨hR⟩
    obtain ⟨δ,hδ,hrange⟩ := green_sheet_closed_boundary_circle F he hi σ hσ i t
    let e := Complex.orthonormalBasisOneI.repr
    let φ := (AddCircle.homeomorphCircle hR.ne').symm
    refine ⟨e ∘ δ ∘ φ,e.continuous.comp (δ.continuous.comp φ.continuous),
      e.injective.comp (hδ.comp φ.injective),?_⟩
    rw [range_comp,range_comp,φ.surjective.range_eq,image_univ,hrange]
    change e '' ((fun θ => F i (t,θ)) '' Ioc 0 R) = e '' range (fun θ => F i (t,θ))
    rw [green_sheet_range_eq_period_image F σ hσ i t]
  have hCc : IsClosed C := by
    letI : Fact (0<R) := ⟨hR⟩
    obtain ⟨δ,hδ,hrange⟩ := green_sheet_closed_boundary_circle F he hi σ hσ i t
    have H : C = range δ := (green_sheet_range_eq_period_image F σ hσ i t).trans hrange.symm
    rw [H]
    exact (isCompact_range δ.continuous).isClosed
  obtain ⟨V,hVC,hVb,hcov⟩ :=
    polynomial_jordan_component_has_exterior P hd ht hx hCc hlevel hJ hU
  change U ∪ V = Cᶜ at hcov
  have hxU : x ∈ U := mem_connectedComponentIn hx
  let c := contourKernelIntegral γ D 0 R x
  have haU : ∀ w ∈ U, ∀ θ ∈ Icc 0 R, γ θ ≠ w := by
    intro w hw θ hθ h
    have H : w ∈ {z : ℂ | ‖P.eval z‖ < ρ} := connectedComponentIn_subset _ _ hw
    change ‖P.eval w‖ < ρ at H
    exact H.ne (hlevel ⟨θ,h⟩)
  have hinside (w : ℂ) (hw : w ∈ U) :
      contourKernelIntegral γ D 0 R w = c :=
    contourKernelIntegral_eq_on_preconnected hR.le hc.continuousOn hD.continuousOn
      (fun θ _ => hγ θ) hclose isPreconnected_connectedComponentIn haU hw hxU
  have houtside (w : ℂ) (hw : w ∈ V) :
      contourKernelIntegral γ D 0 R w = 0 := by
    have haV : ∀ v ∈ V, ∀ θ ∈ Icc 0 R, γ θ ≠ v := by
      intro v hv θ hθ H
      have hh : v ∈ Cᶜ := hcov ▸ mem_union_right _ hv
      exact hh ⟨θ,H⟩
    exact contourKernelIntegral_zero_of_unbounded hR.le hc.continuousOn hD.continuousOn
      (fun θ _ => hγ θ) hclose hVC hVb haV hw
  have h_eval (θ : ℝ) : P.eval (γ θ) = circleMap 0 ρ θ :=
    (he i (t,θ)).trans (greenSheet_target_circleMap n t.val θ)
  have h_mul (θ : ℝ) : D θ * P.derivative.eval (γ θ) = (circleMap 0 ρ θ)*Complex.I := by
    change (Complex.I*(P.eval (γ θ)/P.derivative.eval (γ θ)))*P.derivative.eval (γ θ) = _
    rw [mul_assoc,div_mul_cancel₀ _ (hr i (t,θ)),h_eval,mul_comm]
  let ζ := greenLevelTarget n s.val 0
  have hzNorm : ‖ζ‖ = Real.exp (n*s.val) := by simp [ζ,greenLevelTarget,Complex.norm_exp,Complex.mul_re]
  have hz : ‖ζ‖ < ρ := hzNorm ▸ Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left hst hn)
  have hcVal : c = ((2*π : ℝ):ℂ)*Complex.I := by
    apply polynomial_sheet_inside_index_normalize P ζ (IsAlgClosed.splits _) hρ hz
      m hm U c hc.continuousOn hD.continuousOn
    · rw [← h_eval,← h_eval,hclose]
    · exact fun θ _ => h_eval θ
    · exact fun θ _ => h_mul θ
    · exact hinside
    · intro z hzr hzu
      apply houtside
      have hne : z ∉ C := by
        intro hc
        have zroot : P.eval z = ζ := by
          simpa [IsRoot.def,eval_sub,eval_C,sub_eq_zero] using
            (isRoot_of_mem_roots hzr : (P-Polynomial.C ζ).IsRoot z)
        exact hz.ne ((congrArg norm zroot).symm.trans (hlevel hc))
      have hne' : z ∈ Cᶜ := hne
      rw [← hcov] at hne'
      exact hne'.resolve_left hzu
    · exact green_lower_target_roots_inside_card hd hn F he hi hf σ hσ s t hst hs ht hx i hU
  intro w hw
  by_cases hwu : w ∈ U
  · rw [if_pos hwu,hinside w hwu,hcVal]
  · rw [if_neg hwu]
    have hw' : w ∈ Cᶜ := hw
    rw [← hcov] at hw'
    exact houtside w (hw'.resolve_left hwu)

end
end Lemniscate22
#print axioms Lemniscate22.green_sheet_normalized_index
