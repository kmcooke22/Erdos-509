import PolynomialGreenIntegratedClock
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

namespace Lemniscate22
open Set MeasureTheory
open scoped Topology
noncomputable section

def normalizedLensRate (p : ℝ→ℝ) (y : ℝ) : ℝ :=
  if y≤Real.pi then (p y)^2/(2*Real.pi) else 2*y

theorem normalizedLensRate_continuous {p : ℝ→ℝ} (hc : Continuous p) (hj : p Real.pi = 2*Real.pi) :
    Continuous (normalizedLensRate p) := by
  unfold normalizedLensRate
  apply Continuous.if_le ((hc.pow 2).div_const _) (continuous_const.mul continuous_id)
    continuous_id continuous_const
  intro y e
  change y = Real.pi at e
  subst y
  change (p Real.pi)^2/(2*Real.pi)=2*Real.pi
  rw [hj]
  field_simp [Real.pi_pos.ne']

theorem normalizedLensRate_pos {p : ℝ→ℝ} (hp : ∀ y, y≤Real.pi → 0<p y)
    (y : ℝ) : 0<normalizedLensRate p y := by
  unfold normalizedLensRate
  split_ifs with H
  · exact div_pos (pow_pos (hp y H) _) (by positivity)
  · exact mul_pos (by norm_num) (Real.pi_pos.trans (lt_of_not_ge H))

def scaledLensRate (p : ℝ→ℝ) (r y : ℝ) : ℝ :=
  r^2 * normalizedLensRate p (y/r^2)

theorem scaledLensRate_continuous {p : ℝ→ℝ} (hc : Continuous p) (hj : p Real.pi=2*Real.pi)
    (r : ℝ) : Continuous (scaledLensRate p r) :=
  continuous_const.mul ((normalizedLensRate_continuous hc hj).comp (continuous_id.div_const _))

theorem scaledLensRate_pos {p : ℝ→ℝ} (hp : ∀ y,y≤Real.pi → 0<p y)
    {r : ℝ} (hr : 0<r) (y : ℝ) : 0<scaledLensRate p r y :=
  mul_pos (pow_pos hr 2) (normalizedLensRate_pos hp _)

theorem normalizedLensClock_at_or_above_saturation {p : ℝ→ℝ} (hc : Continuous p)
    (hj : p Real.pi=2*Real.pi) (hp : ∀ y,y≤Real.pi → 0<p y)
    {y : ℝ} (hy : Real.pi≤y) :
    sideGrowthClock (normalizedLensRate p) y =
      sideGrowthClock (normalizedLensRate p) Real.pi + (1/2:ℝ)*Real.log (y/Real.pi) := by
  let f := normalizedLensRate p
  have H : Continuous (fun x => (f x)⁻¹) :=
    (normalizedLensRate_continuous hc hj).inv₀ (fun x => (normalizedLensRate_pos hp x).ne')
  have E : (∫ x in Real.pi..y, (f x)⁻¹) =
      ∫ x in Real.pi..y, (1/2:ℝ)* x⁻¹ := by
    apply intervalIntegral.integral_congr
    rw [uIcc_of_le hy]
    intro x hx
    by_cases e : x≤Real.pi
    · have hx' : x=Real.pi := le_antisymm e hx.1
      subst x
      simp only [f,normalizedLensRate,le_refl,if_true,hj]
      field_simp [Real.pi_pos.ne']
      <;> ring
    · simp only [f,normalizedLensRate,if_neg e,mul_inv_rev]
      ring
  have D : (0:ℝ) ∉ uIcc Real.pi y := by
    rw [uIcc_of_le hy]
    exact fun e => Real.pi_pos.not_ge e.1
  unfold sideGrowthClock
  rw [← intervalIntegral.integral_add_adjacent_intervals (H.intervalIntegrable 0 Real.pi)
    (H.intervalIntegrable Real.pi y),E,intervalIntegral.integral_const_mul,integral_inv D]

/-- With the joined geometry rate, reaching the indicated elapsed time
forces either the predicted pre-saturation area, or exponential growth.
This implication does not assume a regular crossing of the saturation level. -/
theorem normalizedLensClock_post_saturation_area {p : ℝ→ℝ} (hc : Continuous p)
    (hj : p Real.pi=2*Real.pi) (hp : ∀ y,y≤Real.pi → 0<p y)
    {y τ : ℝ} (hτ : sideGrowthClock (normalizedLensRate p) Real.pi ≤ τ)
    (hy : τ≤sideGrowthClock (normalizedLensRate p) y) :
    Real.pi * Real.exp (2*(τ-sideGrowthClock (normalizedLensRate p) Real.pi)) ≤ y := by
  have H := sideGrowthClock_strictMono (normalizedLensRate_continuous hc hj) (normalizedLensRate_pos hp)
  have hyπ : Real.pi≤y := H.le_iff_le.mp (hτ.trans hy)
  rw [normalizedLensClock_at_or_above_saturation hc hj hp hyπ] at hy
  have E : 2*(τ-sideGrowthClock (normalizedLensRate p) Real.pi) ≤ Real.log (y/Real.pi) := by linarith
  have e := Real.exp_le_exp.mpr E
  rw [Real.exp_log (div_pos (Real.pi_pos.trans_le hyπ) Real.pi_pos)] at e
  simpa only [mul_comm Real.pi] using (le_div_iff₀ Real.pi_pos).mp e

theorem scaledLensClock_eq_normalized (p : ℝ→ℝ) {r : ℝ} (hr : 0<r) (y : ℝ) :
    sideGrowthClock (scaledLensRate p r) y =
      sideGrowthClock (normalizedLensRate p) (y/r^2) := by
  unfold sideGrowthClock scaledLensRate
  simp_rw [mul_inv_rev, mul_comm _ ((r^2)⁻¹)]
  rw [intervalIntegral.integral_const_mul]
  simpa only [smul_eq_mul,zero_div] using intervalIntegral.inv_smul_integral_comp_div
    (fun v => (normalizedLensRate p v)⁻¹) (a := (0:ℝ)) (b := y) (r^2)

open Polynomial Complex in
/-- The post-saturation part of the branch clock follows from the geometry
perimeter lower bound, with 2π restored exactly at the joining area. -/
theorem polynomial_green_fixed_side_post_saturation (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree) {n B a b r : ℝ} (hn : 0<n) (hab : a≤b) (hb : b≤B)
    (hr : 0<r) (x : ℂ) {p : ℝ→ℝ} (hc : Continuous p)
    (hj : p Real.pi=2*Real.pi) (hp : ∀ y,y≤Real.pi → 0<p y)
    (hMass : 0<rootCountIn P (polynomialUpperBandComponent P n B x) 0)
    (hgeom :
      let U := polynomialUpperBandComponent P n B x
      ∀ t ∈ Ioo a b, Real.exp (n*t) ∉ criticalNormValues P →
        (2*Real.pi)*scaledLensRate p r (polynomialRestrictedLogSublevelArea P n U t) ≤
        ((Measure.hausdorffMeasure 1 (U ∩ frontier {z : ℂ | ‖P.eval z‖≤Real.exp (n*t)})).toReal)^2) :
    let U := polynomialUpperBandComponent P n B x
    let M := (rootCountIn P U 0:ℝ)/n
    let T := sideGrowthClock (normalizedLensRate p) Real.pi
    T ≤ (b-a)/M →
      Real.pi*r^2*Real.exp (2*((b-a)/M-T)) ≤ polynomialRestrictedLogSublevelArea P n U b := by
  dsimp only
  let U := polynomialUpperBandComponent P n B x
  let A := polynomialRestrictedLogSublevelArea P n U
  let M := (rootCountIn P U 0:ℝ)/n
  let T := sideGrowthClock (normalizedLensRate p) Real.pi
  change T ≤ (b-a)/M → _ ≤ A b
  intro HT
  have H := polynomial_green_fixed_side_integrated_clock P hm hd hn hab hb x
    (scaledLensRate_continuous hc hj r) (scaledLensRate_pos hp hr) hMass hgeom
  change (b-a)/M ≤ sideGrowthClock (scaledLensRate p r) (A b) -
    sideGrowthClock (scaledLensRate p r) (A a) at H
  rw [scaledLensClock_eq_normalized p hr,scaledLensClock_eq_normalized p hr] at H
  have A₀ : 0≤A a := by unfold A polynomialRestrictedLogSublevelArea; positivity
  have H₀ := sideGrowthClock_nonneg (normalizedLensRate_pos hp)
    (show 0≤A a/r^2 from div_nonneg A₀ (sq_nonneg _))
  have htime : (b-a)/M ≤ sideGrowthClock (normalizedLensRate p) (A b/r^2) := by linarith
  have R := normalizedLensClock_post_saturation_area hc hj hp HT htime
  have Q := (le_div_iff₀ (pow_pos hr 2)).mp R
  change Real.pi*r^2*Real.exp (2*((b-a)/M-T)) ≤ A b
  calc
    _ = (Real.pi*Real.exp (2*((b-a)/M-T)))*r^2 := by ring
    _ ≤ _ := Q

open Polynomial Complex in
/-- At the saturation time, an upper bound on actual side area gives
an immediate bound on its original covering radius scale. -/
theorem polynomial_green_fixed_side_radius_at_saturation (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree) {n B a b r : ℝ} (hn : 0<n) (hab : a≤b) (hb : b≤B)
    (hr : 0<r) (x : ℂ) {p : ℝ→ℝ} (hc : Continuous p)
    (hj : p Real.pi=2*Real.pi) (hp : ∀ y,y≤Real.pi → 0<p y)
    (hMass : 0<rootCountIn P (polynomialUpperBandComponent P n B x) 0)
    (hgeom :
      let U := polynomialUpperBandComponent P n B x
      ∀ t ∈ Ioo a b, Real.exp (n*t) ∉ criticalNormValues P →
        (2*Real.pi)*scaledLensRate p r (polynomialRestrictedLogSublevelArea P n U t) ≤
        ((Measure.hausdorffMeasure 1 (U ∩ frontier {z : ℂ | ‖P.eval z‖≤Real.exp (n*t)})).toReal)^2)
    (htime : sideGrowthClock (normalizedLensRate p) Real.pi ≤
      (b-a)/((rootCountIn P (polynomialUpperBandComponent P n B x) 0:ℝ)/n))
    (harea : polynomialRestrictedLogSublevelArea P n (polynomialUpperBandComponent P n B x) b ≤
      Real.pi*(Real.exp b)^2) : r≤Real.exp b := by
  let τ := (b-a)/((rootCountIn P (polynomialUpperBandComponent P n B x) 0:ℝ)/n)
  let T := sideGrowthClock (normalizedLensRate p) Real.pi
  have H := polynomial_green_fixed_side_post_saturation P hm hd hn hab hb hr x hc hj hp hMass hgeom htime
  change Real.pi*r^2*Real.exp (2*(τ-T)) ≤ _ at H
  have E : 1 ≤ Real.exp (2*(τ-T)) := by
    rw [← Real.exp_zero]
    exact Real.exp_le_exp.mpr (by linarith [show T≤τ from htime])
  have Q := (le_mul_of_one_le_right (by positivity : 0≤Real.pi*r^2) E).trans (H.trans harea)
  have V : r^2≤(Real.exp b)^2 := le_of_mul_le_mul_left Q Real.pi_pos
  nlinarith [sq_nonneg (r-Real.exp b),Real.exp_pos b]

end
end Lemniscate22
#print axioms Lemniscate22.normalizedLensRate_continuous
#print axioms Lemniscate22.normalizedLensClock_at_or_above_saturation
#print axioms Lemniscate22.normalizedLensClock_post_saturation_area

#print axioms Lemniscate22.scaledLensClock_eq_normalized
#print axioms Lemniscate22.polynomial_green_fixed_side_post_saturation

#print axioms Lemniscate22.polynomial_green_fixed_side_radius_at_saturation
