import ArithmeticSound
import Mathlib.Analysis.SpecialFunctions.Log.Basic

namespace Lemniscate22
noncomputable section

def widthA (t m : ℝ) : ℝ := Real.exp (-(t*((1-m)/m)))
def widthB (t m : ℝ) : ℝ := Real.exp (-(t*(m/(1-m))))

def BoxData (Y : ℝ → ℝ) (baseUp gainUp : ℚ) (b : Rectangle) (w : Bounds) : Prop :=
  0 ≤ (b.tLo : ℝ) ∧ 0 < (b.mLo : ℝ) ∧ (b.mHi : ℝ) < 1 ∧
  Real.exp (b.tHi : ℝ) ≤ w.cUp ∧
  widthA (b.tLo : ℝ) (b.mHi : ℝ) ≤ w.aUp ∧
  widthB (b.tLo : ℝ) (b.mLo : ℝ) ≤ w.bUp ∧
  (w.uLo : ℝ) ≤ Y ((b.tLo : ℝ)/(b.mHi : ℝ)) ∧
  (w.vLo : ℝ) ≤ Y ((b.tLo : ℝ)/(1-(b.mLo : ℝ))) ∧
  2-Real.sqrt (3/4) ≤ (baseUp : ℝ) ∧ Real.log 7/2 ≤ (gainUp : ℝ)

theorem boxData_encloses (Y : ℝ → ℝ) (mono : Monotone Y)
    {baseUp gainUp : ℚ} {b : Rectangle} {w : Bounds} {t m : ℝ}
    (h : BoxData Y baseUp gainUp b w) (inBox : b.Contains t m) :
    Encloses baseUp gainUp w (Real.exp t) (widthA t m) (widthB t m)
      (Y (t/m)) (Y (t/(1-m))) (2-Real.sqrt (3/4)) (Real.log 7/2) := by
  obtain ⟨ht0,hm0,hm1,hc,ha,hb,hu,hv,hbase,hgain⟩ := h
  obtain ⟨ht,ht',hm,hm'⟩ := inBox
  have mp : 0 < m := hm0.trans_le hm
  have mt : m < 1 := hm'.trans_lt hm1
  have mH : 0 < (b.mHi : ℝ) := mp.trans_le hm'
  have mL : (b.mLo : ℝ) < 1 := hm.trans_lt mt
  have ma : (1-(b.mHi : ℝ))/(b.mHi : ℝ) ≤ (1-m)/m := by
    apply (div_le_div_iff₀ mH mp).2
    nlinarith only [hm']
  have mb : (b.mLo : ℝ)/(1-(b.mLo : ℝ)) ≤ m/(1-m) := by
    apply (div_le_div_iff₀ (sub_pos.mpr mL) (sub_pos.mpr mt)).2
    nlinarith only [hm]
  have wa : widthA t m ≤ widthA (b.tLo : ℝ) (b.mHi : ℝ) := by
    apply Real.exp_le_exp.mpr
    exact neg_le_neg (mul_le_mul ht ma (div_nonneg (by linarith) mH.le) (ht0.trans ht))
  have wb : widthB t m ≤ widthB (b.tLo : ℝ) (b.mLo : ℝ) := by
    apply Real.exp_le_exp.mpr
    exact neg_le_neg (mul_le_mul ht mb
      (div_nonneg hm0.le (sub_pos.mpr mL).le) (ht0.trans ht))
  have tu : (b.tLo : ℝ)/(b.mHi : ℝ) ≤ t/m :=
    (div_le_div_of_nonneg_left ht0 mp hm').trans (div_le_div_of_nonneg_right ht mp.le)
  have tv : (b.tLo : ℝ)/(1-(b.mLo : ℝ)) ≤ t/(1-m) :=
    (div_le_div_of_nonneg_left ht0 (sub_pos.mpr mt) (sub_le_sub_left hm 1)).trans
      (div_le_div_of_nonneg_right ht (sub_pos.mpr mt).le)
  exact ⟨Real.exp_pos _,(Real.exp_le_exp.mpr ht').trans hc,wa.trans ha,wb.trans hb,
    hu.trans (mono tu),hv.trans (mono tv),hbase,
    div_nonneg (Real.log_nonneg (by norm_num)) (by norm_num),hgain⟩

end
end Lemniscate22
#print axioms Lemniscate22.boxData_encloses
