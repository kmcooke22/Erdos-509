import PolynomialFullMassUpperSide
import PolynomialAreaAtInfinity

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory Filter
open scoped Polynomial Topology
noncomputable section

theorem polynomial_whole_perimeter_rate (P : ℂ[X]) (hm : P.Monic) (hd : 0<P.natDegree)
    {t : ℝ} (hcrit : Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P) :
    let A := polynomialLogSublevelArea P P.natDegree
    DifferentiableAt ℝ A t ∧
      ((Measure.hausdorffMeasure 1 (frontier
        {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)})).toReal)^2 ≤ 2*Real.pi*deriv A t := by
  let n : ℝ := P.natDegree
  have hn : 0<n := by change (0:ℝ)<P.natDegree; exact_mod_cast hd
  obtain ⟨B,hB,hsub,hmass⟩ := polynomial_obtain_full_mass_upper_side P hd hn (t+1)
  let U := polynomialUpperBandComponent P n B 0
  let Al := polynomialRestrictedLogSublevelArea P n U
  let A := polynomialLogSublevelArea P n
  have hE : Al =ᶠ[𝓝 t] A := by
    filter_upwards [gt_mem_nhds (show t<t+1 by linarith)] with s hs
    unfold Al A polynomialRestrictedLogSublevelArea polynomialLogSublevelArea
    rw [inter_eq_right.mpr (hsub s hs.le)]
  have HL : U ∩ frontier {z : ℂ | ‖P.eval z‖≤Real.exp (n*t)} =
      frontier {z : ℂ | ‖P.eval z‖≤Real.exp (n*t)} := by
    have hc := (isCompact_polynomial_norm_sublevel P hd (Real.exp (n*t))).isClosed
    exact inter_eq_right.mpr (hc.frontier_subset.trans (hsub t (by linarith)))
  have H := polynomial_green_fixed_side_perimeter_analysis P hm hd hn
    ((show t<t+1 by linarith).trans hB) hcrit 0
  change DifferentiableAt ℝ Al t ∧
    ((Measure.hausdorffMeasure 1 (U ∩ frontier {z : ℂ | ‖P.eval z‖≤Real.exp (n*t)})).toReal)^2 ≤
        2*Real.pi*((rootCountIn P U 0:ℝ)/n)*deriv Al t at H
  refine ⟨H.1.congr_of_eventuallyEq hE.symm,?_⟩
  rw [HL,hE.deriv_eq,hmass] at H
  have D : (P.natDegree:ℝ)/n=1 := div_self hn.ne'
  rw [D,mul_one] at H
  exact H.2

/-- An isoperimetric inequality on regular levels is sufficient for
Pólya's area bound on all polynomial levels, with no logarithmic
capacity theory or regularity assumption at a critical height. -/
theorem polynomial_polya_area_of_regular_isoperimetry (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree)
    (hiso : ∀ t : ℝ, Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P →
      4*Real.pi*polynomialLogSublevelArea P P.natDegree t ≤
        ((Measure.hausdorffMeasure 1 (frontier
          {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)})).toReal)^2)
    (t : ℝ) : polynomialLogSublevelArea P P.natDegree t ≤ Real.pi*(Real.exp t)^2 := by
  let n : ℝ := P.natDegree
  have hn : 0<n := by change (0:ℝ)<P.natDegree; exact_mod_cast hd
  let A := polynomialLogSublevelArea P n
  let f (u : ℝ) := Real.exp (-2*u)*A u
  have fc : Continuous f :=
    (Real.continuous_exp.comp (continuous_const.mul continuous_id)).mul
      (continuous_polynomialLogSublevelArea P hd n)
  let E := (finite_polynomial_critical_heights P hd hn).toFinset
  have H : Monotone f := by
    intro a b hab
    apply clock_le_of_nonneg_deriv_off_finite E hab fc.continuousOn
    intro u hu he
    have hc : Real.exp (n*u) ∉ criticalNormValues P := fun hz => he (by simpa [E] using hz)
    have F := polynomial_whole_perimeter_rate P hm hd hc
    have V := (hiso u hc).trans F.2
    change 4*Real.pi*A u ≤ 2*Real.pi*deriv A u at V
    have D : 2*A u ≤ deriv A u :=
      le_of_mul_le_mul_left (by linarith only [V]) (by positivity : 0<2*Real.pi)
    have hD : HasDerivAt (fun y : ℝ => Real.exp (-2*y)) (-2*Real.exp (-2*u)) u := by
      have L : HasDerivAt (fun y : ℝ => (-2:ℝ)*y) (-2) u := by
        simpa only [id_eq,mul_one] using (hasDerivAt_id u).const_mul (-2)
      have K := (Real.hasDerivAt_exp (-2*u)).comp u L
      simpa only [Function.comp_def,mul_comm (Real.exp (-2*u))] using K
    have Q : HasDerivAt f ((-2*Real.exp (-2*u))*A u+Real.exp (-2*u)*deriv A u) u :=
      hD.mul F.1.hasDerivAt
    refine ⟨Q.congr_deriv Q.deriv.symm,?_⟩
    rw [Q.deriv]
    change 0≤(-2*Real.exp (-2*u))*A u+Real.exp (-2*u)*deriv A u
    rw [show (-2*Real.exp (-2*u))*A u+Real.exp (-2*u)*deriv A u =
      Real.exp (-2*u)*(deriv A u-2*A u) by ring]
    exact mul_nonneg (Real.exp_pos _).le (sub_nonneg.mpr D)
  have Eeq (u : ℝ) : f u = A u/(Real.exp u)^2 := by
    unfold f
    rw [show -2*u= -(u+u) by ring,Real.exp_neg,Real.exp_add,div_eq_mul_inv,pow_two,mul_comm]
  have lim : Tendsto f atTop (𝓝 Real.pi) :=
    (polynomial_normalized_area_at_infinity P hm hd).congr (fun u => (Eeq u).symm)
  have R : f t≤Real.pi := ge_of_tendsto lim ((eventually_ge_atTop t).mono (fun u h => H h))
  rw [Eeq] at R
  exact (div_le_iff₀ (sq_pos_of_pos (Real.exp_pos t))).mp R

/-- The numerical radius bound needs only the one-component geometric
inputs and regular-level isoperimetry; Pólya for polynomial levels is derived. -/
theorem polynomial_radius_lt_24_of_lens_and_isoperimetry (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree) {r : ℝ} (hr : 0<r)
    (hpieces : ∀ t ∈ Ioo 0 saturationTime,
      Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P →
      Nonempty (LensComponentData r (polynomialLogSublevelArea P P.natDegree t)
        (Measure.hausdorffMeasure 1 (frontier
          {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)})).toReal))
    (hiso : ∀ t : ℝ, Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P →
      4*Real.pi*polynomialLogSublevelArea P P.natDegree t ≤
        ((Measure.hausdorffMeasure 1 (frontier
          {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)})).toReal)^2) :
    r<12/5 :=
  polynomial_radius_lt_24_of_whole_level_geometry P hm hd hr hpieces
    (polynomial_polya_area_of_regular_isoperimetry P hm hd hiso saturationTime)

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_polya_area_of_regular_isoperimetry

#print axioms Lemniscate22.polynomial_radius_lt_24_of_lens_and_isoperimetry
