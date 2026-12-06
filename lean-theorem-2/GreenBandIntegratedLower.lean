import GreenBandWeightedTonelli
import Mathlib.MeasureTheory.Integral.Bochner.Basic
open scoped ENNReal Polynomial BigOperators
namespace Lemniscate22
open Set Complex MeasureTheory Real

/-- A single radial interval with constant angular energy lower bound
contributes its length times that bound to the planar energy. -/
theorem green_integrate_slice_lower {ι : Type*} [Fintype ι]
    (f : ι → ℝ → ℝ → ℝ) {a b L : ℝ} (hL : 0≤L)
    (hm : ∀ i, Measurable (fun p : ℝ×ℝ => f i p.1 p.2))
    (hpos : ∀ i x θ, 0 ≤ f i x θ)
    (hint : ∀ i, ∀ x ∈ Ioo a b, IntegrableOn (f i x) (Ioc (-π) π))
    (hbound : ∀ x ∈ Ioo a b, L ≤ ∑ i, ∫ θ in Ioc (-π) π, f i x θ) :
    ENNReal.ofReal (L * (b-a)) ≤
      ∑ i, ∫⁻ x in Ioo a b, ∫⁻ θ in Ioc (-π) π, ENNReal.ofReal (f i x θ) := by
  have hM (i : ι) : Measurable (fun x => ∫⁻ θ in Ioc (-π) π, ENNReal.ofReal (f i x θ)) := by
    exact Measurable.lintegral_prod_right' (ENNReal.measurable_ofReal.comp (hm i))
  rw [← lintegral_finsetSum _ (fun i _ => hM i)]
  have hl : (∫⁻ x in Ioo a b, ENNReal.ofReal L) = ENNReal.ofReal (L*(b-a)) := by
    rw [lintegral_const,Measure.restrict_apply_univ,Real.volume_Ioo,ENNReal.ofReal_mul hL]
  rw [← hl]
  apply lintegral_mono_ae
  filter_upwards [ae_restrict_mem (μ := volume) measurableSet_Ioo] with x hx
  have h1 (i : ι) : (∫⁻ θ in Ioc (-π) π, ENNReal.ofReal (f i x θ)) =
      ENNReal.ofReal (∫ θ in Ioc (-π) π, f i x θ) :=
    (ofReal_integral_eq_lintegral_ofReal (hint i x hx) (Filter.Eventually.of_forall (hpos i x))).symm
  simp_rw [h1]
  rw [← ENNReal.ofReal_sum_of_nonneg (fun i _ => integral_nonneg (hpos i x))]
  exact ENNReal.ofReal_le_ofReal (hbound x hx)

end Lemniscate22
#print axioms Lemniscate22.green_integrate_slice_lower
