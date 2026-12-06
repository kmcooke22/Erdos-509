import PolynomialRootTuples
import PolynomialCriticalClock
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory Filter Metric
open scoped Polynomial ENNReal Topology
noncomputable section

theorem polynomial_logLevel_disk_sandwich (P : ℂ[X]) (hm : P.Monic) (hd : 0<P.natDegree) :
    ∃ R : ℝ, 0≤R ∧ ∀ t : ℝ,
      closedBall (0:ℂ) (Real.exp t-R) ⊆ {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)} ∧
      {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)} ⊆ closedBall (0:ℂ) (Real.exp t+R) := by
  classical
  obtain ⟨f,hf⟩ := polynomial_exists_root_tuple hm hd 0
  have F : P = ∏ i,(X-C (f i)) := by simpa using polynomial_root_tuple_factor hm hd hf
  let R := ∑ i, ‖f i‖
  have hR : 0≤R := Finset.sum_nonneg (fun _ _ => norm_nonneg _)
  have Rf (i : Fin P.natDegree) : ‖f i‖≤R :=
    Finset.single_le_sum (fun _ _ => norm_nonneg _) (Finset.mem_univ i)
  have E (z : ℂ) : ‖P.eval z‖ = ∏ i,‖z-f i‖ := by
    conv_lhs => rw [show P.eval z = (∏ i,(X-C (f i))).eval z from congrArg _ F,eval_prod,norm_prod]
    simp
  refine ⟨R,hR,fun t => ⟨?_,?_⟩⟩
  · intro z hz
    have H := mem_closedBall_zero_iff.mp hz
    change ‖P.eval z‖ ≤ Real.exp ((P.natDegree:ℝ)*t)
    rw [show Real.exp ((P.natDegree:ℝ)*t) = (Real.exp t)^P.natDegree by rw [Real.exp_nat_mul]]
    rw [E]
    calc
      _ ≤ ∏ _ : Fin P.natDegree,Real.exp t :=
        Finset.prod_le_prod (fun _ _ => norm_nonneg _) (fun i _ =>
          (norm_sub_le _ _).trans (by linarith [Rf i]))
      _ = _ := by simp
  · intro z hz
    apply mem_closedBall_zero_iff.mpr
    by_contra! h
    have H : (Real.exp t)^P.natDegree < (‖z‖-R)^P.natDegree :=
      pow_lt_pow_left₀ (by linarith : Real.exp t < ‖z‖-R) (Real.exp_pos _).le hd.ne'
    have H₂ : (‖z‖-R)^P.natDegree ≤ ‖P.eval z‖ := by
      rw [E]
      calc
        _ = ∏ _ : Fin P.natDegree, (‖z‖-R) := by simp
        _ ≤ _ := Finset.prod_le_prod (fun _ _ => by linarith [Real.exp_pos t]) (fun i _ =>
          (sub_le_sub_left (Rf i) _).trans (norm_sub_norm_le _ _))
    have A : ‖P.eval z‖≤(Real.exp t)^P.natDegree := by
      simpa only [mem_ofPred_eq,Real.exp_nat_mul] using hz
    exact H.not_ge (H₂.trans A)

/-- Exact normalized area limit at infinity for a monic polynomial.
The proof squeezes between disks whose radii differ by a bounded amount. -/
theorem polynomial_normalized_area_at_infinity (P : ℂ[X]) (hm : P.Monic) (hd : 0<P.natDegree) :
    Tendsto (fun t => polynomialLogSublevelArea P P.natDegree t/(Real.exp t)^2)
      atTop (𝓝 Real.pi) := by
  obtain ⟨R, hR, H⟩ := polynomial_logLevel_disk_sandwich P hm hd
  have tR : ∀ᶠ t in atTop, R≤Real.exp t :=
    Real.tendsto_exp_atTop.eventually (eventually_ge_atTop R)
  have f0 : Tendsto (fun t => R*Real.exp (-t)) atTop (𝓝 0) := by
    simpa using Real.tendsto_exp_neg_atTop_nhds_zero.const_mul R
  have L : Tendsto (fun t => Real.pi*(1-R*Real.exp (-t))^2) atTop (𝓝 Real.pi) := by
    simpa using (((tendsto_const_nhds (x := (1:ℝ))).sub f0).pow 2).const_mul Real.pi
  have U : Tendsto (fun t => Real.pi*(1+R*Real.exp (-t))^2) atTop (𝓝 Real.pi) := by
    simpa using (((tendsto_const_nhds (x := (1:ℝ))).add f0).pow 2).const_mul Real.pi
  refine L.squeeze' U ?_ ?_
  · filter_upwards [tR] with t ht
    have h := measure_mono (μ := (volume : Measure ℂ)) (H t).1
    have hFin : volume {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)} ≠ ∞ :=
      (isCompact_polynomial_norm_sublevel P hd _).measure_lt_top.ne
    have E := ENNReal.toReal_mono hFin h
    rw [Complex.volume_closedBall,ENNReal.toReal_mul,ENNReal.toReal_pow,
      ENNReal.toReal_ofReal (sub_nonneg.mpr ht)] at E
    change (Real.exp t-R)^2*Real.pi ≤ polynomialLogSublevelArea P P.natDegree t at E
    rw [le_div_iff₀ (sq_pos_of_pos (Real.exp_pos t))]
    rw [Real.exp_neg]
    calc
      _ = (Real.exp t-R)^2*Real.pi := by field_simp <;> ring
      _ ≤ _ := E
  · filter_upwards with t
    have h := measure_mono (μ := (volume : Measure ℂ)) (H t).2
    have hFin : volume (closedBall (0:ℂ) (Real.exp t+R)) ≠ ∞ :=
      (isCompact_closedBall (x := (0:ℂ)) (r := Real.exp t+R)).measure_lt_top.ne
    have E := ENNReal.toReal_mono hFin h
    rw [Complex.volume_closedBall,ENNReal.toReal_mul,ENNReal.toReal_pow,
      ENNReal.toReal_ofReal (add_nonneg (Real.exp_pos _).le hR)] at E
    change polynomialLogSublevelArea P P.natDegree t ≤ (Real.exp t+R)^2*Real.pi at E
    rw [div_le_iff₀ (sq_pos_of_pos (Real.exp_pos t)),Real.exp_neg]
    calc
      _ ≤ (Real.exp t+R)^2*Real.pi := E
      _ = _ := by field_simp <;> ring

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_normalized_area_at_infinity
