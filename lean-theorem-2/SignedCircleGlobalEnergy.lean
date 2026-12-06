import SignedCirclePolarAnnulus
open scoped ComplexConjugate BigOperators
namespace Lemniscate22
open Complex Real Set MeasureTheory Metric Filter Topology
noncomputable section

theorem signedCircle_planar_pairing {ι : Type*} (s : Finset ι) (a : ι → ℂ)
    (q : ι → ℝ) (b : ℂ) {r : ℝ} (hr : 0<r) (hq : ∑ i ∈ s, q i = 0) :
    (∫ z : ℂ, chargeDot (signedCircleField s a q r z) (circleChargeField b r z)) =
      -(2*π)*circleAverage (signedCirclePotential s a q r) b r := by
  let f : ℂ → ℝ := fun z => chargeDot (signedCircleField s a q r z) (circleChargeField b r z)
  let g : ℂ → ℝ := fun z => f (b+z)
  have hf : Integrable f := circle_charge_pairing_integrable s a q b hr hq
  have hg : Integrable g := hf.comp_add_left b
  have hband (R : ℝ) : MeasurableSet (chargeBand r R) :=
    measurableSet_Ioc.preimage continuous_norm.measurable
  have hmono : Monotone (chargeBand r) := fun x y h z hz => ⟨hz.1,hz.2.trans h⟩
  have hunion : (⋃ R : ℝ, chargeBand r R) = {z : ℂ | r < ‖z‖} := by
    ext z
    simp only [mem_iUnion]
    exact ⟨fun ⟨R,hz⟩ => hz.1, fun hz => ⟨‖z‖,hz,le_rfl⟩⟩
  have ht := tendsto_setIntegral_of_monotone (f := g) hband hmono hg.integrableOn
  rw [hunion] at ht
  have hsmall : ∀ z : ℂ, ¬ r < ‖z‖ → g z = 0 := by
    intro z hz
    dsimp [g,f]
    rw [circleChargeField, add_sub_cancel_left, if_neg hz]
    simp [chargeDot]
  have hgint : (∫ z, g z) = ∫ z, f z := integral_add_left_eq_self f b
  have hcut : (∫ z in {z : ℂ | r < ‖z‖}, g z) = ∫ z, g z := by
    rw [← integral_indicator (measurableSet_lt measurable_const continuous_norm.measurable)]
    apply integral_congr_ae
    filter_upwards with z
    by_cases hz : r < ‖z‖
    · exact indicator_of_mem (show z ∈ {w : ℂ | r < ‖w‖} from hz) g
    · rw [indicator_of_notMem (show z ∉ {w : ℂ | r < ‖w‖} from hz),hsmall z hz]
  rw [hcut,hgint] at ht
  let H : ℝ := (∑ i ∈ s, ‖a i-b‖)+r
  have hHr : r ≤ H := le_add_of_nonneg_left (Finset.sum_nonneg fun _ _ => norm_nonneg _)
  have hcons : (fun R => ∫ z in chargeBand r R, g z) =ᶠ[atTop]
      fun _ : ℝ => -(2*π)*circleAverage (signedCirclePotential s a q r) b r := by
    filter_upwards [eventually_ge_atTop H] with R hR
    have hbig (i : ι) (hi : i ∈ s) : ‖a i-b‖+r ≤ R := by
      have hsum : ‖a i-b‖ ≤ (∑ j ∈ s, ‖a j-b‖) :=
        Finset.single_le_sum (f := fun j => ‖a j-b‖) (fun _ _ => norm_nonneg _) hi
      exact (add_le_add hsum le_rfl).trans hR
    change (∫ z in chargeBand r R, chargeDot (signedCircleField s a q r (b+z))
      (circleChargeField b r (b+z))) = _
    rw [signedCircle_polar_annulus s a q b hr (hHr.trans hR),
      signedCircle_mean_far s a q b hr (hr.le.trans (hHr.trans hR)) hbig hq]
    ring
  exact tendsto_nhds_unique ht ((tendsto_const_nhds).congr' hcons.symm)

theorem signedCircle_planar_energy {ι : Type*} (s : Finset ι) (a : ι → ℂ)
    (q : ι → ℝ) {r : ℝ} (hr : 0<r) (hq : ∑ i ∈ s, q i = 0) :
    (∫ z : ℂ, ‖signedCircleField s a q r z‖^2) =
      -(2*π)*(∑ i ∈ s, ∑ j ∈ s, q i * q j * circleChargeInteraction (a i) (a j) r) := by
  have hdot (z : ℂ) : ‖signedCircleField s a q r z‖^2 =
      ∑ i ∈ s, q i * chargeDot (signedCircleField s a q r z) (circleChargeField (a i) r z) := by
    let G := signedCircleField s a q r z
    have hRe : G.re = ∑ i ∈ s, q i * (circleChargeField (a i) r z).re := by
      simp [G,signedCircleField,re_sum,mul_re]
    have hIm : G.im = ∑ i ∈ s, q i * (circleChargeField (a i) r z).im := by
      simp [G,signedCircleField,im_sum,mul_im]
    change ‖G‖^2 = _
    rw [← normSq_eq_norm_sq,normSq_apply]
    calc
      _ = G.re * (∑ i ∈ s, q i * (circleChargeField (a i) r z).re) +
          G.im * (∑ i ∈ s, q i * (circleChargeField (a i) r z).im) := by
        rw [← hRe, ← hIm]
      _ = _ := by
        simp only [chargeDot,Finset.mul_sum,← Finset.sum_add_distrib]
        exact Finset.sum_congr rfl fun i hi => by ring
  have hmean (b : ℂ) : circleAverage (signedCirclePotential s a q r) b r =
      ∑ j ∈ s, q j * circleChargeInteraction b (a j) r := by
    unfold signedCirclePotential
    rw [circleAverage_fun_sum]
    · apply Finset.sum_congr rfl
      intro j hj
      change circleAverage (fun z => q j • circleChargeLogPotential (a j) r z) b r = _
      rw [circleAverage_fun_smul]
      rfl
    · intro j hj
      exact ((continuous_circleChargeLogPotential (a j) hr).const_mul (q j)).continuousOn.circleIntegrable hr.le
  simp_rw [hdot]
  rw [integral_finsetSum]
  · simp_rw [integral_const_mul, signedCircle_planar_pairing s a q _ hr hq, hmean]
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i hi
    simp only [Finset.mul_sum]
    exact Finset.sum_congr rfl fun j hj => by ring
  · exact fun i hi => (circle_charge_pairing_integrable s a q (a i) hr hq).const_mul (q i)

end
end Lemniscate22
#print axioms Lemniscate22.signedCircle_planar_pairing
#print axioms Lemniscate22.signedCircle_planar_energy
