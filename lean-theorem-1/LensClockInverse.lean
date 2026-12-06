import DefinedLensClock
import ClockStrictMono
import Mathlib.MeasureTheory.Integral.DominatedConvergence
namespace Lemniscate22
noncomputable section
open Set MeasureTheory

theorem angular_half_pi_sq : (Real.pi/2)^2≤5/2 := by
  have P := Real.pi_pos
  have Q := cert_pi_upper
  nlinarith [mul_nonneg P.le (sub_nonneg.mpr Q.le)]

theorem angular_clock_strict_mono :
    StrictMonoOn angularClock (Icc 0 (Real.pi/2)) := by
  intro x hx y hy hxy
  exact angular_clock_strict_of_sq hx.1 hxy
    ((((sq_le_sq₀ hy.1 (by positivity [Real.pi_pos])).2 hy.2)).trans angular_half_pi_sq)

theorem angular_clock_continuous :
    ContinuousOn angularClock (Icc 0 (Real.pi/2)) := by
  have p : 0≤Real.pi/2 := by positivity [Real.pi_pos]
  have H := angular_integrable p angular_half_pi_sq
  have C := intervalIntegral.continuousOn_primitive_interval' H (left_mem_uIcc (a:=(0:ℝ)) (b:=Real.pi/2))
  rw [uIcc_of_le p] at C
  exact continuousOn_const.mul C

theorem definedY_of_angle {θ : ℝ} (h0 : 0≤θ) (hπ : θ≤Real.pi/2) :
    definedY (angularClock θ)=lensAreaRatio θ := by
  have m : θ ∈ Icc 0 (Real.pi/2) := ⟨h0,hπ⟩
  unfold definedY
  split_ifs with h
  · have E : θ=Real.pi/2 := by
      by_contra! n
      have p := lt_of_le_of_ne hπ n
      exact (not_lt_of_ge h)
        (angular_clock_strict_mono m (right_mem_Icc.mpr (by positivity [Real.pi_pos])) p)
    subst θ
    rw [lensAreaRatio_pi_half]
    simp [saturationTime]
  · apply le_antisymm
    · apply csSup_le (lensByTime_nonempty _)
      intro z hz
      rcases hz with hz | ⟨v,hv0,hvπ,hC,rfl⟩
      · subst z
        exact lens_area_ratio_nonnegative h0
      · have le : v≤θ := by
          by_contra! hn
          exact (not_lt_of_ge hC) (angular_clock_strict_mono m ⟨hv0,hvπ⟩ hn)
        exact lens_area_ratio_mono hv0 le hπ
    · exact le_csSup (lensByTime_bdd _) (Or.inr ⟨θ,h0,hπ,le_rfl,rfl⟩)

end
end Lemniscate22
#print axioms Lemniscate22.definedY_of_angle
