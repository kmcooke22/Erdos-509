import ExteriorCollarPath
import Mathlib.Analysis.Calculus.FDeriv.Norm
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Calculus.Deriv.Inv

namespace Lemniscate22
open Set Metric Filter
open scoped Topology

/-- The exterior derivative lower bound gives a collar of Euclidean
thickness s + s⁻¹ - 2. Only the continuous radius coordinate must
extend to the original body. -/
theorem exterior_collar_padding {r : ℂ → ℝ} (hr : Continuous r) {G : ℂ → ℂ}
    (hG : ∀ z, 1 < r z → ‖G z‖ = r z)
    (hD : ∀ z, 1 < r z →
      DifferentiableAt ℝ G z ∧ (1-(r z)⁻¹^2)*‖fderiv ℝ G z‖ ≤ 1)
    {x y : ℂ} {s : ℝ} (hx : r x ≤ 1) (hs : 1 < s)
    (hd : dist y x < s+s⁻¹-2) : r y ≤ s := by
  by_contra! hy
  let P (t : ℝ) : ℂ := x + t • (y-x)
  let R (t : ℝ) := max 1 (r (P t))
  let U (t : ℝ) := R t+(R t)⁻¹-2
  have hP : Continuous P := continuous_const.add (continuous_id.smul continuous_const)
  have hR : Continuous R := continuous_const.max (hr.comp hP)
  have hR₁ (t : ℝ) : 1 ≤ R t := le_max_left _ _
  have hR₀ (t : ℝ) : 0 < R t := zero_lt_one.trans_le (hR₁ t)
  have hU : Continuous U := (hR.add (hR.inv₀ fun t => (hR₀ t).ne')).sub continuous_const
  have hP₀ : P 0 = x := by simp [P]
  have hP₁ : P 1 = y := by simp [P]
  have hU₀ : U 0 ≤ 0 := by norm_num [U,R,hP₀,max_eq_left hx]
  have hUy : U 1 = r y + (r y)⁻¹-2 := by simp [U,R,hP₁,max_eq_right (hs.trans hy).le]
  have hUs : s+s⁻¹-2 < U 1 := by
    rw [hUy]
    have hsp : 0 < s := zero_lt_one.trans hs
    have hyp : 0 < r y := hsp.trans hy
    have hh : 0 < (r y-s)*(1- (s*r y)⁻¹) :=
      mul_pos (sub_pos.mpr hy) (sub_pos.mpr (inv_lt_one_of_one_lt₀ (by nlinarith)))
    have he : r y + (r y)⁻¹ - 2 - (s+s⁻¹-2) = (r y-s)*(1- (s*r y)⁻¹) := by
      field_simp
      ring
    linarith
  have hDist : ‖y-x‖ < s+s⁻¹-2 := by simpa only [dist_eq_norm] using hd
  have hU₁ : 0 < U 1 := (norm_nonneg (y-x)).trans_lt (hDist.trans hUs)
  have hPder (t : ℝ) : HasDerivAt P (y-x) t := by
    have H := (hasDerivAt_const t x).add ((hasDerivAt_id t).smul_const (y-x))
    convert H using 1 <;> first | rfl | simp
  have hdU (t : ℝ) (_ : t ∈ Ioo (0:ℝ) 1) (ht : 0 < U t) :
      DifferentiableAt ℝ U t ∧ deriv U t ≤ ‖y-x‖ := by
    have hp : 1 < r (P t) := by
      by_contra! hn
      have : U t = 0 := by norm_num [U,R,max_eq_left hn]
      linarith
    let z := P t
    have hz : G z ≠ 0 := norm_ne_zero_iff.mp (by rw [hG z hp]; exact (zero_lt_one.trans hp).ne')
    have hnorm : DifferentiableAt ℝ (fun w : ℂ => ‖w‖) (G z) := by
      have H := (hasStrictFDerivAt_norm_sq (G z)).hasFDerivAt.sqrt (pow_ne_zero 2 (norm_ne_zero_iff.mpr hz))
      simpa only [Real.sqrt_sq (norm_nonneg _)] using H.differentiableAt
    let N := fderiv ℝ (fun w : ℂ => ‖w‖) (G z)
    let L := fderiv ℝ G z
    let V := y-x
    let a := N (L V)
    have ha : HasDerivAt (fun t : ℝ => ‖G (P t)‖) a t :=
      hnorm.hasFDerivAt.comp_hasDerivAt t ((hD z hp).1.hasFDerivAt.comp_hasDerivAt t (hPder t))
    have ha' : HasDerivAt R a t := by
      apply ha.congr_of_eventuallyEq
      filter_upwards [(isOpen_lt continuous_const (hr.comp hP)).mem_nhds hp] with u hu
      exact (max_eq_right hu.le).trans (hG (P u) hu).symm
    have hU' : HasDerivAt U ((1-(R t)⁻¹^2)*a) t := by
      convert (ha'.add (ha'.inv (hR₀ t).ne')).sub_const 2 using 1 <;> first | rfl | (field_simp [(hR₀ t).ne'] <;> ring)
    have hh : R t = r z := max_eq_right hp.le
    have hfactor : 0 ≤ 1-(R t)⁻¹^2 := by
      have H := inv_lt_one_of_one_lt₀ (hh ▸ hp)
      nlinarith [mul_nonneg (inv_nonneg.mpr (hR₀ t).le) (sub_nonneg.mpr H.le)]
    have hN : ‖N‖ = 1 := norm_fderiv_norm hnorm
    have haB : a ≤ ‖L‖ * ‖V‖ := calc
      _ ≤ ‖N (L V)‖ := by simpa [Real.norm_eq_abs] using le_abs_self a
      _ ≤ ‖N‖ * ‖L V‖ := ContinuousLinearMap.le_opNorm _ _
      _ ≤ ‖L‖ * ‖V‖ := by rw [hN,one_mul]; exact ContinuousLinearMap.le_opNorm _ _
    refine ⟨hU'.differentiableAt,?_⟩
    rw [hU'.deriv]
    calc
      _ ≤ (1-(R t)⁻¹^2)*(‖L‖*‖V‖) := mul_le_mul_of_nonneg_left haB hfactor
      _ ≤ ‖V‖ := by
        rw [← mul_assoc,hh]
        simpa using mul_le_mul_of_nonneg_right (hD z hp).2 (norm_nonneg V)
  have H := exterior_collar_path hU (norm_nonneg (y-x)) hU₀ hU₁ hdU
  exact (hDist.trans hUs).not_ge H

end Lemniscate22
#print axioms Lemniscate22.exterior_collar_padding
