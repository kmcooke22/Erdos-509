import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Mul

namespace Lemniscate22
open Complex Set MeasureTheory Filter
open scoped Topology ComplexConjugate BigOperators
set_option maxHeartbeats 1200000

noncomputable def exteriorPhase (n : ℤ) (θ : ℝ) : ℂ :=
  Complex.exp ((n:ℂ)*(θ:ℂ)*I)

theorem exterior_phase_norm (n : ℤ) (θ : ℝ) : ‖exteriorPhase n θ‖ = 1 := by
  simp [exteriorPhase,Complex.norm_exp,Complex.mul_re]

theorem exterior_phase_conj_mul (n k : ℤ) (θ : ℝ) :
    conj (exteriorPhase k θ) * exteriorPhase n θ = exteriorPhase (n-k) θ := by
  rw [exteriorPhase,exteriorPhase,exteriorPhase,← Complex.exp_conj,← Complex.exp_add]
  congr 1
  push_cast
  simp only [map_mul,Complex.conj_ofReal,Complex.conj_I,map_intCast]
  ring

theorem exterior_phase_integral (n : ℤ) :
    (∫ θ in (0:ℝ)..2*Real.pi, exteriorPhase n θ) =
      if n = 0 then 2*(Real.pi:ℂ) else 0 := by
  by_cases hn : n=0
  · subst n
    simp [exteriorPhase,intervalIntegral.integral_const,Complex.real_smul]
  have hz : (n:ℂ) * I ≠ 0 := mul_ne_zero (Int.cast_ne_zero.mpr hn) Complex.I_ne_zero
  have hd (θ : ℝ) : HasDerivAt (fun θ => exteriorPhase n θ / ((n:ℂ)*I))
      (exteriorPhase n θ) θ := by
    have hr : HasDerivAt (fun x : ℝ => (x:ℂ)) (1:ℂ) θ :=
      Complex.ofRealCLM.hasDerivAt
    have h := ((hr.const_mul (n:ℂ)).mul_const I).cexp
    have h' := h.mul_const (((n:ℂ)*I)⁻¹)
    have he : cexp ((n:ℂ)*(θ:ℂ)*I)*((n:ℂ)*1*I)*((n:ℂ)*I)⁻¹ =
        exteriorPhase n θ := by
      rw [mul_one,mul_assoc,mul_inv_cancel₀ hz,mul_one]
      rfl
    rw [he] at h'
    simpa only [exteriorPhase,div_eq_mul_inv] using h'
  have hp : Continuous (exteriorPhase n) := by unfold exteriorPhase; fun_prop
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun θ _ => hd θ)
    (hp.intervalIntegrable _ _),if_neg hn]
  have h0 : exteriorPhase n 0 = 1 := by simp [exteriorPhase]
  have h1 : exteriorPhase n (2*Real.pi) = 1 := by
    unfold exteriorPhase
    push_cast
    convert Complex.exp_int_mul_two_pi_mul_I n using 2 <;> ring
  rw [h0,h1,sub_self]

/-- A termwise interval integral for a uniformly absolutely convergent
series indexed by all integer frequencies. -/
theorem exterior_hasSum_interval_integral {ι : Type*} [Countable ι] {f : ι → ℝ → ℂ} {F : ℝ → ℂ}
    (b : ι → ℝ) (hb : Summable b) (hc : ∀ n, Continuous (f n))
    (hB : ∀ n t, t∈Icc (0:ℝ) (2*Real.pi) → ‖f n t‖ ≤ b n)
    (hF : ∀ t, HasSum (fun n => f n t) (F t)) :
    HasSum (fun n => ∫ t in (0:ℝ)..2*Real.pi, f n t) (∫ t in (0:ℝ)..2*Real.pi, F t) := by
  refine intervalIntegral.hasSum_integral_of_dominated_convergence (fun n _ => b n)
    (fun n => (hc n).aestronglyMeasurable) (fun n => ?_) ?_ ?_ ?_
  · filter_upwards with t ht
    rw [uIoc_of_le (by positivity : (0:ℝ)≤2*Real.pi)] at ht
    exact hB n t (Ioc_subset_Icc_self ht)
  · exact Filter.Eventually.of_forall fun _ _ => hb
  · exact intervalIntegrable_const
  · exact Filter.Eventually.of_forall fun t _ => hF t

