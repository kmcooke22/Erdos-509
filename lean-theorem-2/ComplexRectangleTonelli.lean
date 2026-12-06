import Mathlib.MeasureTheory.Measure.Lebesgue.Complex

namespace Lemniscate22
open Set Complex MeasureTheory
open scoped ENNReal

theorem complex_rectangle_lintegral {s t : Set ℝ} {f : ℂ → ℝ≥0∞}
    (hf : Measurable f) :
    ∫⁻ z in Complex.re ⁻¹' s ∩ Complex.im ⁻¹' t, f z =
      ∫⁻ x in s, ∫⁻ y in t, f ⟨x,y⟩ := by
  let e := Complex.measurableEquivRealProd
  let g : ℝ × ℝ → ℝ≥0∞ := fun p => f (e.symm p)
  have H := Complex.volume_preserving_equiv_real_prod.setLIntegral_comp_preimage_emb
    e.measurableEmbedding g (s ×ˢ t)
  change (∫⁻ z in Complex.re ⁻¹' s ∩ Complex.im ⁻¹' t, g (e z)) =
    ∫⁻ p in s ×ˢ t, g p at H
  have E : (fun z => g (e z)) = f := by funext z; simp [g]
  rw [E] at H
  rw [H]
  change ∫⁻ p, g p ∂((volume : Measure ℝ).prod volume).restrict (s ×ˢ t) = _
  rw [← Measure.prod_restrict, lintegral_prod g (hf.comp e.symm.measurable).aemeasurable]
  rfl

end Lemniscate22
#print axioms Lemniscate22.complex_rectangle_lintegral
