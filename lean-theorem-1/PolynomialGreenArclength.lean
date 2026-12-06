import MovingSofaArclength
import PolynomialGreenComponentFlux
import PolynomialGreenBoundaryComponents

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory Function
open scoped Polynomial ENNReal
noncomputable section

theorem complex_arc_hausdorff_eq_speed_integral {f v : ℝ→ℂ} {a b : ℝ} (hab : a≤b)
    (hD : ∀ t, HasDerivAt f (v t) t) (hvc : Continuous v)
    (hi : InjOn f (Icc a b)) :
    Measure.hausdorffMeasure 1 (f '' Icc a b) = ENNReal.ofReal (∫ t in a..b,‖v t‖) := by
  let B := Complex.orthonormalBasisOneI.repr
  let g := B ∘ f
  have D (t : ℝ) : HasDerivAt g (B (v t)) t :=
    B.toContinuousLinearEquiv.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt t (hD t)
  obtain ⟨C,hC⟩ := isCompact_Icc.bddAbove_image (hvc.norm.continuousOn (s := Icc a b))
  let M : NNReal := ⟨max C 0,le_max_right _ _⟩
  have K : LipschitzOnWith M g (Icc a b) := by
    apply (convex_Icc a b).lipschitzOnWith_of_nnnorm_deriv_le (fun t _ => (D t).differentiableAt)
    intro t ht
    change ‖deriv g t‖ ≤ max C 0
    rw [(D t).deriv,B.norm_map]
    exact (hC (mem_image_of_mem _ ht)).trans (le_max_left _ _)
  have J : InjOn g (Icc a b) := fun x hx y hy e => hi hx hy (B.injective e)
  have H := hausdorffMeasure_image_Icc_eq_ofReal_integral_norm_deriv (γ := g) hab K J
  rw [show g '' Icc a b=B '' (f '' Icc a b) from (image_image B f _).symm,
      B.isometry.hausdorffMeasure_image (Or.inl zero_le_one)] at H
  simpa only [(D _).deriv,B.norm_map] using H

theorem polynomial_green_arc_hausdorff_eq_speed_integral {P : ℂ[X]} {a b n u v : ℝ}
    (F : C(GreenStrip a b,ℂ)) (he : ∀ s,P.eval (F s)=greenStripTarget n a b s)
    (hr : ∀ s,P.derivative.eval (F s)≠0) (t : Ioo a b)
    (huv : u≤v) (hl : v-u<2*Real.pi) :
    Measure.hausdorffMeasure 1 ((fun θ => F (t,θ)) '' Icc u v) =
      ENNReal.ofReal (∫ θ in u..v,greenSheetAngleSpeed P F (t,θ)) := by
  let f (θ : ℝ) := F (t,θ)
  have C : Continuous (fun θ => I*(P.eval (f θ)/P.derivative.eval (f θ))) := by
    have hf : Continuous f := F.continuous.comp (continuous_const.prodMk continuous_id)
    exact continuous_const.mul ((P.continuous.comp hf).div (P.derivative.continuous.comp hf)
      (fun θ => hr (t,θ)))
  have J : InjOn f (Icc u v) := by
    intro θ hθ φ hφ e
    have E : greenLevelTarget n t.val θ = greenLevelTarget n t.val φ := by
      have V := congrArg P.eval e
      rw [show f θ = F (t,θ) from rfl,show f φ = F (t,φ) from rfl,he,he] at V
      exact V
    obtain ⟨k,hk⟩ := green_target_eq_angle_diff_turn E
    have Tk : k=0 := by
      rcases lt_trichotomy k 0 with h | h | h
      · have hk' : (k:ℝ)≤-1 := by exact_mod_cast (show k≤-1 by omega)
        have A := mul_le_mul_of_nonneg_right hk' (by positivity : (0:ℝ)≤2*Real.pi)
        linarith [hθ.1,hφ.2]
      · exact h
      · have hk' : (1:ℝ)≤(k:ℝ) := by exact_mod_cast (show 1≤k by omega)
        have A := mul_le_mul_of_nonneg_right hk' (by positivity : (0:ℝ)≤2*Real.pi)
        linarith [hθ.2,hφ.1]
    simpa [Tk] using hk
  have H := complex_arc_hausdorff_eq_speed_integral huv
    (fun θ => green_sheet_hasDerivAt_angle F he hr t θ) C J
  simpa only [norm_mul,Complex.norm_I,one_mul,greenSheetAngleSpeed] using H

