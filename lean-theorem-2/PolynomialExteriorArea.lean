import ExteriorExactArea
import Uniformization.Complex.AreaTheorem
import Mathlib.Topology.Algebra.InfiniteSum.Real
import PolynomialExteriorRadiusTransfer
import Mathlib.Analysis.Complex.TaylorSeries

namespace Lemniscate22
open Set Metric MeasureTheory Complex Filter Polynomial Bornology
open scoped Topology Polynomial

/-- The normalized polynomial exterior map has a single coefficient family
whose exact area identity holds for every regular outer collar. -/
theorem polynomial_exterior_area {P : ℂ[X]} {F : ℂ → ℂ} {c v : ℝ}
    (hc : c ≠ 0) (hv : 0 < v) (hd : 0 < P.natDegree)
    (hF : BijOn F unitExterior {z : ℂ | v < ‖P.eval ((c:ℂ)*z)‖})
    (hFa : ∀ w∈unitExterior, AnalyticAt ℂ F w)
    (hP : ∀ w∈unitExterior, P.eval ((c:ℂ)*F w) = (v:ℂ)*w^P.natDegree)
    (hInf : Tendsto (fun z => F z/z) (cobounded ℂ) (𝓝 1)) :
    ∃ b : ℕ → ℂ,
      (∀ w : ℂ, 1 < ‖w‖ →
        HasSum (fun n : ℕ => b (n+1) * (w⁻¹)^(n+1)) (F w-w-b 0)) ∧
      Summable (fun n : ℕ => (n:ℝ) * ‖b n‖^2) ∧
      ∀ t : ℝ, 1<t →
        (volume {z : ℂ | ‖P.eval ((c:ℂ)*z)‖ ≤ v*t^P.natDegree}).toReal =
          Real.pi * (t^2 - ∑' n : ℕ, (n:ℝ) * ‖b n‖^2 * ((t^2)⁻¹)^n) := by
  obtain ⟨h,hh,hformula⟩ := exterior_regular_part hFa hInf
  let b (n : ℕ) := ((Nat.factorial n : ℕ):ℂ)⁻¹ * iteratedDeriv n h 0
  have hb (z : ℂ) (hz : z ∈ ball (0:ℂ) 1) :
      HasSum (fun n => b n * z^n) (h z) := by
    simpa only [b, sub_zero, smul_eq_mul, mul_assoc,mul_left_comm,mul_comm] using
      Complex.hasSum_taylorSeries_on_ball hh hz
  have hB : b 0 = h 0 := by simp [b]
  have hExt (w : ℂ) (hw : 1 < ‖w‖) : Uniformization.extMap h w = F w :=
    (hformula w hw).symm
  have hinj : InjOn (fun z => z⁻¹ + h z) (ball 0 1 \ {0}) := by
    intro a ha z hz he
    have hinv (y : ℂ) (hy : y ∈ ball (0:ℂ) 1 \ {0}) : 1 < ‖y⁻¹‖ := by
      rw [norm_inv]
      exact (one_lt_inv₀ (norm_pos_iff.mpr hy.2)).mpr (mem_ball_zero_iff.mp hy.1)
    apply inv_injective
    apply hF.injOn (hinv a ha) (hinv z hz)
    rw [← hExt _ (hinv a ha),← hExt _ (hinv z hz)]
    simpa only [Uniformization.extMap,inv_inv] using he
  have hba := Uniformization.area_theorem (hh.analyticOnNhd isOpen_ball) hb hinj
  have hS : Summable (fun n : ℕ => (n:ℝ) * ‖b n‖^2) := by
    refine summable_of_sum_le (c := 1) (fun n => by positivity) (fun s => ?_)
    have hs : s ⊆ Finset.range (s.sup id + 1) := by
      intro a ha
      exact Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_sup (f := id) ha))
    exact (Finset.sum_le_sum_of_subset_of_nonneg hs (fun n _ _ => by positivity)).trans (hba _)
  refine ⟨b,?_,hS,?_⟩
  · intro w hw
    have hi : w⁻¹ ∈ ball (0:ℂ) 1 := by
      rw [mem_ball_zero_iff,norm_inv]
      exact inv_lt_one_of_one_lt₀ hw
    have T := (hasSum_nat_add_iff' 1).mpr (hb w⁻¹ hi)
    simpa only [Finset.sum_range_one,pow_zero,mul_one,hformula w hw,add_sub_cancel_left,hB] using T
  · intro t ht
    have htp : 0 < t := zero_lt_one.trans ht
    let E := {z : ℂ | ‖P.eval ((c:ℂ)*z)‖ ≤ v*t^P.natDegree}
    have hE : IsCompact E :=
      (Homeomorph.mulLeft₀ (c:ℂ) (Complex.ofReal_ne_zero.mpr hc)).isCompact_preimage.mpr
        (isCompact_polynomial_norm_sublevel P hd _)
    apply exterior_exact_collar_area (hh.analyticOnNhd isOpen_ball) hb hinj ht hE
    intro z
    change ¬ ‖P.eval ((c:ℂ)*z)‖ ≤ v*t^P.natDegree ↔ _
    rw [not_le]
    have hpow : 1 < t^P.natDegree := one_lt_pow₀ ht hd.ne'
    have hlt : v < v*t^P.natDegree := by nlinarith
    have hf (w : ℂ) (hw : 1<‖w‖) :
        ‖P.eval ((c:ℂ)*F w)‖ = v*‖w‖^P.natDegree := by
      rw [hP _ hw,norm_mul,norm_pow,Complex.norm_of_nonneg hv.le]
    constructor
    · intro hz
      obtain ⟨w,hw,rfl⟩ := hF.surjOn (hlt.trans hz)
      have hw' : 1 < ‖w‖ := hw
      rw [hf w hw', mul_lt_mul_iff_right₀ hv] at hz
      exact ⟨w,(pow_lt_pow_iff_left₀ htp.le (norm_nonneg _) hd.ne').mp hz,hExt w hw'⟩
    · rintro ⟨w,hw,rfl⟩
      have hw' := ht.trans hw
      rw [hExt w hw',hf w hw',mul_lt_mul_iff_right₀ hv]
      exact pow_lt_pow_left₀ hw htp.le hd.ne'

end Lemniscate22
#print axioms Lemniscate22.polynomial_exterior_area
