import PolynomialGroupedSideFlux
import LensClockGeneralLower

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory
open scoped Polynomial ENNReal BigOperators

/-- Grouped-side version of the full two-phase area-growth lemma. -/
theorem polynomial_grouped_side_area {ι : Type*} [Fintype ι] (x : ι → ℂ)
    (P : ℂ[X]) (hm : P.Monic) (hd : 0<P.natDegree)
    {n B a b r : ℝ} (hn : 0<n) (hab : a≤b) (hb : b≤B) (hr : 0<r)
    (hM : 0 < ∑ i, (rootCountIn P (polynomialUpperBandComponent P n B (x i)) 0:ℝ)/n)
    (hGeom :
      let U (i : ι) := polynomialUpperBandComponent P n B (x i)
      let A (t : ℝ) := ∑ i, polynomialRestrictedLogSublevelArea P n (U i) t
      ∀ t ∈ Ioo a b, Real.exp (n*t) ∉ criticalNormValues P →
        (2*Real.pi)*scaledLensRate actualLensPerimeterProfile r (A t) ≤
          (∑ i, (Measure.hausdorffMeasure 1 (U i ∩ frontier
            {z : ℂ | ‖P.eval z‖≤Real.exp (n*t)})).toReal)^2) :
    let U (i : ι) := polynomialUpperBandComponent P n B (x i)
    let M := ∑ i, (rootCountIn P (U i) 0:ℝ)/n
    Real.pi*r^2*definedY ((b-a)/M) ≤
      ∑ i, polynomialRestrictedLogSublevelArea P n (U i) b := by
  let U (i : ι) := polynomialUpperBandComponent P n B (x i)
  let A (t : ℝ) := ∑ i, polynomialRestrictedLogSublevelArea P n (U i) t
  let d := scaledLensRate actualLensPerimeterProfile r
  let T := sideGrowthClock d
  let M := ∑ i, (rootCountIn P (U i) 0:ℝ)/n
  change Real.pi*r^2*definedY ((b-a)/M) ≤ A b
  have hp (y : ℝ) (_ : y ≤ Real.pi) : 0 < actualLensPerimeterProfile y :=
    actualLensPerimeterProfile_pos y
  have hdC : Continuous d := scaledLensRate_continuous actualLensPerimeterProfile_continuous
    actualLensPerimeterProfile_saturation _
  have hdP : ∀ y, 0 < d y := scaledLensRate_pos hp hr
  have hT : Continuous T := continuous_iff_continuousAt.mpr
    (fun y => (sideGrowthClock_hasDerivAt hdC hdP y).continuousAt)
  have hA : Continuous A := continuous_finsetSum _ fun i _ =>
    continuous_polynomial_restricted_area P hd n (U i)
      (isOpen_lt P.continuous.norm continuous_const).connectedComponentIn.measurableSet
  let g := fun t => T (A t) - M⁻¹*t
  have hg : Continuous g := (hT.comp hA).sub (continuous_const.mul continuous_id)
  let E := (finite_polynomial_critical_heights P hd hn).toFinset
  have H := clock_le_of_nonneg_deriv_off_finite E hab hg.continuousOn (f := g) (by
    intro t ht he
    have hcrit : Real.exp (n*t) ∉ criticalNormValues P := by
      intro h
      apply he
      change t ∈ (finite_polynomial_critical_heights P hd hn).toFinset
      simpa using h
    have H := polynomial_grouped_side_flux x P hm hd hn (ht.2.trans_le hb) hcrit
    change DifferentiableAt ℝ A t ∧ _ ≤ (2*Real.pi)*M*deriv A t at H
    have h := (hGeom t ht hcrit).trans H.2
    change (2*Real.pi)*d (A t) ≤ (2*Real.pi)*M*deriv A t at h
    have hh : d (A t) ≤ M*deriv A t :=
      le_of_mul_le_mul_left (by simpa only [← mul_assoc, mul_assoc] using h) (by positivity : 0 < 2*Real.pi)
    have hMd : 0 < M := hM
    have hda : d (A t)/M ≤ deriv A t :=
      (div_le_iff₀ hMd).mpr (by simpa only [mul_comm] using hh)
    have hDD := (sideGrowthClock_hasDerivAt hdC hdP (A t)).comp t H.1.hasDerivAt
    have hmD : HasDerivAt (fun t : ℝ => M⁻¹*t) M⁻¹ t := by
      simpa using (hasDerivAt_id t).const_mul M⁻¹
    have hgD := hDD.sub hmD
    have hQ := mul_le_mul_of_nonneg_left hda (inv_nonneg.mpr (hdP (A t)).le)
    have hEq : (d (A t))⁻¹ * (d (A t)/M) = M⁻¹ := by field_simp [(hdP (A t)).ne']
    rw [hEq] at hQ
    have hgD' : HasDerivAt g ((d (A t))⁻¹ * deriv A t - M⁻¹) t := hgD
    refine ⟨hgD'.congr_deriv hgD'.deriv.symm,?_⟩
    rw [hgD'.deriv]
    exact sub_nonneg.mpr hQ)
  change T (A a)-M⁻¹*a ≤ T (A b)-M⁻¹*b at H
  have h₀ : 0 ≤ T (A a) := sideGrowthClock_nonneg hdP
    (Finset.sum_nonneg fun _ _ => ENNReal.toReal_nonneg)
  have H' : (b-a)/M ≤ T (A b) := by rw [div_eq_mul_inv]; nlinarith
  have hA0 : 0 ≤ A b := Finset.sum_nonneg fun _ _ => ENNReal.toReal_nonneg
  change (b-a)/M ≤ sideGrowthClock (scaledLensRate actualLensPerimeterProfile r) (A b) at H'
  rw [scaledLensClock_eq_normalized _ hr] at H'
  have hL := actual_normalized_lens_clock_area (div_nonneg hA0 (sq_nonneg _)) H'
  have hL' := (le_div_iff₀ (sq_pos_of_pos hr)).mp hL
  linarith only [hL', show Real.pi * r^2 * definedY ((b-a)/M) =
      (Real.pi * definedY ((b-a)/M))*r^2 by ring]

end Lemniscate22
#print axioms Lemniscate22.polynomial_grouped_side_area
