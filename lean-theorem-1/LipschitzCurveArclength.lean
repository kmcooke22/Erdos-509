import ClosedCurveWidthHausdorff
import Mathlib.Analysis.Calculus.FDeriv.Measurable

namespace Lemniscate22
open Set MeasureTheory Complex Polynomial Function Filter
open scoped ENNReal NNReal Polynomial

noncomputable section

theorem lipschitz_speed_intervalIntegrable {f : ℝ→ℂ} {L : ℝ≥0}
    (hL : LipschitzWith L f) {a b : ℝ} (hab : a≤b) :
    IntervalIntegrable (fun t => ‖deriv f t‖) volume a b := by
  apply (intervalIntegrable_iff_integrableOn_Icc_of_le hab).2
  letI : IsFiniteMeasure (volume.restrict (Icc a b)) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact isCompact_Icc.measure_lt_top⟩
  apply (integrable_const (L:ℝ)).mono'
    (measurable_deriv f).norm.aestronglyMeasurable
  exact Eventually.of_forall (fun t => by
    simpa [Real.norm_eq_abs,abs_of_nonneg (norm_nonneg (deriv f t))] using
      (norm_deriv_le_of_lipschitz (x₀ := t) hL))

theorem complex_arc_hausdorff_eq_lipschitz_speed {f : ℝ→ℂ} {L : ℝ≥0}
    {a b : ℝ} (hab : a≤b) (hL : LipschitzWith L f) (hi : InjOn f (Icc a b)) :
    Measure.hausdorffMeasure 1 (f '' Icc a b) =
      ENNReal.ofReal (∫ t in a..b, ‖deriv f t‖) := by
  let B := Complex.orthonormalBasisOneI.repr
  let g := B ∘ f
  have K : LipschitzOnWith L g (Icc a b) := by
    simpa only [one_mul] using (B.isometry.lipschitz.comp hL).lipschitzOnWith (s := Icc a b)
  have J : InjOn g (Icc a b) := fun x hx y hy e => hi hx hy (B.injective e)
  have H := hausdorffMeasure_image_Icc_eq_ofReal_integral_norm_deriv (γ := g) hab K J
  rw [show g '' Icc a b=B '' (f '' Icc a b) from (image_image B f _).symm,
      B.isometry.hausdorffMeasure_image (Or.inl zero_le_one)] at H
  have heq : (fun t => ‖deriv g t‖) =ᵐ[volume] fun t => ‖deriv f t‖ := by
    filter_upwards [hL.ae_differentiableAt (μ := volume)] with t ht
    have D : HasDerivAt g (B (deriv f t)) t :=
      B.toContinuousLinearEquiv.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt t ht.hasDerivAt
    rw [D.deriv,B.norm_map]
  have hEq := intervalIntegral.integral_congr_ae (a := a) (b := b)
    (heq.mono (fun x h _ => h))
  rw [hEq] at H
  exact H

theorem complex_closed_curve_hausdorff_eq_lipschitz_speed {f : ℝ → ℂ} {L : ℝ≥0} {a b : ℝ}
    (hab : a < b) (hL : LipschitzWith L f)
    (hcl : f a = f b) (hI : InjOn f (Ioc a b)) :
    Measure.hausdorffMeasure 1 (f '' Ioc a b) =
      ENNReal.ofReal (∫ t in a..b, ‖deriv f t‖) := by
  let c := (a+b)/2
  have hac : a < c := by dsimp [c]; linarith
  have hcb : c < b := by dsimp [c]; linarith
  have hLa : InjOn f (Icc a c) := by
    suffices H : ∀ x ∈ Icc a c, ∀ y ∈ Icc a c, x ≤ y → f x = f y → x = y by
      intro x hx y hy e
      rcases le_total x y with h|h
      · exact H x hx y hy h e
      · exact (H y hy x hx h e.symm).symm
    intro x hx y hy hxy h
    rcases eq_or_lt_of_le hx.1 with hx'|hx'
    · subst x
      rcases eq_or_lt_of_le hy.1 with hy'|hy'
      · exact hy'
      · have E := hI (show b ∈ Ioc a b from ⟨hab,le_rfl⟩)
          (show y ∈ Ioc a b from ⟨hy',hy.2.trans hcb.le⟩) (hcl.symm.trans h)
        exact (hcb.not_ge (E ▸ hy.2)).elim
    · exact hI (show x ∈ Ioc a b from ⟨hx',hx.2.trans hcb.le⟩)
        (show y ∈ Ioc a b from ⟨hx'.trans_le hxy,hy.2.trans hcb.le⟩) h
  have hRa : InjOn f (Icc c b) := hI.mono (fun x (hx : x ∈ Icc c b) => (show x ∈ Ioc a b from ⟨hac.trans_le hx.1,hx.2⟩))
  have E : Ioc a b = Ioc a c ∪ Ioc c b := by
    ext x
    simp only [mem_Ioc,mem_union]
    constructor
    · intro h
      rcases le_or_gt x c with q|q
      · exact Or.inl ⟨h.1,q⟩
      · exact Or.inr ⟨q,h.2⟩
    · rintro (h|h)
      · exact ⟨h.1,h.2.trans hcb.le⟩
      · exact ⟨hac.trans h.1,h.2⟩
  have disj : Disjoint (f '' Ioc a c) (f '' Ioc c b) := by
    apply Set.disjoint_left.mpr
    rintro z ⟨x,hx,rfl⟩ ⟨y,hy,he⟩
    have E := hI (show y ∈ Ioc a b from ⟨hac.trans hy.1,hy.2⟩)
      (show x ∈ Ioc a b from ⟨hx.1,hx.2.trans hcb.le⟩) he
    exact hy.1.not_ge (E.symm ▸ hx.2)
  have hc : Continuous f := hL.continuous
  have hM : MeasurableSet (f '' Ioc c b) :=
    measurableSet_Ioc.image_of_continuousOn_injOn hc.continuousOn
      (hRa.mono Ioc_subset_Icc_self)
  rw [E,image_union,measure_union disj hM,hausdorff_length_image_Ioc_eq_image_Icc,
    hausdorff_length_image_Ioc_eq_image_Icc,
    complex_arc_hausdorff_eq_lipschitz_speed hac.le hL hLa,
    complex_arc_hausdorff_eq_lipschitz_speed hcb.le hL hRa,
    ← ENNReal.ofReal_add (intervalIntegral.integral_nonneg hac.le (fun _ _ => norm_nonneg _))
      (intervalIntegral.integral_nonneg hcb.le (fun _ _ => norm_nonneg _)),
    intervalIntegral.integral_add_adjacent_intervals (lipschitz_speed_intervalIntegrable hL hac.le) (lipschitz_speed_intervalIntegrable hL hcb.le)]

end
end Lemniscate22
#print axioms Lemniscate22.complex_closed_curve_hausdorff_eq_lipschitz_speed
