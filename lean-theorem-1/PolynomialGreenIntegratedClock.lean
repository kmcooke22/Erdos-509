import PolynomialGreenSideClock
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory Filter
open scoped Polynomial Topology ENNReal
noncomputable section

def sideGrowthClock (d : ℝ→ℝ) (y : ℝ) : ℝ := ∫ v in (0:ℝ)..y, (d v)⁻¹

theorem sideGrowthClock_hasDerivAt {d : ℝ→ℝ} (hc : Continuous d)
    (hp : ∀ y,0<d y) (y : ℝ) :
    HasDerivAt (sideGrowthClock d) (d y)⁻¹ y := by
  have H : Continuous (fun y => (d y)⁻¹) := hc.inv₀ (fun y => (hp y).ne')
  exact intervalIntegral.integral_hasDerivAt_right (H.intervalIntegrable 0 y)
    H.stronglyMeasurable.stronglyMeasurableAtFilter H.continuousAt

theorem sideGrowthClock_nonneg {d : ℝ→ℝ} (hp : ∀ y, 0<d y) {y : ℝ} (hy : 0≤y) :
    0≤sideGrowthClock d y :=
  intervalIntegral.integral_nonneg hy (fun v _ => inv_nonneg.mpr (hp v).le)

theorem sideGrowthClock_strictMono {d : ℝ→ℝ} (hc : Continuous d)
    (hp : ∀ y, 0<d y) : StrictMono (sideGrowthClock d) := by
  apply strictMono_of_deriv_pos
  intro y
  rw [(sideGrowthClock_hasDerivAt hc hp y).deriv]
  exact inv_pos.mpr (hp y)

/-- The clock argument on a fixed polynomial side. The only remaining
geometric input here is the indicated lower bound on squared perimeter. -/
theorem polynomial_green_fixed_side_integrated_clock (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree) {n B a b : ℝ} (hn : 0<n) (hab : a≤b) (hb : b≤B)
    (x : ℂ) {d : ℝ→ℝ} (hc : Continuous d) (hp : ∀ y,0<d y)
    (hMass : 0<rootCountIn P (polynomialUpperBandComponent P n B x) 0)
    (hgeom :
      let U := polynomialUpperBandComponent P n B x
      ∀ t ∈ Ioo a b, Real.exp (n*t) ∉ criticalNormValues P →
        (2*Real.pi)*d (polynomialRestrictedLogSublevelArea P n U t) ≤
        ((Measure.hausdorffMeasure 1 (U ∩ frontier {z : ℂ | ‖P.eval z‖≤Real.exp (n*t)})).toReal)^2) :
    let U := polynomialUpperBandComponent P n B x
    let A := polynomialRestrictedLogSublevelArea P n U
    (b-a)/((rootCountIn P U 0:ℝ)/n) ≤ sideGrowthClock d (A b) - sideGrowthClock d (A a) := by
  dsimp only at hgeom ⊢
  let U := polynomialUpperBandComponent P n B x
  let A := polynomialRestrictedLogSublevelArea P n U
  let M : ℝ := (rootCountIn P U 0:ℝ)/n
  have hM : 0<M := div_pos (by exact_mod_cast hMass) hn
  have hU : MeasurableSet U := (isOpen_lt P.continuous.norm continuous_const).connectedComponentIn.measurableSet
  have T : Continuous (sideGrowthClock d) :=
    continuous_iff_continuousAt.mpr (fun y => (sideGrowthClock_hasDerivAt hc hp y).continuousAt)
  have bound := polynomial_restricted_clock_growth P hd hn hab U hU T (v := M⁻¹) (by
    intro t ht htreg
    have htB : t<B := ht.2.trans_le hb
    have H := polynomial_green_fixed_side_perimeter_analysis P hm hd hn htB htreg x
    change DifferentiableAt ℝ A t ∧ _ ≤ (2*Real.pi)*M*(deriv A t) at H
    have L := (hgeom t ht htreg).trans H.2
    have C : d (A t) ≤ M * deriv A t := by
      apply le_of_mul_le_mul_left _ (by positivity : 0<2*Real.pi)
      simpa only [mul_assoc] using L
    have dA : d (A t)/M ≤ deriv A t :=
      (div_le_iff₀ hM).mpr (by simpa [mul_comm] using C)
    refine ⟨(d (A t))⁻¹ * deriv A t,?_,?_⟩
    · have E := mul_le_mul_of_nonneg_left dA (inv_nonneg.mpr (hp (A t)).le)
      have Eq : (d (A t))⁻¹ * (d (A t)/M) = M⁻¹ := by field_simp [(hp (A t)).ne']
      rwa [Eq] at E
    · exact (sideGrowthClock_hasDerivAt hc hp (A t)).comp t H.1.hasDerivAt)
  change (b-a)/M ≤ sideGrowthClock d (A b) - sideGrowthClock d (A a)
  simpa only [div_eq_mul_inv,mul_comm (b-a)] using bound

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_green_fixed_side_integrated_clock
