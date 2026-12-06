import GreenSheetSliceEnergy
import GreenSideRootSums
import GreenChargeUniformSeparation
open scoped Polynomial BigOperators
namespace Lemniscate22
open Set Complex Real Polynomial Function
noncomputable section

theorem green_sheet_slice_lower_on_separated_sides {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {a b : ℝ} (n : ℝ) (hn : 0<n) {ι : Type*} [Fintype ι]
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hi : ∀ s,Injective (fun i => F i s))
    (hf : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z)
    (hr : ∀ i s,P.derivative.eval (F i s) ≠ 0)
    (σ : Equiv.Perm ι) [Fintype (GreenCycles σ)] [DecidableEq (GreenCycles σ)]
    (hσ : ∀ i (u : Ioo a b) θ, F i (u,θ+2*Real.pi)=F (σ i) (u,θ))
    (s t : Ioo a b) (hst : s.val<t.val)
    (hs : Real.exp (n*s.val) ∉ criticalNormValues P)
    (ht : Real.exp (n*t.val) ∉ criticalNormValues P)
    (ht₀ : 0<t.val)
    {κ : Type*} [Fintype κ] (A : κ → ℂ) {k : ℕ} (hk : 0<k)
    (B : Fin (P.natDegree*k) → ℂ)
    (hB : polynomialUnitCharge P k = ∏ j, (X-C (B j)))
    {r M : ℝ} (h₀ : 0 ≤ r) (hM : 0<M) [Nonempty κ]
    (hN : n = P.natDegree)
    (K₁ K₂ : Set ℂ) (hdis : Disjoint K₁ K₂)
    (hcover : K₁ ∪ K₂ = {z : ℂ | ‖P.eval z‖≤1})
    (hsep : ∀ x ∈ {z : ℂ | ‖P.eval z‖ < Real.exp (n*t.val)},
      let U := connectedComponentIn {z : ℂ | ‖P.eval z‖ < Real.exp (n*t.val)} x
      Disjoint U K₁ ∨ Disjoint U K₂)
    (hA : ∀ j,A j∈K₁)
    (hM₁ : (rootCountIn P K₁ 0:ℝ)/n = M)
    (hM₂ : (rootCountIn P K₂ 0:ℝ)/n = 1-M)
    (hsepA : ∀ i j (θ : ℝ), r < ‖F i (t,θ)-A j‖)
    (hsepB : ∀ i j (θ : ℝ), r < ‖F i (t,θ)-B j‖) :
    (2*π)*((1-M)/M) ≤ n*(∑ i : ι, ∫ θ in Ioc (-π) π,
      ‖empiricalSignedCircleField A B r (F i (t,θ))‖^2 *
        ‖greenSheetAngleDerivative (P := P) (F i) t θ‖^2) := by
  classical
  let S := {z : ℂ | ‖P.eval z‖ < Real.exp (n*t.val)}
  let U := greenCycleComponent (P := P) (n := n) F (σ := σ) s t
  let J := (Finset.univ : Finset (GreenCycles σ)).filter fun c => ¬ Disjoint (U c) K₁
  let K := (Finset.univ : Finset (GreenCycles σ)).filter fun c => Disjoint (U c) K₁
  have hJK : Disjoint J K := Finset.disjoint_left.mpr (by
    intro c h₁ h₂
    exact (Finset.mem_filter.mp h₁).2 (Finset.mem_filter.mp h₂).2)
  have hJKu : J∪K=Finset.univ := by
    ext i
    simp [J,K,or_comm,Classical.em]
  have hp := green_cycle_components_partition hd hn F he hi hf σ hσ s t hst ht
  have hpU : (⋃ c, U c) = S := hp.2
  have hsep' (c : GreenCycles σ) : Disjoint (U c) K₁ ∨ Disjoint (U c) K₂ := by
    apply hsep (F (greenCycleRep c) (s,0))
    change ‖P.eval (F (greenCycleRep c) (s,0))‖ < Real.exp (n*t.val)
    rw [green_sheet_point_norm F he]
    exact Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left hst hn)
  have hz₁ : {z : ℂ | ‖P.eval z‖≤1} ⊆ S := fun z hz =>
    (show ‖P.eval z‖≤1 from hz).trans_lt (Real.one_lt_exp_iff.mpr (mul_pos hn ht₀))
  have hroot (z : ℂ) (hz : z∈P.roots) : z∈K₁∪K₂ := by
    rw [hcover]
    change ‖P.eval z‖ ≤ 1
    rw [(isRoot_of_mem_roots hz).eq_zero,norm_zero]
    norm_num
  have hcov (z : ℂ) (hz : z∈K₁∪K₂) : ∃ c,z∈U c := by
    have h : z ∈ S := hz₁ (hcover ▸ hz)
    rw [← hpU] at h
    exact mem_iUnion.mp h
  obtain ⟨hJroot,hKroot⟩ := green_side_root_sum (P := P) U K₁ K₂
    hdis hp.1 hsep' hroot (fun z hz => hcov z (hroot z hz))
  obtain ⟨hJemp,hKemp⟩ := green_side_empirical_sum U K₁ K₂ hdis hp.1 hsep' A hA
    (fun j => hcov _ (mem_union_left _ (hA j)))
  have hJa : (∑ c ∈ J, (rootCountIn P (U c) 0:ℝ)/n) = M := by
    rw [← Finset.sum_div,← Nat.cast_sum,hJroot]
    exact hM₁
  have hKb : (∑ c ∈ K, (rootCountIn P (U c) 0:ℝ)/n) = 1-M := by
    rw [← Finset.sum_div,← Nat.cast_sum,hKroot]
    exact hM₂
  have hJμ : ∑ c ∈ J, (empiricalCenterCount A (U c):ℝ)/Fintype.card κ = 1 := by
    rw [← Finset.sum_div,← Nat.cast_sum,hJemp,div_self (by positivity)]
  exact green_sheet_slice_energy hm hd n hn F he hi hf hr σ hσ s t hst hs ht ht₀ A hk B hB
    h₀ hM hsepA hsepB J K hJK hJKu hN hJa hKb hJμ (fun c hc => hKemp c (Finset.mem_filter.mp hc).2)

end
end Lemniscate22
#print axioms Lemniscate22.green_sheet_slice_lower_on_separated_sides
