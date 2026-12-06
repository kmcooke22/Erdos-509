import SignedCircleActualEnergy
open scoped BigOperators
namespace Lemniscate22
open Complex Real Set MeasureTheory
noncomputable section
theorem signedCircle_planar_energy_integrable {ι : Type*} (s : Finset ι) (a : ι → ℂ)
    (q : ι → ℝ) {r : ℝ} (hr : 0<r) (hq : ∑ i ∈ s, q i = 0) :
    Integrable (fun z : ℂ => ‖signedCircleField s a q r z‖^2) := by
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
  simp_rw [hdot]
  exact integrable_finsetSum _ fun i hi =>
    (circle_charge_pairing_integrable s a q (a i) hr hq).const_mul (q i)

theorem empiricalSignedCircle_energy_integrable {ι κ : Type*} [Fintype ι] [Fintype κ]
    [Nonempty ι] [Nonempty κ] {r : ℝ} (hr : 0<r) (a : ι → ℂ) (b : κ → ℂ) :
    Integrable (fun z : ℂ => ‖empiricalSignedCircleField a b r z‖^2) :=
  signedCircle_planar_energy_integrable _ _ _ hr (empirical_charge_weights_zero ι κ)
end
end Lemniscate22
#print axioms Lemniscate22.empiricalSignedCircle_energy_integrable
