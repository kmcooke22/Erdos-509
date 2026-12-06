import GreenBandIntegratedLower
open scoped ENNReal Polynomial BigOperators
namespace Lemniscate22
open Set Complex MeasureTheory Real

/-- Integrate any angular energy bound across a regular strip, using
the same actual planar integrand as the global energy identity. -/
theorem green_band_energy_bridge {P : ℂ[X]} {n a b L : ℝ}
    (hn : 0<n) (hL : 0≤L) {ι : Type*} [Fintype ι]
    (F : ι → C(GreenStrip a b,ℂ))
    (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hr : ∀ i s,P.derivative.eval (F i s) ≠ 0)
    (hi : ∀ s, Function.Injective (fun i => F i s))
    (hf : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z)
    (G : ℂ → ℂ) (hG : Measurable G)
    (hcont : ∀ i (x : Ioo a b), Continuous (fun θ : ℝ => G (F i (x,θ))))
    (hlower : ∀ x : Ioo a b, L ≤ n * ∑ i, ∫ θ in Ioc (-π) π,
      ‖G (F i (x,θ))‖^2 * ‖greenSheetAngleDerivative (P := P) (F i) x θ‖^2) :
    ENNReal.ofReal (L*(b-a)) ≤
      ∫⁻ z in polynomialGreenBand P n a b, ENNReal.ofReal (‖G z‖^2) := by
  let g : ℂ → ℝ≥0∞ := fun z => ENNReal.ofReal (‖G z‖^2)
  let Z (i : ι) (w : ℂ) := ambientGreenSheet (F i) w
  let f (i : ι) (x θ : ℝ) :=
    (n * ‖P.eval (Z i ⟨x,θ⟩) / P.derivative.eval (Z i ⟨x,θ⟩)‖^2) *
      ‖G (Z i ⟨x,θ⟩)‖^2
  have hm (i : ι) : Measurable (fun p : ℝ×ℝ => f i p.1 p.2) := by
    have hZ : Measurable (fun p : ℝ×ℝ => Z i ⟨p.1,p.2⟩) :=
      (measurable_ambientGreenSheet (F i)).comp Complex.measurableEquivRealProd.symm.measurable
    apply Measurable.mul
    · exact measurable_const.mul (((P.continuous.measurable.comp hZ).div
        (P.derivative.continuous.measurable.comp hZ)).norm.pow_const 2)
    · exact (hG.comp hZ).norm.pow_const 2
  have hpos (i : ι) (x θ : ℝ) : 0 ≤ f i x θ := by unfold f; positivity
  have hnorm (i : ι) (x : Ioo a b) (θ : ℝ) :
      f i x.val θ = n*(‖G (F i (x,θ))‖^2 *
        ‖greenSheetAngleDerivative (P := P) (F i) x θ‖^2) := by
    have hw : (⟨x.val,θ⟩ : ℂ) ∈ ambientGreenStrip a b := x.property
    unfold f Z ambientGreenSheet greenSheetAngleDerivative
    rw [dif_pos hw,norm_mul,Complex.norm_I,one_mul]
    ring
  have hint (i : ι) (x : ℝ) (hx : x∈Ioo a b) : IntegrableOn (f i x) (Ioc (-π) π) := by
    let y : Ioo a b := ⟨x,hx⟩
    have hF : Continuous (fun θ : ℝ => F i (y,θ)) :=
      (F i).continuous.comp (continuous_const.prodMk continuous_id)
    have hD : Continuous (greenSheetAngleDerivative (P := P) (F i) y) :=
      continuous_const.mul ((P.continuous.comp hF).div (P.derivative.continuous.comp hF)
        (fun θ => hr i (y,θ)))
    have H : Continuous (f i x) := by
      have E : f i x = fun θ => n*(‖G (F i (y,θ))‖^2 *
          ‖greenSheetAngleDerivative (P := P) (F i) y θ‖^2) := funext (hnorm i y)
      rw [E]
      exact continuous_const.mul (((hcont i y).norm.pow 2).mul (hD.norm.pow 2))
    exact H.continuousOn.integrableOn_compact isCompact_Icc |>.mono_set Ioc_subset_Icc_self
  have hL' (x : ℝ) (hx : x∈Ioo a b) : L ≤ ∑ i, ∫ θ in Ioc (-π) π, f i x θ := by
    let y : Ioo a b := ⟨x,hx⟩
    have H (i : ι) : f i x = fun θ => n*(‖G (F i (y,θ))‖^2 *
        ‖greenSheetAngleDerivative (P := P) (F i) y θ‖^2) := funext (hnorm i y)
    simp_rw [H,integral_const_mul,← Finset.mul_sum]
    exact hlower y
  have HL := green_integrate_slice_lower f hL hm hpos hint hL'
  change _ ≤ ∫⁻ z in polynomialGreenBand P n a b, g z
  rw [green_band_weighted_tonelli hn F he hr hi hf g
    (ENNReal.measurable_ofReal.comp (hG.norm.pow_const 2))]
  simpa only [f,g,Z,ENNReal.ofReal_mul (mul_nonneg hn.le (sq_nonneg _))] using HL

end Lemniscate22
#print axioms Lemniscate22.green_band_energy_bridge
