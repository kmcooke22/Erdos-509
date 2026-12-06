import ExteriorPowerModes
import ExteriorPhaseDerivative
import ExteriorTwoSidedFourier
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
open scoped Topology

namespace Lemniscate22
open Set Metric Complex Filter Bornology
open scoped Topology ComplexConjugate
open Uniformization

/-- Fourier energy of the logarithmic test contour. The positive energy
comes from the explicit log series and the negative energy from the
normalized divided-difference logarithm. -/
theorem exterior_log_fourier_area {L : ℂ → ℂ} (hLd : DifferentiableOn ℂ L (ball 0 1))
    (hL0 : L 0 = 0) (b : ℕ → ℂ)
    (hB : ∀ u∈ball (0:ℂ) 1, HasSum (fun n => b n*u^n) (L u))
    {s : ℝ} (hs : 1<s) {z : ℂ} (hz : s<‖z‖)
    {Q V : ℝ → ℂ}
    (hQ : ∀ θ, Q θ = L (circleMap 0 s θ)⁻¹ + Complex.log (1 - circleMap 0 s θ/z))
    (hV : ∀ θ, HasDerivAt Q (V θ) θ) (hVc : Continuous V) :
    let r := ‖z⁻¹‖
    let E := ∑' n : ℕ, (n+1:ℕ)*‖b (n+1)‖^2*((s^2)⁻¹)^(n+1)
    HasSum (fun n : ℕ => (n+1:ℕ)*‖b (n+1)‖^2*((s^2)⁻¹)^(n+1)) E ∧
    (∫ θ in (0:ℝ)..2*Real.pi, conj (Q θ)*V θ) =
      (2*(Real.pi:ℂ)*I)*(((-Real.log (1-(s*r)^2)-E : ℝ)):ℂ) := by
  intro r E
  have hs₀ := zero_lt_one.trans hs
  have hz₀ := hs₀.trans hz
  let ap := (s:ℂ)/z
  let am := (s:ℂ)⁻¹
  have hapos : ‖ap‖ = s*r := by
    change ‖(s:ℂ)/z‖ = s*‖z⁻¹‖
    rw [norm_div, norm_inv,Complex.norm_of_nonneg hs₀.le,div_eq_mul_inv]
  have haneg : ‖am‖ = s⁻¹ := by
    simp [am,norm_inv,abs_of_nonneg hs₀.le]
  have hapos₀ : 0≤s*r := mul_nonneg hs₀.le (norm_nonneg _)
  have hapos₁ : ‖ap‖<1 := by
    change ‖(s:ℂ)/z‖ < 1
    rw [norm_div,Complex.norm_of_nonneg hs₀.le]
    exact (div_lt_one hz₀).mpr hz
  have haneg₁ : ‖am‖<1 := by rw [haneg]; exact inv_lt_one_of_one_lt₀ hs
  let H (u : ℂ) := Complex.log (1-u)
  let d (n : ℕ) : ℂ := -((n:ℂ)⁻¹)
  have hlog (u : ℂ) (hu : u∈ball (0:ℂ) 1) :
      HasSum (fun n => d n*u^n) (H u) := by
    have S := (Complex.hasSum_taylorSeries_neg_log (mem_ball_zero_iff.mp hu)).neg
    simpa only [d,H,neg_neg,div_eq_mul_inv,neg_mul,mul_neg,mul_comm] using S
  let p (n : ℕ) := d (n+1)*ap^(n+1)
  let m (n : ℕ) := b (n+1)*am^(n+1)
  have hps : Summable (fun n => ‖p n‖) := by
    have T := coeff_summable hlog 0 (norm_nonneg ap) hapos₁
    have T' := (summable_nat_add_iff 1).mpr T
    simpa [p,norm_mul,norm_pow] using T'
  have hms : Summable (fun n => ‖m n‖) := by
    have T := coeff_summable hB 0 (norm_nonneg am) haneg₁
    have T' := (summable_nat_add_iff 1).mpr T
    simpa [m,norm_mul,norm_pow] using T'
  have hpd : Summable (fun n : ℕ => (n+1:ℕ)*‖p n‖) := by
    have T := (summable_nat_add_iff 1).mpr (coeff_summable hlog 1 (norm_nonneg ap) hapos₁)
    simpa [p,norm_mul,norm_pow,mul_assoc] using T
  have hmd : Summable (fun n : ℕ => (n+1:ℕ)*‖m n‖) := by
    have T := (summable_nat_add_iff 1).mpr (coeff_summable hB 1 (norm_nonneg am) haneg₁)
    simpa [m,norm_mul,norm_pow,mul_assoc] using T
  have he (n : ℕ) : (n+1:ℕ)*‖m n‖^2 = (n+1:ℕ)*‖b (n+1)‖^2*((s^2)⁻¹)^(n+1) := by
    dsimp [m]
    rw [norm_mul,norm_pow,haneg,mul_pow,← inv_pow,← pow_mul,← pow_mul]
    rw [Nat.mul_comm 2 (n+1)]
    ring
  have heS : Summable (fun n : ℕ => (n+1:ℕ)*‖b (n+1)‖^2*((s^2)⁻¹)^(n+1)) := by
    have hlt : (s^2)⁻¹<1 := inv_lt_one_of_one_lt₀ (one_lt_pow₀ hs (by decide))
    simpa using (summable_nat_add_iff 1).mpr
      (coeff_sq_summable hB 1 (inv_nonneg.mpr (sq_nonneg s)) hlt)
  have hMe : HasSum (fun n : ℕ => (n+1:ℕ)*‖m n‖^2) E := by
    simpa only [he] using heS.hasSum
  have hrbound : (s*r)^2<1 :=
    (sq_lt_sq₀ hapos₀ zero_le_one).mpr (hapos ▸ hapos₁) |>.trans_eq (one_pow 2)
  have hPe : HasSum (fun n : ℕ => (n+1:ℕ)*‖p n‖^2) (-Real.log (1-(s*r)^2)) := by
    have hTerm (n : ℕ) : (n+1:ℕ)*‖p n‖^2 = ((s*r)^2)^(n+1)/(n+1:ℕ) := by
      dsimp [p,d]
      simp only [norm_mul,norm_neg,norm_inv,norm_pow,hapos,Complex.norm_natCast]
      push_cast
      simp only [mul_pow,← pow_mul]
      rw [Nat.mul_comm (n+1) 2]
      have h : (n:ℝ)+1 ≠ 0 := by positivity
      field_simp [h]
    simp_rw [hTerm]
    simpa only [Nat.cast_add,Nat.cast_one] using
      Real.hasSum_pow_div_log_of_abs_lt_one (by rwa [abs_of_nonneg (sq_nonneg _)]: |(s*r)^2|<1)
  have hp0 : d 0=0 := by simp [d]
  have hm0 : b 0=0 := by
    have h := hB 0 (mem_ball_self zero_lt_one)
    have h0 : HasSum (fun n : ℕ => b n*(0:ℂ)^n) (b 0) := by
      have he : (fun n : ℕ => b n*(0:ℂ)^n) = fun n => if n=0 then b 0 else 0 := by
        funext n
        by_cases hn : n=0 <;> simp [hn,zero_pow]
      rw [he]
      exact hasSum_ite_eq _ _ _
    exact (h0.unique h).trans hL0
  have hWp (θ : ℝ) : ap*exteriorPhase 1 θ = circleMap 0 s θ/z := by
    simp [ap,exteriorPhase,circleMap,div_eq_mul_inv,mul_assoc,mul_comm,mul_left_comm]
  have hWm (θ : ℝ) : am*exteriorPhase (-1) θ = (circleMap 0 s θ)⁻¹ := by
    simp [am,exteriorPhase,circleMap,Complex.exp_neg,mul_assoc,mul_comm,mul_left_comm]
  have hQM (θ : ℝ) : ∃ Qpos Qneg : ℂ,
      HasSum (fun n : ℕ => p n*exteriorPhase ((n:ℤ)+1) θ) Qpos ∧
      HasSum (fun n : ℕ => m n*exteriorPhase (-((n:ℤ)+1)) θ) Qneg ∧ Q θ=Qpos+Qneg := by
    have hθp := (exterior_power_modes d hlog hapos₁ 1 θ).1
    have hθm := (exterior_power_modes b hB haneg₁ (-1) θ).1
    have hθp' := (hasSum_nat_add_iff' 1).mpr hθp
    have hθm' := (hasSum_nat_add_iff' 1).mpr hθm
    refine ⟨H (ap*exteriorPhase 1 θ),L (am*exteriorPhase (-1) θ),?_,?_,?_⟩
    · simpa only [Int.natCast_add,Int.natCast_one,mul_one,Finset.sum_range_one,Nat.cast_zero,
        pow_zero,hp0,zero_mul,sub_zero,p] using hθp'
    · simpa only [Int.natCast_add,Int.natCast_one,mul_neg_one,Finset.sum_range_one,Nat.cast_zero,
        pow_zero,hm0,zero_mul,sub_zero,m] using hθm'
    · rw [hQ,hWp,hWm]
      exact add_comm _ _
  have hDM (θ : ℝ) : ∃ Vpos Vneg : ℂ,
      HasSum (fun n : ℕ => ((n:ℂ)+1)*I*p n*exteriorPhase ((n:ℤ)+1) θ) Vpos ∧
      HasSum (fun n : ℕ => (-((n:ℂ)+1))*I*m n*exteriorPhase (-((n:ℤ)+1)) θ) Vneg ∧
      V θ=Vpos+Vneg := by
    let u := ap*exteriorPhase 1 θ
    let v := am*exteriorPhase (-1) θ
    have hθp := (hasSum_nat_add_iff' 1).mpr ((exterior_power_modes d hlog hapos₁ 1 θ).2)
    have hθm := (hasSum_nat_add_iff' 1).mpr ((exterior_power_modes b hB haneg₁ (-1) θ).2)
    refine ⟨I*u*deriv H u,-I*v*deriv L v,?_,?_,?_⟩
    · simpa [u,p,mul_assoc,Nat.cast_add,Int.natCast_add] using hθp
    · simpa [v,m,mul_assoc,Nat.cast_add,Int.natCast_add] using hθm
    · have hw (k : ℤ) (a : ℂ) : HasDerivAt (fun θ => a*exteriorPhase k θ)
          ((k:ℂ)*I*(a*exteriorPhase k θ)) θ := exterior_power_phase_derivative a k θ
      have hdH : DifferentiableAt ℂ H u := by
        have hu : ‖u‖<1 := by simpa [u,norm_mul,exterior_phase_norm] using hapos₁
        exact (Complex.differentiableAt_log (by
          rw [sub_eq_add_neg]
          exact mem_slitPlane_of_norm_lt_one (by simpa only [norm_neg] using hu))).comp u ((differentiableAt_const (1:ℂ)).sub differentiableAt_id)
      have hdL : DifferentiableAt ℂ L v := hLd.differentiableAt
        (isOpen_ball.mem_nhds (mem_ball_zero_iff.mpr (by simpa [v,norm_mul,exterior_phase_norm] using haneg₁)))
      have HP := (hdH.hasDerivAt.hasFDerivAt.restrictScalars ℝ).comp_hasDerivAt θ (hw 1 ap)
      have HM := (hdL.hasDerivAt.hasFDerivAt.restrictScalars ℝ).comp_hasDerivAt θ (hw (-1) am)
      have Hpos : HasDerivAt (fun t => H (ap*exteriorPhase 1 t)) (I*u*deriv H u) θ := by
        simpa [u,Function.comp_def,smul_eq_mul,mul_assoc,mul_comm,mul_left_comm] using HP
      have Hneg : HasDerivAt (fun t => L (am*exteriorPhase (-1) t)) (-I*v*deriv L v) θ := by
        simpa [v,Function.comp_def,smul_eq_mul,mul_assoc,mul_comm,mul_left_comm] using HM
      have he : (fun t => L (am*exteriorPhase (-1) t) + H (ap*exteriorPhase 1 t)) = Q := by
        funext t
        rw [hWm,hWp,hQ]
      have HQ := (Hneg.add Hpos).congr_of_eventuallyEq (Filter.Eventually.of_forall
        (fun t => congrFun he t |>.symm))
      simpa only [add_comm] using (hV θ).unique HQ
  exact ⟨heS.hasSum, exterior_two_sided_fourier_area p m Q V hVc hps hms hpd hmd hPe hMe hQM hDM⟩

end Lemniscate22
#print axioms Lemniscate22.exterior_log_fourier_area