theorem hausdorff_length_image_Ioc_eq_image_Icc (f : ℝ→ℂ) {a b : ℝ} :
    Measure.hausdorffMeasure 1 (f '' Ioc a b) = Measure.hausdorffMeasure 1 (f '' Icc a b) := by
  let μ : Measure ℂ := Measure.hausdorffMeasure 1
  haveI : NullSingletonClass μ := Measure.nullSingletonClass_hausdorff ℂ (by norm_num : (0 : ℝ)<1)
  have e : (f '' Ioc a b : Set ℂ) =ᵐ[μ] f '' Icc a b := by
    refine ae_eq_set.mpr ⟨?_,?_⟩
    · rw [sdiff_eq_empty.mpr (image_mono Ioc_subset_Icc_self),measure_empty]
    · apply measure_mono_null (t := {f a}) _ (measure_singleton (f a))
      rintro z ⟨⟨y,hy,rfl⟩,hz⟩
      have Q : y=a := le_antisymm (not_lt.mp (fun h => hz ⟨y,⟨h,hy.2⟩,rfl⟩)) hy.1
      simp [Q]
  exact measure_congr e

theorem green_sheet_angle_injOn_full_turn {P : ℂ[X]} {a b n : ℝ}
    (F : C(GreenStrip a b,ℂ)) (he : ∀ s,P.eval (F s)=greenStripTarget n a b s)
    (t : Ioo a b) :
    InjOn (fun θ => F (t,θ)) (Ioc (-Real.pi) Real.pi) := by
  intro θ hθ φ hφ e
  have E : greenLevelTarget n t.val θ = greenLevelTarget n t.val φ := by
    have V := congrArg P.eval e
    change P.eval (F (t,θ)) = P.eval (F (t,φ)) at V
    rw [he,he] at V
    exact V
  obtain ⟨k,hk⟩ := green_target_eq_angle_diff_turn E
  have Tk : k=0 := by
    rcases lt_trichotomy k 0 with h | h | h
    · have hk' : (k:ℝ)≤-1 := by exact_mod_cast (show k≤-1 by omega)
      have A := mul_le_mul_of_nonneg_right hk' (by positivity : (0:ℝ)≤2*Real.pi)
      linarith [hθ.1,hφ.2]
    · exact h
    · have hk' : (1:ℝ)≤(k:ℝ) := by exact_mod_cast (show 1≤k by omega)
      have A := mul_le_mul_of_nonneg_right hk' (by positivity : (0:ℝ)≤2*Real.pi)
      linarith [hθ.2,hφ.1]
  simpa [Tk] using hk

