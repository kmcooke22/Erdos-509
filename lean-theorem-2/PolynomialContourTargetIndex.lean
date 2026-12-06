import PolynomialContourRoots
import Mathlib.Analysis.SpecialFunctions.Complex.CircleMap
open scoped Polynomial
namespace Lemniscate22
open Set Complex Real MeasureTheory Polynomial Metric

/-- On a polynomial sheet parameterized by the target angle, any target
strictly inside the level circle gives exactly the same index integral. -/
theorem polynomial_sheet_target_index_integral (P : ℂ[X])
    {γ D : ℝ → ℂ} {L R ρ : ℝ} (hLR : L ≤ R) (hρ : 0 < ρ)
    (hclose : circleMap 0 ρ L = circleMap 0 ρ R)
    (he : ∀ t ∈ Icc L R, P.eval (γ t) = circleMap 0 ρ t)
    (hD : ∀ t ∈ Icc L R, D t * P.derivative.eval (γ t) =
      (circleMap 0 ρ t) * Complex.I) {ζ : ℂ} (hζ : ‖ζ‖ < ρ) :
    (∫ t in L..R, D t * ((P-C ζ).derivative.eval (γ t)/(P-C ζ).eval (γ t))) =
      ((R-L : ℝ) : ℂ)*Complex.I := by
  let c : ℝ → ℂ := circleMap 0 ρ
  have hcc : Continuous c := continuous_circleMap _ _
  have hcd (t : ℝ) : HasDerivAt c (c t*Complex.I) t := by
    simpa [c,deriv_circleMap] using hasDerivAt_circleMap (0 : ℂ) ρ t
  have hN (t : ℝ) : ‖c t‖ = ρ := by
    have H := circleMap_mem_sphere (0 : ℂ) hρ.le t
    simpa [c,mem_sphere,dist_zero_right,abs_of_pos hρ] using H
  have hnear : ∀ t ∈ Icc L R, ‖ζ-(0:ℂ)‖ < ‖c t-0‖ := by
    intro t ht
    simpa only [sub_zero,hN] using hζ
  have H := contourKernelIntegral_eq_of_shift hLR hcc.continuousOn
    ((hcc.mul continuous_const).continuousOn)
    (fun t _ => hcd t) hclose 0 ζ hnear
  have heq : (∫ t in L..R, D t * ((P-C ζ).derivative.eval (γ t)/(P-C ζ).eval (γ t))) =
      contourKernelIntegral c (fun t => c t*Complex.I) L R ζ := by
    apply intervalIntegral.integral_congr
    intro t ht
    have ht' : t ∈ Icc L R := by simpa only [uIcc_of_le hLR] using ht
    simp only [derivative_sub,derivative_C,sub_zero,eval_sub,eval_C,mul_div_assoc']
    rw [hD t ht',he t ht']
  change contourKernelIntegral c (fun t => c t*Complex.I) L R ζ =
    contourKernelIntegral c (fun t => c t*Complex.I) L R 0 at H
  rw [heq,H,contourKernelIntegral]
  trans (∫ _t in L..R, (Complex.I : ℂ))
  · apply intervalIntegral.integral_congr
    intro t _
    change c t * Complex.I / (c t - 0) = Complex.I
    rw [sub_zero,mul_comm,mul_div_cancel_right₀]
    exact norm_pos_iff.mp (hN t ▸ hρ)
  · simp [intervalIntegral.integral_const,Complex.real_smul]
/-- A single regular target fiber with one inside root per turn normalizes
the common contour index to the positive value `2π i`. -/
theorem polynomial_sheet_inside_index_normalize (P : ℂ[X]) (ζ : ℂ)
    (hsP : (P-C ζ).Splits) {γ D : ℝ → ℂ} {ρ : ℝ} (hρ : 0<ρ) (hζ : ‖ζ‖<ρ)
    (m : ℕ) (hm : 0<m) (U : Set ℂ) [DecidablePred (· ∈ U)] (c : ℂ)
    (hc : ContinuousOn γ (Icc 0 ((m:ℝ)*(2*π))))
    (hd : ContinuousOn D (Icc 0 ((m:ℝ)*(2*π))))
    (hclose : circleMap 0 ρ 0 = circleMap 0 ρ ((m:ℝ)*(2*π)))
    (he : ∀ t ∈ Icc 0 ((m:ℝ)*(2*π)), P.eval (γ t) = circleMap 0 ρ t)
    (hD : ∀ t ∈ Icc 0 ((m:ℝ)*(2*π)), D t * P.derivative.eval (γ t) =
      (circleMap 0 ρ t)*Complex.I)
    (hinside : ∀ z ∈ U, contourKernelIntegral γ D 0 ((m:ℝ)*(2*π)) z = c)
    (houtside : ∀ z ∈ (P-C ζ).roots, z ∉ U →
      contourKernelIntegral γ D 0 ((m:ℝ)*(2*π)) z = 0)
    (hcard : ((P-C ζ).roots.filter (· ∈ U)).card = m) :
    c = ((2*π : ℝ):ℂ)*Complex.I := by
  have hLR : (0:ℝ) ≤ (m:ℝ)*(2*π) := by positivity
  have hne (t : ℝ) (ht : t ∈ Icc 0 ((m:ℝ)*(2*π))) : (P-C ζ).eval (γ t) ≠ 0 := by
    rw [eval_sub,eval_C,sub_ne_zero,he t ht]
    intro hh
    have hN : ‖circleMap 0 ρ t‖ = ρ := by
      simpa [Metric.mem_sphere,dist_zero_right,abs_of_pos hρ] using circleMap_mem_sphere (0:ℂ) hρ.le t
    rw [hh] at hN
    exact hζ.ne hN
  have H := polynomial_contour_root_index_count (P-C ζ) hsP hLR hc hd hne U c hinside houtside
  rw [polynomial_sheet_target_index_integral P hLR hρ hclose he hD hζ, hcard] at H
  have hM : (m:ℂ) ≠ 0 := by exact_mod_cast hm.ne'
  push_cast at H
  exact (mul_left_cancel₀ hM (by simpa only [sub_zero,Complex.ofReal_mul,Complex.ofReal_ofNat,mul_assoc] using H)).symm

end Lemniscate22
#print axioms Lemniscate22.polynomial_sheet_target_index_integral

#print axioms Lemniscate22.polynomial_sheet_inside_index_normalize
