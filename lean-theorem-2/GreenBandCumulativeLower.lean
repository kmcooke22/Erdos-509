import GreenBandEnergyBridge
open scoped Polynomial ENNReal
namespace Lemniscate22
open Set Complex Real MeasureTheory Polynomial

theorem green_band_lower_to_cumulative {P : ℂ[X]} {n a b L : ℝ}
    (hn : 0<n) (hab : a≤b) (hL : 0≤L)
    {w : ℂ → ℝ} (hw : Integrable w) (hpos : ∀ z, 0≤w z)
    (hbound : ENNReal.ofReal (L*(b-a)) ≤
      ∫⁻ z in polynomialGreenBand P n a b, ENNReal.ofReal (w z)) :
    L*(b-a) ≤ (∫ z in {z : ℂ | ‖P.eval z‖≤Real.exp (n*b)},w z) -
      (∫ z in {z : ℂ | ‖P.eval z‖≤Real.exp (n*a)},w z) := by
  let A (t : ℝ) := {z : ℂ | ‖P.eval z‖≤Real.exp (n*t)}
  have hA (t : ℝ) : MeasurableSet (A t) := measurableSet_le P.continuous.norm.measurable measurable_const
  have hmono : A a ⊆ A b := by
    intro z hz
    exact hz.trans (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hab hn.le))
  have hsub : polynomialGreenBand P n a b ⊆ A b \ A a := by
    intro z hz
    have hzn : 0<‖P.eval z‖ := norm_pos_iff.mpr hz.1
    have Ha : n*a < Real.log ‖P.eval z‖ := by
      have h := (lt_div_iff₀ hn).mp hz.2.1
      linarith
    have Hb : Real.log ‖P.eval z‖ < n*b := by simpa [mul_comm] using (div_lt_iff₀ hn).mp hz.2.2
    have Ea := Real.exp_lt_exp.mpr Ha
    have Eb := Real.exp_lt_exp.mpr Hb
    rw [Real.exp_log hzn] at Ea Eb
    exact ⟨Eb.le,Ea.not_ge⟩
  have H := hbound.trans (lintegral_mono_set hsub)
  rw [← ofReal_integral_eq_lintegral_ofReal hw.integrableOn (Filter.Eventually.of_forall hpos)] at H
  have HQ : 0 ≤ ∫ z in A b \ A a,w z := integral_nonneg hpos
  have R := (ENNReal.ofReal_le_ofReal_iff HQ).mp H
  rw [setIntegral_sdiff (hA a) hw.integrableOn hmono] at R
  exact R
end Lemniscate22
#print axioms Lemniscate22.green_band_lower_to_cumulative
