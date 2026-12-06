import GreenMergerIntegratedEnergy
import MergerPlanarEnergyWitness
open scoped Polynomial
namespace Lemniscate22
open Set Complex Real Polynomial
noncomputable section

/-- The pre-merger bound for the logarithmic capacity of one side.
The empirical approximations are used only to prove the inequality;
they have disappeared from the conclusion. -/
theorem green_merger_side_capacity {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    (hreg : ∀ z, ‖P.eval z‖=1 → P.derivative.eval z ≠ 0)
    {n T : ℝ} (hn : 0<n) (hN : n = P.natDegree) (hT : 0<T)
    {M : ℝ} (hM : 0<M) (hMle : M≤1)
    (K₁ K₂ : Set ℂ) (hK₁ : IsCompact K₁) (hdis : Disjoint K₁ K₂)
    (hcover : K₁ ∪ K₂ = {z : ℂ | ‖P.eval z‖≤1})
    (hcap : 0<Complex.logCapacity K₁)
    (hsides : ∀ t ∈ Ioo (0:ℝ) T, ∀ x ∈ {z : ℂ | ‖P.eval z‖ < Real.exp (n*t)},
      let U := connectedComponentIn {z : ℂ | ‖P.eval z‖ < Real.exp (n*t)} x
      Disjoint U K₁ ∨ Disjoint U K₂)
    (hM₁ : (rootCountIn P K₁ 0:ℝ)/n = M)
    (hM₂ : (rootCountIn P K₂ 0:ℝ)/n = 1-M) :
    Complex.logCapacity K₁ ≤ Real.exp (-T*(1-M)/M) := by
  let Q := (1-M)/M
  have hQ : 0≤Q := div_nonneg (sub_nonneg.mpr hMle) hM.le
  have hL : Q*T ≤ -Real.log (Complex.logCapacity K₁) := by
    by_contra! hneg
    let ε := (Q*T+Real.log (Complex.logCapacity K₁))/3
    have hε : 0<ε := by dsimp [ε]; linarith
    let δ := min (T/2) (ε/(Q+1))
    have hδ : 0<δ := lt_min (by positivity) (by positivity)
    have hδT : δ≤T := (min_le_left _ _).trans (by linarith)
    have hδε : δ*Q ≤ ε := by
      have H : δ*(Q+1) ≤ ε := (le_div_iff₀ (by positivity : 0<Q+1)).mp (min_le_right _ _)
      nlinarith only [H,hδ.le]
    have hρ : 1 < Real.exp (n*δ) := Real.one_lt_exp_iff.mpr (mul_pos hn hδ)
    obtain ⟨R,hR,hRsep⟩ := green_charge_uniform_separation P hd hρ
    have hKsub : K₁ ⊆ {z : ℂ | ‖P.eval z‖≤1} :=
      hcover ▸ Set.subset_union_left
    obtain ⟨m,k,A,B,r,hm₀,hk,hr,hrR,ha,hb,hA,hB,hfactor,hEnergy⟩ :=
      exists_merger_planar_energy_witness hm hd hreg hK₁ hKsub hcap hε hR
    have hE := green_merger_integrated_energy hm hd hn hN hδ.le hδT
      hr hM hMle K₁ K₂ hdis hcover
      (fun t ht => hsides t ⟨hδ.trans ht.1,ht.2⟩)
      hM₁ hM₂ A hA hk B hfactor (hRsep r hrR)
    change Q*(T-δ) ≤ _ at hE
    have H := hE.trans hEnergy
    dsimp [ε] at hδε H
    nlinarith only [H,hδε,hneg]
  apply (Real.log_le_iff_le_exp hcap).mp
  change Real.log (Complex.logCapacity K₁) ≤ -T*(1-M)/M
  have H : -T*(1-M)/M = -(Q*T) := by dsimp [Q]; ring
  rw [H]
  linarith only [hL]

end
end Lemniscate22
#print axioms Lemniscate22.green_merger_side_capacity
