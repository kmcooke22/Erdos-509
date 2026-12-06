import GreenSheetEmpiricalEnergy
import GreenOrbitRootMass
import GreenOrbitComponentPartition
import GreenSliceMassEnergy
open scoped Polynomial ComplexConjugate BigOperators
namespace Lemniscate22
open Set Complex Real Polynomial Function
noncomputable section

/-- Assemble the per-contour energy estimates and the verified one-turn
area atlas, leaving only the two side-mass totals as inputs. -/
theorem green_sheet_slice_energy {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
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
    {r M : ℝ} (h₀ : 0 ≤ r) (hM : 0<M)
    (hsepA : ∀ i j (θ : ℝ), r < ‖F i (t,θ)-A j‖)
    (hsepB : ∀ i j (θ : ℝ), r < ‖F i (t,θ)-B j‖)
    (J K : Finset (GreenCycles σ)) (hJK : Disjoint J K) (hJKu : J∪K=Finset.univ)
    (hN : n = P.natDegree)
    (ha : ∑ c ∈ J, (rootCountIn P (greenCycleComponent (P := P) (n := n) F s t c) 0:ℝ)/n = M)
    (hb : ∑ c ∈ K, (rootCountIn P (greenCycleComponent (P := P) (n := n) F s t c) 0:ℝ)/n = 1-M)
    (hJA : ∑ c ∈ J, (empiricalCenterCount A (greenCycleComponent (P := P) (n := n) F s t c):ℝ)/
      Fintype.card κ = 1)
    (hKB : ∀ c ∈ K, empiricalCenterCount A (greenCycleComponent (P := P) (n := n) F s t c)=0) :
    (2*π)*((1-M)/M) ≤ n*(∑ i : ι, ∫ θ in Ioc (-π) π,
      ‖empiricalSignedCircleField A B r (F i (t,θ))‖^2 *
        ‖greenSheetAngleDerivative (P := P) (F i) t θ‖^2) := by
  classical
  let U := greenCycleComponent (P := P) (n := n) F (σ := σ) s t
  let p (c : GreenCycles σ) := (minimalPeriod σ (greenCycleRep c):ℝ)
  let μ (c : GreenCycles σ) := (empiricalCenterCount A (U c):ℝ)/Fintype.card κ
  let W := empiricalSignedCircleField A B r
  let f (i : ι) (θ : ℝ) :=
    ‖W (F i (t,θ))‖^2 * ‖greenSheetAngleDerivative (P := P) (F i) t θ‖^2
  let e (c : GreenCycles σ) := ∫ θ in 0..p c*(2*π), f (greenCycleRep c) θ
  have hx (i : ι) : ‖P.eval (F i (s,0))‖ < Real.exp (n*t.val) := by
    rw [green_sheet_point_norm F he]
    exact Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left hst hn)
  have hfront (i : ι) : _ := green_component_frontier_of_vertical_sheet hd hn F he hi hf σ hσ s t hst ht i
  have hp (c : GreenCycles σ) : 0 < p c := by
    dsimp [p]
    exact_mod_cast minimalPeriod_pos_of_mem_periodicPts (σ.injective.mem_periodicPts (greenCycleRep c))
  have hpU (c : GreenCycles σ) : (rootCountIn P (U c) 0:ℝ) = p c := by
    have E : rootCountIn P (U c) 0 = minimalPeriod σ (greenCycleRep c) :=
      green_upper_branch_root_count_eq_period hm hd hn F he hi hf σ hσ s t hst hs ht
        (hx (greenCycleRep c)) (greenCycleRep c) (hfront (greenCycleRep c))
    exact congrArg (fun z : ℕ => (z:ℝ)) E
  have G (i : ι) : Continuous (fun θ : ℝ => W (F i (t,θ))) := by
    unfold W empiricalSignedCircleField signedCircleField
    apply continuous_finsetSum
    intro j hj
    have hj' (θ : ℝ) : r < ‖F i (t,θ)-Sum.elim A B j‖ := by
      cases j with
      | inl u => exact hsepA i u θ
      | inr v => exact hsepB i v θ
    have hc : Continuous (fun θ : ℝ => F i (t,θ)) :=
      (F i).continuous.comp (continuous_const.prodMk continuous_id)
    have hC : Continuous (fun θ => conj (F i (t,θ)-Sum.elim A B j)) :=
      continuous_conj.comp (hc.sub continuous_const)
    have hz (θ : ℝ) : conj (F i (t,θ)-Sum.elim A B j) ≠ 0 := by
      apply norm_pos_iff.mp
      rw [norm_conj]
      exact h₀.trans_lt (hj' θ)
    simp_rw [circleChargeField, if_pos (hj' _)]
    exact continuous_const.mul (hC.inv₀ hz)
  have hfc (i : ι) : Continuous (f i) := by
    have hc : Continuous (fun θ : ℝ => F i (t,θ)) :=
      (F i).continuous.comp (continuous_const.prodMk continuous_id)
    exact ((G i).norm.pow 2).mul
      (((continuous_const.mul ((P.continuous.comp hc).div (P.derivative.continuous.comp hc)
        (fun θ => hr i (t,θ)))) :
        Continuous (greenSheetAngleDerivative (P := P) (F i) t)).norm.pow 2)
  have hfstep (i : ι) (θ : ℝ) : f i (θ+2*π) = f (σ i) θ := by
    unfold f greenSheetAngleDerivative
    rw [hσ]
  have heq : (∑ c : GreenCycles σ, e c) =
      ∑ i : ι, ∫ θ in Ioc (-π) π, f i θ := green_all_cycles_angular_integral σ f hfc hfstep
  have hE (c : GreenCycles σ) : (2*π)*(μ c-p c/n)^2/p c ≤ e c := by
    let i := greenCycleRep c
    have H := green_sheet_empirical_energy hm hd hn F he hi hf hr σ hσ s t hst hs ht ht₀ (hx i)
      i (hfront i) A hk B hB h₀ (hsepA i) (hsepB i)
    have hpr : (0:ℝ) ≤ p c*(2*π) := by positivity [hp c]
    have H' : (2*π)*(μ c-(rootCountIn P (U c) 0:ℝ)/P.natDegree)^2/p c ≤
        ∫ θ in Ioc (0:ℝ) (p c*(2*π)), f i θ := H
    rw [hpU,← hN,← intervalIntegral.integral_of_le hpr] at H'
    exact H'
  change _ ≤ n*(∑ i : ι, ∫ θ in Ioc (-π) π, f i θ)
  rw [← heq]
  change ∑ c ∈ J, (rootCountIn P (U c) 0:ℝ)/n = M at ha
  change ∑ c ∈ K, (rootCountIn P (U c) 0:ℝ)/n = 1-M at hb
  simp_rw [hpU] at ha hb
  apply green_slice_mass_energy J K hJK hJKu p μ e hn hM hp ha hb hJA _ hE
  intro i hi'
  have E : empiricalCenterCount A (U i) = 0 := hKB i hi'
  simp [μ,E]

end
end Lemniscate22
#print axioms Lemniscate22.green_sheet_slice_energy
