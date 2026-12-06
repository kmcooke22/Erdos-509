import OuterDomain
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
namespace Lemniscate22
noncomputable section
open Set Filter
open scoped Topology

private def logDiff (x : ℝ) := (1-x)*Real.log (1-x)-x*Real.log x
private def logProd (x : ℝ) := Real.log x * Real.log (1-x)

private theorem logDiff_hasDeriv {x : ℝ} (hx : 0<x) (h1 : x<1) :
    HasDerivAt logDiff (-Real.log (1-x)-Real.log x-2) x := by
  have hh : HasDerivAt (fun t : ℝ => 1-t) (-1) x := by
    simpa only [Pi.sub_def,id_eq,zero_sub] using (hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id x)
  have D := ((Real.hasDerivAt_mul_log (sub_ne_zero.mpr h1.ne')).comp x hh).sub
    (Real.hasDerivAt_mul_log hx.ne')
  convert D using 1 <;> first | rfl | ring

private theorem logDiff_second {x : ℝ} (hx : 0<x) (h1 : x<1) :
    deriv (deriv logDiff) x = 1/(1-x)-1/x := by
  have e : deriv logDiff =ᶠ[𝓝 x] (fun t => -Real.log (1-t)-Real.log t-2) := by
    filter_upwards [Ioo_mem_nhds hx h1] with t ht
    exact (logDiff_hasDeriv ht.1 ht.2).deriv
  rw [e.deriv_eq]
  have hh : HasDerivAt (fun t : ℝ => 1-t) (-1) x := by
    simpa only [Pi.sub_def,id_eq,zero_sub] using (hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id x)
  have D := (((Real.hasDerivAt_log (sub_ne_zero.mpr h1.ne')).comp x hh).neg.sub
    (Real.hasDerivAt_log hx.ne')).sub_const 2
  convert D.deriv using 1 <;> simp [Function.comp_def,div_eq_mul_inv]

private theorem logDiff_nonneg {x : ℝ} (hx : 0<x) (h2 : x<1/2) : 0≤logDiff x := by
  have cp : Continuous logDiff := by
    unfold logDiff
    exact (Real.continuous_mul_log.comp (continuous_const.sub continuous_id)).sub Real.continuous_mul_log
  have C : StrictConcaveOn ℝ (Icc (0:ℝ) (1/2)) logDiff := by
    refine strictConcaveOn_of_deriv2_neg (convex_Icc _ _) cp.continuousOn ?_
    rw [interior_Icc]
    intro t ht
    change deriv (deriv logDiff) t < 0
    rw [logDiff_second ht.1 (by linarith [ht.2])]
    apply sub_neg.mpr
    exact (one_div_lt_one_div_of_lt (by linarith [ht.1] : 0<t) (by linarith [ht.2] : t<1-t))
  have H : (1-2*x) • logDiff 0 + (2*x) • logDiff (1/2) <
      logDiff ((1-2*x) • (0:ℝ) + (2*x) • (1/2:ℝ)) := by
    exact C.2 (by norm_num : (0:ℝ) ∈ Icc (0:ℝ) (1/2)) (by norm_num : (1/2:ℝ) ∈ Icc (0:ℝ) (1/2))
      (by norm_num) (by linarith) (by positivity) (by ring)
  have e : (1-2*x) • (0:ℝ) + (2*x) • ((1:ℝ)/2) = x := by
    simp only [smul_eq_mul]
    ring
  rw [e] at H
  have e₀ : logDiff (0:ℝ) = 0 := by simp [logDiff]
  have e₁ : logDiff ((1:ℝ)/2)=0 := by norm_num [logDiff]
  rw [e₀,e₁] at H
  simpa only [smul_zero,zero_add] using H.le

private theorem logProd_left {x : ℝ} (hx : 0<x) (h2 : x≤1/2) :
    logProd x≤(Real.log 2)^2 := by
  have D (z : ℝ) (hz : z∈Icc x (1/2)) :
      HasDerivAt logProd (logDiff z/(z*(1-z))) z := by
    have p : 0<z := hx.trans_le hz.1
    have q : z<1 := by linarith [hz.2]
    have hh : HasDerivAt (fun t : ℝ => 1-t) (-1) z := by
      simpa only [Pi.sub_def,id_eq,zero_sub] using (hasDerivAt_const z (1:ℝ)).sub (hasDerivAt_id z)
    have H := (Real.hasDerivAt_log p.ne').mul
      ((Real.hasDerivAt_log (sub_ne_zero.mpr q.ne')).comp z hh)
    convert H using 1 <;> try rfl <;> simp only [logProd,logDiff,Function.comp_def]
    field_simp [p.ne', sub_ne_zero.mpr q.ne']
    simp [logDiff,Function.comp_def]
    ring
  have MON : MonotoneOn logProd (Icc x (1/2)) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
    · exact fun z hz => (D z hz).continuousAt.continuousWithinAt
    · exact fun z hz => (D z (interior_subset hz)).differentiableAt.differentiableWithinAt
    · intro z hz
      have h := interior_subset hz
      rw [(D z h).deriv, interior_Icc] at *
      exact div_nonneg (logDiff_nonneg (hx.trans_le h.1) hz.2)
        (mul_nonneg (hx.le.trans h.1) (by linarith [h.2]))
  have H := MON (left_mem_Icc.mpr h2) (right_mem_Icc.mpr h2) h2
  have E : logProd (1/2)=(Real.log 2)^2 := by
    rw [logProd,show (1:ℝ)-1/2=1/2 by norm_num,Real.log_div (by norm_num) (by norm_num),Real.log_one]
    ring
  exact H.trans_eq E

theorem log_product_upper {x : ℝ} (hx : 0<x) (h1 : x<1) :
    logProd x≤(Real.log 2)^2 := by
  by_cases h : x≤1/2
  · exact logProd_left hx h
  · have H := logProd_left (x:=1-x) (by linarith) (by linarith)
    unfold logProd at *
    rwa [show (1:ℝ)-(1-x)=x by ring,mul_comm] at H

theorem merger_time_upper {t m : ℝ} (ht : 0<t) (hm : 0<m) (h1 : m<1)
    (hs : 1<widthA t m+widthB t m) : t<Real.log 2 := by
  let a := widthA t m
  let b := widthB t m
  have hA : 0 < (1-m)/m := div_pos (by linarith) hm
  have hB : 0 < m/(1-m) := div_pos hm (by linarith)
  have p : 0<a := Real.exp_pos _
  have q : a<1 := Real.exp_lt_one_iff.mpr (neg_neg_of_pos (mul_pos ht hA))
  have r : 0<b := Real.exp_pos _
  have s : b<1 := Real.exp_lt_one_iff.mpr (neg_neg_of_pos (mul_pos ht hB))
  have labs : Real.log a * Real.log b = t^2 := by
    dsimp [a,b,widthA,widthB]
    rw [Real.log_exp,Real.log_exp]
    field_simp [hm.ne',sub_ne_zero.mpr h1.ne']
  have H : 1-a<b := by change 1<a+b at hs; linarith
  have LL := Real.strictMonoOn_log (sub_pos.mpr q) r H
  have LA := Real.log_neg p q
  have U := mul_lt_mul_of_neg_left LL LA
  rw [labs] at U
  have UU := U.trans_le (log_product_upper p q)
  exact (sq_lt_sq₀ ht.le (Real.log_pos (by norm_num)).le).1 UU

end
end Lemniscate22
#print axioms Lemniscate22.merger_time_upper