/-- Parseval for a pairing of two absolutely convergent Fourier series.
Keeping the coefficients independent makes this reusable for derivatives. -/
theorem exterior_fourier_pairing {ι : Type*} [Countable ι] (freq : ι → ℤ)
    (hf : Function.Injective freq) (a b : ι → ℂ) (Q V : ℝ → ℂ)
    (ha : Summable (fun n => ‖a n‖)) (hb : Summable (fun n => ‖b n‖))
    (hV : Continuous V)
    (hQa : ∀ θ, HasSum (fun n => a n*exteriorPhase (freq n) θ) (Q θ))
    (hVb : ∀ θ, HasSum (fun n => b n*exteriorPhase (freq n) θ) (V θ)) :
    HasSum (fun n => 2*(Real.pi:ℂ)*conj (a n)*b n)
      (∫ θ in (0:ℝ)..2*Real.pi, conj (Q θ)*V θ) := by
  classical
  have hc (n : ι) : Continuous (exteriorPhase (freq n)) := by unfold exteriorPhase; fun_prop
  have H (k : ι) :
      (∫ θ in (0:ℝ)..2*Real.pi, conj (exteriorPhase (freq k) θ)*V θ) =
        2*(Real.pi:ℂ)*b k := by
    have hterm (n : ι) :
        (∫ θ in (0:ℝ)..2*Real.pi, conj (exteriorPhase (freq k) θ) *
          (b n*exteriorPhase (freq n) θ)) = if n=k then 2*(Real.pi:ℂ)*b k else 0 := by
      have he (θ : ℝ) : conj (exteriorPhase (freq k) θ) * (b n*exteriorPhase (freq n) θ) =
          b n * exteriorPhase (freq n-freq k) θ := by
        rw [← exterior_phase_conj_mul]
        ring
      simp_rw [he]
      rw [intervalIntegral.integral_const_mul,exterior_phase_integral]
      by_cases hn : n=k
      · subst n
        rw [sub_self,if_pos rfl,if_pos rfl]
        ring
      · rw [if_neg (sub_ne_zero.mpr (fun h => hn (hf h))),if_neg hn,mul_zero]
    have hS := exterior_hasSum_interval_integral (f := fun n θ => conj (exteriorPhase (freq k) θ)*
        (b n*exteriorPhase (freq n) θ)) (F := fun θ => conj (exteriorPhase (freq k) θ)*V θ)
      (fun n => ‖b n‖) hb
      (fun n => (Complex.continuous_conj.comp (hc k)).mul (continuous_const.mul (hc n)))
      (fun n θ _ => by simp [norm_mul,Complex.norm_conj,exterior_phase_norm])
      (fun θ => (hVb θ).mul_left _)
    simp_rw [hterm] at hS
    exact hS.unique (hasSum_ite_eq k (2*(Real.pi:ℂ)*b k) _)
  obtain ⟨M,hM⟩ := (isCompact_Icc (a := (0:ℝ)) (b := 2*Real.pi)).exists_bound_of_continuousOn
    hV.continuousOn
  have hOut := exterior_hasSum_interval_integral (f := fun n θ =>
      conj (a n*exteriorPhase (freq n) θ)*V θ)
    (F := fun θ => conj (Q θ)*V θ)
    (fun n => ‖a n‖*M) (ha.mul_right M)
    (fun n => (Complex.continuous_conj.comp (continuous_const.mul (hc n))).mul hV)
    (fun n θ hθ => by
      simp only [norm_mul,Complex.norm_conj,exterior_phase_norm,mul_one]
      exact mul_le_mul_of_nonneg_left (hM θ hθ) (norm_nonneg _))
    (fun θ => ((hQa θ).star).mul_right _)
  have hTerm (n : ι) : (∫ θ in (0:ℝ)..2*Real.pi, conj (a n*exteriorPhase (freq n) θ)*V θ) =
      2*(Real.pi:ℂ)*conj (a n)*b n := by
    simp only [map_mul,mul_assoc]
    rw [intervalIntegral.integral_const_mul,H]
    ring
  simpa only [hTerm] using hOut

end Lemniscate22
#print axioms Lemniscate22.exterior_fourier_pairing
