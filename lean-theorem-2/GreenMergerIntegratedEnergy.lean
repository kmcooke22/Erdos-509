import GreenMergerRegularStripEnergy
import GreenBandCumulativeLower
import FiniteCriticalSlopeGluing
import WeightedPolynomialLevelContinuity
import SignedCircleEnergyIntegrable
open scoped Polynomial
namespace Lemniscate22
open Set Complex Real Polynomial MeasureTheory
noncomputable section

/-- The lower bound for the actual planar charge energy, across all
pre-merger bands and all intermediate critical heights. -/
theorem green_merger_integrated_energy {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {n δ T : ℝ} (hn : 0<n) (hN : n = P.natDegree) (hδ : 0≤δ) (hδT : δ≤T)
    {r M : ℝ} (hr : 0<r) (hM : 0<M) (hMle : M≤1)
    (K₁ K₂ : Set ℂ) (hdis : Disjoint K₁ K₂)
    (hcover : K₁ ∪ K₂ = {z : ℂ | ‖P.eval z‖≤1})
    (hsides : ∀ t ∈ Ioo δ T, ∀ x ∈ {z : ℂ | ‖P.eval z‖ < Real.exp (n*t)},
      let U := connectedComponentIn {z : ℂ | ‖P.eval z‖ < Real.exp (n*t)} x
      Disjoint U K₁ ∨ Disjoint U K₂)
    (hM₁ : (rootCountIn P K₁ 0:ℝ)/n = M)
    (hM₂ : (rootCountIn P K₂ 0:ℝ)/n = 1-M)
    {κ : Type*} [Fintype κ] [Nonempty κ] (A : κ → ℂ) (hA : ∀ j,A j∈K₁)
    {k : ℕ} (hk : 0<k) (B : Fin (P.natDegree*k) → ℂ)
    (hB : polynomialUnitCharge P k = ∏ j, (X-C (B j)))
    (hsep : ∀ c : ℂ, ‖P.eval c‖≤1 → ∀ z : ℂ, Real.exp (n*δ)≤‖P.eval z‖ → r<‖z-c‖) :
    ((1-M)/M)*(T-δ) ≤ (∫ z : ℂ, ‖empiricalSignedCircleField A B r z‖^2)/(2*π) := by
  classical
  let J : ℂ → ℝ := fun z => ‖empiricalSignedCircleField A B r z‖^2
  let E (t : ℝ) := ∫ z in {z : ℂ | ‖P.eval z‖≤Real.exp (n*t)}, J z
  let L := (2*π)*((1-M)/M)
  have hL : 0≤L := by dsimp [L]; positivity
  let H (t : ℝ) := E t - L*t
  letI : Nonempty (Fin (P.natDegree*k)) := ⟨⟨0,Nat.mul_pos hd hk⟩⟩
  have hJ : Integrable J := empiricalSignedCircle_energy_integrable hr A B
  have hM' : Measurable J := (measurable_signedCircleField _ _ _ _).norm.pow_const 2
  have hpos (z : ℂ) : 0≤J z := sq_nonneg _
  have hEc : Continuous E := (continuous_weighted_polynomial_sublevel hd hJ hpos hM').comp
    (Real.continuous_exp.comp (continuous_const.mul continuous_id))
  have hH : Continuous H := hEc.sub (continuous_const.mul continuous_id)
  let crit := (finite_polynomial_critical_heights P hd hn).toFinset
  have He : H δ ≤ H T := by
    apply le_of_monotone_off_finite_intervals crit hH hδT
    intro u v hdu huv hvT hfree
    apply le_on_open_interval_extends hH huv
    intro x hx y hy hxy
    rcases hxy.eq_or_lt with rfl | hlt
    · exact le_rfl
    have sub : Ioo x y ⊆ Ioo u v := Ioo_subset_Ioo hx.1.le hy.2.le
    have hreg (z : ℝ) (hz : z∈Ioo x y) : Real.exp (n*z) ∉ criticalNormValues P := by
      intro h
      exact hfree z (sub hz) (by simpa [crit] using h)
    have hsep' (c : ℂ) (hc : ‖P.eval c‖≤1) (z : ℂ) (hz : Real.exp (n*x)≤‖P.eval z‖) :
        r<‖z-c‖ :=
      hsep c hc z ((Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left (hdu.trans hx.1.le) hn.le)).trans hz)
    have hS (t : ℝ) (ht : t∈Ioo x y) := hsides t
      ⟨hdu.trans_lt ((sub ht).1), (sub ht).2.trans_le hvT⟩
    have hBnd := green_merger_regular_strip_energy hm hd hn hN (hδ.trans (hdu.trans hx.1.le))
      hlt hreg hr.le hM hMle K₁ K₂ hdis hcover hS hM₁ hM₂ A hA hk B hB hsep'
    have Hlo := green_band_lower_to_cumulative hn hlt.le hL hJ hpos hBnd
    change L*(y-x) ≤ E y-E x at Hlo
    change E x - L*x ≤ E y - L*y
    linarith
  have hδn : 0≤E δ := integral_nonneg hpos
  have hT : E T ≤ ∫ z, J z := by
    exact setIntegral_le_integral hJ (Filter.Eventually.of_forall hpos)
  apply (le_div_iff₀ (show 0<(2*π : ℝ) by positivity)).mpr
  change E δ - L*δ ≤ E T-L*T at He
  dsimp [L] at He
  nlinarith only [He,hδn,hT]

end
end Lemniscate22
#print axioms Lemniscate22.green_merger_integrated_energy
