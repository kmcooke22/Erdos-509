import SignedCircleRadialFTC
import Mathlib.Analysis.SpecialFunctions.PolarCoord
open scoped ComplexConjugate BigOperators
namespace Lemniscate22
open Complex Real Set MeasureTheory Metric
noncomputable section

theorem continuous_signedCirclePotential {ι : Type*} (s : Finset ι) (a : ι → ℂ)
    (q : ι → ℝ) {r : ℝ} (hr : 0<r) :
    Continuous (signedCirclePotential s a q r) := by
  unfold signedCirclePotential
  exact continuous_finsetSum _ fun i hi =>
    continuous_const.mul (continuous_circleChargeLogPotential (a i) hr)

theorem signedCircle_mean_far {ι : Type*} (s : Finset ι) (a : ι → ℂ)
    (q : ι → ℝ) (b : ℂ) {r R : ℝ} (hr : 0<r) (hR : 0≤R)
    (hbig : ∀ i ∈ s, ‖a i-b‖+r ≤ R) (hq : ∑ i ∈ s, q i = 0) :
    circleAverage (signedCirclePotential s a q r) b R = 0 := by
  unfold signedCirclePotential
  rw [circleAverage_fun_sum]
  · simp_rw [← smul_eq_mul, circleAverage_fun_smul]
    calc
      _ = ∑ i ∈ s, q i * Real.log R := by
        apply Finset.sum_congr rfl
        intro i hi
        rw [circleAverage_charge_far (a i) b hr (hbig i hi), smul_eq_mul]
      _ = 0 := by rw [← Finset.sum_mul, hq, zero_mul]
  · intro i hi
    exact ((continuous_circleChargeLogPotential (a i) hr).const_mul (q i)).continuousOn.circleIntegrable hR

theorem circleCharge_center_on_ray (b u : ℂ) (hu : ‖u‖=1) {r t : ℝ}
    (hr : 0<r) (ht : r<t) :
    circleChargeField b r (b + (t : ℂ)*u) = (t⁻¹ : ℝ) • u := by
  have ht₀ : 0<t := hr.trans ht
  rw [circleChargeField, add_sub_cancel_left]
  rw [if_pos (by simpa [norm_mul,hu,abs_of_pos ht₀] using ht)]
  have hn : normSq u = 1 := by rw [normSq_eq_norm_sq,hu,one_pow]
  have hc : (conj u)⁻¹ = u := by
    have H : conj u*u = 1 := by rw [← normSq_eq_conj_mul_self, hn,ofReal_one]
    calc
      (conj u)⁻¹ = (conj u)⁻¹ * (conj u*u) := by rw [H,mul_one]
      _ = u := by rw [← mul_assoc, inv_mul_cancel₀, one_mul]; exact left_ne_zero_of_mul_eq_one H
  rw [map_mul, Complex.conj_ofReal, mul_inv_rev, hc, ← Complex.ofReal_inv, Complex.real_smul, mul_comm]

theorem circleCharge_center_jacobian (b u G : ℂ) (hu : ‖u‖=1) {r t : ℝ}
    (hr : 0<r) (ht : r<t) :
    t * chargeDot G (circleChargeField b r (b + (t : ℂ)*u)) = chargeDot G u := by
  rw [circleCharge_center_on_ray b u hu hr ht,chargeDot,chargeDot]
  simp only [smul_re,smul_im,smul_eq_mul]
  field_simp [(hr.trans ht).ne']

end
end Lemniscate22
#print axioms Lemniscate22.signedCircle_mean_far
#print axioms Lemniscate22.circleCharge_center_jacobian
