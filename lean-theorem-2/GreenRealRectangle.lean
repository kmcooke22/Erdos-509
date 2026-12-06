import ComplexRectangleTonelli
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

namespace Lemniscate22
open Set Complex MeasureTheory Filter
open scoped ENNReal

/-- Convert a nonnegative continuous density on a bounded rectangle to
an ordinary iterated real integral. -/
theorem green_real_rectangle_integral {c d u v : ℝ} {h : ℝ × ℝ → ℝ}
    (hc : Continuous h) (hn : ∀ w,0≤h w) :
    (∫⁻ z in Complex.re ⁻¹' Ioo c d ∩ Complex.im ⁻¹' Ioc u v,
      ENNReal.ofReal (h (z.re,z.im))).toReal =
    ∫ t in Ioo c d, ∫ θ in Ioc u v, h (t,θ) := by
  have H₁ : IntegrableOn h (Ioo c d ×ˢ Ioc u v)
      ((volume : Measure ℝ).prod volume) :=
    (hc.continuousOn.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)).mono_set
      (prod_mono Ioo_subset_Icc_self Ioc_subset_Icc_self)
  have H₂ : Integrable h (((volume : Measure ℝ).restrict (Ioo c d)).prod
      ((volume : Measure ℝ).restrict (Ioc u v))) := by
    rw [Measure.prod_restrict]
    exact H₁
  rw [complex_rectangle_lintegral (f := fun z => ENNReal.ofReal (h (z.re,z.im))) (by fun_prop)]
  rw [← lintegral_prod _ ((hc.measurable.ennreal_ofReal).aemeasurable)]
  rw [← integral_eq_lintegral_of_nonneg_ae (Eventually.of_forall hn) H₂.aestronglyMeasurable]
  exact integral_prod h H₂

/-- Convert a nonnegative continuous density on a bounded rectangle to
an ordinary iterated real integral. -/
theorem green_rectangle_lintegral_eq_ofReal_integral {c d u v : ℝ} {h : ℝ × ℝ → ℝ}
    (hc : Continuous h) (hn : ∀ w,0≤h w) :
    (∫⁻ z in Complex.re ⁻¹' Ioo c d ∩ Complex.im ⁻¹' Ioc u v,
      ENNReal.ofReal (h (z.re,z.im))) =
    ENNReal.ofReal (∫ t in Ioo c d, ∫ θ in Ioc u v, h (t,θ)) := by
  have H₁ : IntegrableOn h (Ioo c d ×ˢ Ioc u v)
      ((volume : Measure ℝ).prod volume) :=
    (hc.continuousOn.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)).mono_set
      (prod_mono Ioo_subset_Icc_self Ioc_subset_Icc_self)
  have H₂ : Integrable h (((volume : Measure ℝ).restrict (Ioo c d)).prod
      ((volume : Measure ℝ).restrict (Ioc u v))) := by
    rw [Measure.prod_restrict]
    exact H₁
  rw [complex_rectangle_lintegral (f := fun z => ENNReal.ofReal (h (z.re,z.im))) (by fun_prop)]
  rw [← lintegral_prod _ ((hc.measurable.ennreal_ofReal).aemeasurable)]
  rw [← ofReal_integral_eq_lintegral_ofReal H₂ (Eventually.of_forall hn), integral_prod h H₂]

end Lemniscate22
#print axioms Lemniscate22.green_real_rectangle_integral

#print axioms Lemniscate22.green_rectangle_lintegral_eq_ofReal_integral
