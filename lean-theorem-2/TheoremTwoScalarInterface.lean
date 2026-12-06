import MergerScalarMinimum
import DefinedLensClock
namespace Lemniscate22
open Set Real

/-- The exact, independently checked scalar certificate interface. -/
def LemniscateProp15 : Prop :=
  ∀ {t m : ℝ}, 0<t → 0<m → m≤1/2 → 1<widthA t m+widthB t m →
    (bound22:ℝ)<2*Real.exp t → mergerQ22 definedY t m≤(Real.exp t)^2 →
    (bound22:ℝ)<Real.exp t*((2-Real.sqrt (3/4))+
      Real.sqrt ((Real.log 7/2)*(1-mergerQ22 definedY t m/(Real.exp t)^2))) → False

/-- Final scalar contradiction for the last-merger proof. The inputs are
the two side cover costs, the area estimate for any admissible split,
and the exterior-radius bound expressed through the actual area. -/
theorem theorem_two_scalar_interface (verified : LemniscateProp15) {t m u v A : ℝ}
    (ht : 0<t) (hm : 0<m) (hm₂ : m≤1/2)
    (hu : u ≤ widthA t m) (hv : v ≤ widthB t m) (hC : 1 < u+v)
    (hArea : ∀ x, 0<x → x<1 → x<u → 1-x<v →
      (bound22:ℝ)^2*branchCost (definedY (t/m)) (definedY (t/(1-m))) x ≤ A)
    (hPolya : A ≤ (Real.exp t)^2)
    (hRad₂ : (bound22:ℝ)<2*Real.exp t)
    (hRad : (bound22:ℝ)<Real.exp t*((2-Real.sqrt (3/4))+
      Real.sqrt ((Real.log 7/2)*(1-A/(Real.exp t)^2)))) : False := by
  let x := (1-v+u)/2
  have hm₁ : 0<1-m := by linarith
  have haq : widthA t m < 1 := by
    simpa only [widthA, Real.exp_zero] using
      (Real.exp_lt_exp.mpr (neg_lt_zero.mpr (mul_pos ht (div_pos hm₁ hm))))
  have hbq : widthB t m < 1 := by
    simpa only [widthB, Real.exp_zero] using
      (Real.exp_lt_exp.mpr (neg_lt_zero.mpr (mul_pos ht (div_pos hm hm₁))))
  have hp : 0<x := by dsimp [x]; linarith [hv.trans_lt hbq]
  have hq : x<1 := by dsimp [x]; linarith [hu.trans_lt haq]
  have hxU : x<u := by dsimp [x]; linarith
  have hxV : 1-x<v := by dsimp [x]; linarith
  have hspan : 1<widthA t m+widthB t m := by linarith
  have hL : 1-widthB t m≤x := by dsimp [x]; linarith
  have hR : x≤widthA t m := hxU.le.trans hu
  have hnon (y : ℝ) : 0≤definedY y := by
    unfold definedY
    split_ifs
    · positivity
    · exact le_csSup (lensByTime_bdd _) (mem_insert 0 _)
  have H : mergerQ22 definedY t m ≤ A :=
    (mergerQ22_minimum definedY (hnon _) (hnon _) hL hR).trans (hArea x hp hq hxU hxV)
  have hw : 0 ≤ Real.log 7/2 := div_nonneg (Real.log_nonneg (by norm_num)) (by norm_num)
  have HQ : (Real.log 7/2)*(1-A/(Real.exp t)^2) ≤
      (Real.log 7/2)*(1-mergerQ22 definedY t m/(Real.exp t)^2) := by
    gcongr
  apply verified ht hm hm₂ hspan hRad₂ (H.trans hPolya)
  exact hRad.trans_le (mul_le_mul_of_nonneg_left
    (add_le_add_right (Real.sqrt_le_sqrt HQ) _) (Real.exp_pos _).le)

end Lemniscate22
#print axioms Lemniscate22.theorem_two_scalar_interface
