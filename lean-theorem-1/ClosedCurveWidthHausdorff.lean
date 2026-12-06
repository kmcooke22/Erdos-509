import ClosedCurveWidth
import PolynomialGreenArclength
import PolynomialGreenBoundaryCircle

namespace Lemniscate22
open Set MeasureTheory Complex Polynomial Function
open scoped ENNReal Polynomial
noncomputable section

theorem complex_closed_curve_hausdorff_eq_speed_integral {f v : ℝ → ℂ} {a b : ℝ}
    (hab : a < b) (hD : ∀ t, HasDerivAt f (v t) t) (hv : Continuous v)
    (hcl : f a = f b) (hI : InjOn f (Ioc a b)) :
    Measure.hausdorffMeasure 1 (f '' Ioc a b) =
      ENNReal.ofReal (∫ t in a..b, ‖v t‖) := by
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
  have hc : Continuous f := continuous_iff_continuousAt.mpr
    (fun t => (hD t).continuousAt)
  have hM : MeasurableSet (f '' Ioc c b) :=
    measurableSet_Ioc.image_of_continuousOn_injOn hc.continuousOn
      (hRa.mono Ioc_subset_Icc_self)
  rw [E,image_union,measure_union disj hM,hausdorff_length_image_Ioc_eq_image_Icc,
    hausdorff_length_image_Ioc_eq_image_Icc,
    complex_arc_hausdorff_eq_speed_integral hac.le hD hv hLa,
    complex_arc_hausdorff_eq_speed_integral hcb.le hD hv hRa,
    ← ENNReal.ofReal_add (intervalIntegral.integral_nonneg hac.le (fun _ _ => norm_nonneg _))
      (intervalIntegral.integral_nonneg hcb.le (fun _ _ => norm_nonneg _)),
    intervalIntegral.integral_add_adjacent_intervals (hv.norm.intervalIntegrable _ _) (hv.norm.intervalIntegrable _ _)]

theorem closed_curve_width_le_hausdorff {γ v : ℝ → ℂ} {a b : ℝ}
    (hab : a < b) (hD : ∀ t, HasDerivAt γ (v t) t) (hv : Continuous v)
    (hcl : γ a = γ b) (hI : InjOn γ (Ioc a b))
    {W : ℝ → ℝ} (hW : Continuous W)
    (hsupport : ∀ θ ∈ Icc (0:ℝ) Real.pi, ∃ s ∈ Icc a b, ∃ t ∈ Icc a b,
      W θ ≤ |(γ t * Complex.exp ((θ:ℂ)*I)).re -
        (γ s * Complex.exp ((θ:ℂ)*I)).re|) :
    (∫ θ in (0:ℝ)..Real.pi, W θ) ≤
      (Measure.hausdorffMeasure 1 (γ '' Ioc a b)).toReal := by
  rw [complex_closed_curve_hausdorff_eq_speed_integral hab hD hv hcl hI,
    ENNReal.toReal_ofReal (intervalIntegral.integral_nonneg hab.le (fun _ _ => norm_nonneg _))]
  exact closed_curve_width_integral_le_length hab.le hD hv hcl hW hsupport

end
end Lemniscate22
#print axioms Lemniscate22.complex_closed_curve_hausdorff_eq_speed_integral
#print axioms Lemniscate22.closed_curve_width_le_hausdorff
