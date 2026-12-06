import LensFiniteEnvelope
import LensClockRadiusReduction

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory
open scoped Polynomial ENNReal
noncomputable section

/-- The one-component geometric inputs, kept separate from the finite
Jensen step and the formal clock. -/
structure LensComponentData (R A L : ℝ) where
  k : ℕ
  radius : Fin k → ℝ
  hullPerimeterRatio : Fin k → ℝ
  area : Fin k → ℝ
  perimeter : Fin k → ℝ
  radius_nonneg : ∀ i, 0≤radius i
  cover_bound : R≤∑ i,radius i
  quotient_range : ∀ i,hullPerimeterRatio i ∈ Icc 4 (2*Real.pi)
  area_nonneg : ∀ i,0≤area i
  individual_lens : ∀ i,area i ≤ (radius i)^2*lensAreaEnvelope (hullPerimeterRatio i)
  hull_perimeter_le : ∀ i,radius i*hullPerimeterRatio i≤perimeter i
  perimeter_nonneg : ∀ i,0≤perimeter i
  individual_isoperimetric : ∀ i,4*Real.pi*area i≤(perimeter i)^2
  total_area : (∑ i,area i)=A
  total_perimeter : (∑ i,perimeter i)≤L
  perimeter_total_nonneg : 0≤L

theorem LensComponentData.lower_rate {R A L : ℝ} (hR : 0<R)
    (d : LensComponentData R A L) :
    (2*Real.pi)*scaledLensRate actualLensPerimeterProfile R A ≤ L^2 := by
  rw [← d.total_area]
  refine (finite_lens_both_phases Finset.univ d.radius d.hullPerimeterRatio d.area d.perimeter
    hR (fun i _ => d.radius_nonneg i) d.cover_bound (fun i _ => d.quotient_range i)
    (fun i _ => d.area_nonneg i) (fun i _ => d.individual_lens i)
    (fun i _ => d.hull_perimeter_le i) (fun i _ => d.perimeter_nonneg i)
    (fun i _ => d.individual_isoperimetric i)).trans ?_
  exact (sq_le_sq₀ (Finset.sum_nonneg (fun i _ => d.perimeter_nonneg i))
    d.perimeter_total_nonneg).mpr d.total_perimeter

/-- End-to-end arithmetic and analysis reduction of the 2.4 claim to
one-component geometric certificates and the area-capacity bound. -/
theorem polynomial_full_mass_radius_lt_24_of_component_data (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree) {B r : ℝ} (hr : 0<r) (x : ℂ)
    (hB : saturationTime≤B)
    (hmass : rootCountIn P (polynomialUpperBandComponent P P.natDegree B x) 0=P.natDegree)
    (hpieces :
      let U := polynomialUpperBandComponent P P.natDegree B x
      ∀ t ∈ Ioo 0 saturationTime, Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P →
        Nonempty (LensComponentData r (polynomialRestrictedLogSublevelArea P P.natDegree U t)
          (Measure.hausdorffMeasure 1 (U ∩ frontier
          {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)})).toReal))
    (harea : polynomialRestrictedLogSublevelArea P P.natDegree
      (polynomialUpperBandComponent P P.natDegree B x) saturationTime ≤
        Real.pi*(Real.exp saturationTime)^2) : r<12/5 := by
  apply polynomial_full_mass_radius_lt_24_of_geometry P hm hd hr x hB hmass _ harea
  dsimp only
  intro t ht hreg
  obtain ⟨D⟩ := hpieces t ht hreg
  exact D.lower_rate hr

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_full_mass_radius_lt_24_of_component_data
