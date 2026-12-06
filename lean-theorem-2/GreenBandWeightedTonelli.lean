import PolynomialGreenBandArea
import GreenSheetNormalizedIndex
open scoped ENNReal Polynomial
namespace Lemniscate22
open Set Complex MeasureTheory Real

theorem measurable_ambientGreenSheet {a b : ℝ} (F : C(GreenStrip a b,ℂ)) :
    Measurable (ambientGreenSheet F) := by
  classical
    have hh : Continuous (fun w : ambientGreenStrip a b =>
        F (⟨(w : ℂ).re,w.property⟩,(w : ℂ).im)) := by
      apply F.continuous.comp
      exact ((continuous_re.comp continuous_subtype_val).subtype_mk _).prodMk
        (continuous_im.comp continuous_subtype_val)
    unfold ambientGreenSheet
    exact hh.measurable.dite (g := fun _ => (0:ℂ)) measurable_const
      (measurableSet_Ioo.preimage continuous_re.measurable)

/-- Radial-then-angular disintegration of the checked weighted area formula. -/
theorem green_band_weighted_tonelli {P : ℂ[X]} {n a b : ℝ} (hn : 0<n)
    {ι : Type*} [Fintype ι] (F : ι → C(GreenStrip a b,ℂ))
    (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hr : ∀ i s,P.derivative.eval (F i s) ≠ 0)
    (hi : ∀ s, Function.Injective (fun i => F i s))
    (hf : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z)
    (g : ℂ → ℝ≥0∞) (hg : Measurable g) :
    (∫⁻ z in polynomialGreenBand P n a b, g z) =
      ∑ i : ι, ∫⁻ x in Ioo a b, ∫⁻ θ in Ioc (-π) π,
        ENNReal.ofReal (n * ‖P.eval (ambientGreenSheet (F i) ⟨x,θ⟩) /
          P.derivative.eval (ambientGreenSheet (F i) ⟨x,θ⟩)‖^2) *
          g (ambientGreenSheet (F i) ⟨x,θ⟩) := by
  classical
  rw [green_band_weighted_area_of_sheets hn F he hr hi hf g,tsum_fintype]
  refine Finset.sum_congr rfl fun i _ => ?_
  have hsh := measurable_ambientGreenSheet (F i)
  have H : Measurable (fun w : ℂ =>
      ENNReal.ofReal (n * ‖P.eval (ambientGreenSheet (F i) w) /
        P.derivative.eval (ambientGreenSheet (F i) w)‖^2) * g (ambientGreenSheet (F i) w)) :=
    (ENNReal.measurable_ofReal.comp
      (measurable_const.mul (((P.continuous.measurable.comp hsh).div
        (P.derivative.continuous.measurable.comp hsh)).norm.pow_const 2))).mul (hg.comp hsh)
  exact complex_rectangle_lintegral H
end Lemniscate22
#print axioms Lemniscate22.green_band_weighted_tonelli