theorem polynomial_green_full_turn_hausdorff_eq_speed_integral {P : ℂ[X]} {a b n : ℝ}
    (F : C(GreenStrip a b,ℂ)) (he : ∀ s,P.eval (F s)=greenStripTarget n a b s)
    (hr : ∀ s,P.derivative.eval (F s)≠0) (t : Ioo a b) :
    Measure.hausdorffMeasure 1 ((fun θ => F (t,θ)) '' Ioc (-Real.pi) Real.pi) =
      ENNReal.ofReal (∫ θ in Ioc (-Real.pi) Real.pi,greenSheetAngleSpeed P F (t,θ)) := by
  let f (θ : ℝ) := F (t,θ)
  let V (θ : ℝ) := greenSheetAngleSpeed P F (t,θ)
  have hc : Continuous f := F.continuous.comp (continuous_const.prodMk continuous_id)
  have hV : Continuous V := (continuous_greenSheetAngleSpeed F hr).comp
    (continuous_const.prodMk continuous_id)
  have a0 : -Real.pi ≤ 0 := by linarith [Real.pi_pos]
  have b0 : (0:ℝ) ≤ Real.pi := Real.pi_pos.le
  have E0 : Ioc (-Real.pi) Real.pi = Ioc (-Real.pi) 0 ∪ Ioc 0 Real.pi := by
    ext x
    simp only [mem_Ioc,mem_union]
    constructor
    · intro h
      rcases le_or_gt x 0 with hp | hp
      · exact Or.inl ⟨h.1,hp⟩
      · exact Or.inr ⟨hp,h.2⟩
    · rintro (h|h)
      · exact ⟨h.1,h.2.trans b0⟩
      · exact ⟨a0.trans_lt h.1,h.2⟩
  have d : Disjoint (f '' Ioc (-Real.pi) 0) (f '' Ioc 0 Real.pi) := by
    apply Set.disjoint_left.mpr
    rintro z ⟨u,hu,rfl⟩ ⟨v,hv,e⟩
    have s₁ : u ∈ Ioc (-Real.pi) Real.pi := ⟨hu.1,hu.2.trans b0⟩
    have s₂ : v ∈ Ioc (-Real.pi) Real.pi := ⟨a0.trans_lt hv.1,hv.2⟩
    have ee := green_sheet_angle_injOn_full_turn F he t s₂ s₁ e
    exact hv.1.not_ge (ee.symm ▸ hu.2)
  have M : MeasurableSet (f '' Ioc 0 Real.pi) := by
    have Ei : f '' Ioc 0 Real.pi = (f '' Icc 0 Real.pi) \ {f 0} := by
      ext z
      constructor
      · rintro ⟨x,hx,rfl⟩
        refine ⟨⟨x,Ioc_subset_Icc_self hx,rfl⟩,?_⟩
        have Q := green_sheet_angle_injOn_full_turn F he t
          (show x ∈ Ioc (-Real.pi) Real.pi from ⟨a0.trans_lt hx.1,hx.2⟩)
          (show 0 ∈ Ioc (-Real.pi) Real.pi from ⟨by linarith [Real.pi_pos],b0⟩)
        exact fun e => hx.1.ne' (Q e)
      · rintro ⟨⟨x,hx,rfl⟩,he⟩
        exact ⟨x,⟨lt_of_le_of_ne hx.1 (by intro e; exact he (by simp [← e])),hx.2⟩,rfl⟩
    rw [Ei]
    exact ((isCompact_Icc.image hc).isClosed.measurableSet).diff (measurableSet_singleton _)
  change Measure.hausdorffMeasure 1 (f '' Ioc (-Real.pi) Real.pi) =
    ENNReal.ofReal (∫ θ in Ioc (-Real.pi) Real.pi,V θ)
  rw [E0, image_union,measure_union d M,hausdorff_length_image_Ioc_eq_image_Icc,
    hausdorff_length_image_Ioc_eq_image_Icc]
  have L := polynomial_green_arc_hausdorff_eq_speed_integral F he hr t a0 (by linarith [Real.pi_pos])
  have R := polynomial_green_arc_hausdorff_eq_speed_integral F he hr t b0 (by linarith [Real.pi_pos])
  change Measure.hausdorffMeasure 1 (f '' Icc (-Real.pi) 0) = _ at L
  change Measure.hausdorffMeasure 1 (f '' Icc 0 Real.pi) = _ at R
  have H₁ : 0≤∫ θ in -Real.pi..0,V θ := intervalIntegral.integral_nonneg a0 (fun _ _ => norm_nonneg _)
  have H₂ : 0≤∫ θ in 0..Real.pi,V θ := intervalIntegral.integral_nonneg b0 (fun _ _ => norm_nonneg _)
  rw [L,R]
  change ENNReal.ofReal (∫ θ in -Real.pi..0,V θ) + ENNReal.ofReal (∫ θ in 0..Real.pi,V θ) = _
  rw [← ENNReal.ofReal_add H₁ H₂,
    intervalIntegral.integral_add_adjacent_intervals (hV.intervalIntegrable _ _) (hV.intervalIntegrable _ _),
    intervalIntegral.integral_of_le (a0.trans b0),← E0]

end
end Lemniscate22
#print axioms Lemniscate22.complex_arc_hausdorff_eq_speed_integral
#print axioms Lemniscate22.polynomial_green_arc_hausdorff_eq_speed_integral

#print axioms Lemniscate22.polynomial_green_full_turn_hausdorff_eq_speed_integral
