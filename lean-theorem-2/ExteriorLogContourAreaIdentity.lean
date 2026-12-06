import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul

namespace Lemniscate22
open Complex intervalIntegral
open scoped ComplexConjugate

/-- The signed area of a closed logarithmic contour is the radial
log-weighted winding integral. The two constant/total derivative
terms cancel exactly. -/
theorem exterior_log_contour_area_identity {Q V γ : ℝ → ℂ} {a b : ℝ} {c : ℂ}
    (hc : c ≠ 0) (hγ : Continuous γ) (hγ₀ : ∀ t, γ t ≠ 0)
    (hQ : ∀ t, HasDerivAt Q (V t) t) (hV : Continuous V)
    (hExp : ∀ t, Complex.exp (Q t) = γ t/c) (hClose : Q a=Q b) :
    (∫ t in a..b, conj (Q t) * V t) =
      2 * (∫ t in a..b, V t * (Real.log ‖γ t‖:ℂ)) := by
  have hQc : Continuous Q := continuous_iff_continuousAt.mpr (fun t => (hQ t).continuousAt)
  have hS : (∫ t in a..b, V t) = 0 := by
    rw [integral_eq_sub_of_hasDerivAt (fun t _ => hQ t) (hV.intervalIntegrable a b),hClose,sub_self]
  have hQint : (∫ t in a..b, Q t * V t) = 0 := by
    have hD (t : ℝ) : HasDerivAt (fun t => (Q t)^2/2) (Q t*V t) t := by
      convert ((hQ t).pow 2).const_mul (1/2:ℂ) using 1 <;>
        first | rfl | (funext x; simp only [Pi.pow_apply]; ring) | ring
    rw [integral_eq_sub_of_hasDerivAt (fun t _ => hD t)
      ((hQc.mul hV).intervalIntegrable a b),hClose,sub_self]
  have hRe (t : ℝ) : Q t + conj (Q t) =
      2 * ((Real.log ‖γ t‖ - Real.log ‖c‖:ℝ):ℂ) := by
    have he := congrArg (fun z : ℂ => Real.log ‖z‖) (hExp t)
    simp only [Complex.norm_exp,Real.log_exp,norm_div] at he
    rw [Real.log_div (norm_ne_zero_iff.mpr (hγ₀ t)) (norm_ne_zero_iff.mpr hc)] at he
    rw [Complex.add_conj,he,Complex.ofReal_mul,Complex.ofReal_ofNat]
  have hLog : Continuous (fun t => (Real.log ‖γ t‖:ℂ)) :=
    continuous_ofReal.comp (hγ.norm.log (fun x => norm_ne_zero_iff.mpr (hγ₀ x)))
  have hVLog : Continuous (fun t => V t * (Real.log ‖γ t‖:ℂ)) := hV.mul hLog
  have hVconst : Continuous (fun t => V t * (Real.log ‖c‖:ℂ)) := hV.mul_const _
  have hQV : Continuous (fun t => Q t * V t) := hQc.mul hV
  have hconjV : Continuous (fun t => conj (Q t) * V t) :=
    (Complex.continuous_conj.comp hQc).mul hV
  have H : (∫ t in a..b, (Q t+conj (Q t))*V t) =
      2 * (∫ t in a..b, V t * (Real.log ‖γ t‖:ℂ)) := by
    have he (t : ℝ) : (Q t+conj (Q t))*V t =
        2*(V t*(Real.log ‖γ t‖:ℂ)-V t*(Real.log ‖c‖:ℂ)) := by
      rw [hRe,Complex.ofReal_sub]
      ring
    simp_rw [he]
    rw [intervalIntegral.integral_const_mul,
      intervalIntegral.integral_sub (hVLog.intervalIntegrable a b)
        (hVconst.intervalIntegrable a b),intervalIntegral.integral_mul_const,hS,zero_mul,sub_zero]
  simp_rw [add_mul] at H
  rw [intervalIntegral.integral_add (hQV.intervalIntegrable a b)
    (hconjV.intervalIntegrable a b),hQint,zero_add] at H
  exact H

end Lemniscate22
#print axioms Lemniscate22.exterior_log_contour_area_identity
