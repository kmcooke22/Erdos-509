import GreenMergerSlice
import GreenBandEnergyBridge
open scoped Polynomial ENNReal BigOperators ComplexConjugate
namespace Lemniscate22
open Set Complex Real Polynomial Function MeasureTheory
noncomputable section

/-- Lower bound for the planar energy over an entire regular pre-merger
strip. Its empirical data and separation are shared across the strip. -/
theorem green_merger_regular_strip_energy {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {n a b : ℝ} (hn : 0<n) (hN : n = P.natDegree) (ha : 0≤a) (hab : a<b)
    (hreg : ∀ t∈Ioo a b, Real.exp (n*t) ∉ criticalNormValues P)
    {r M : ℝ} (h₀ : 0 ≤ r) (hM : 0<M) (hMle : M≤1)
    (K₁ K₂ : Set ℂ) (hdis : Disjoint K₁ K₂)
    (hcover : K₁ ∪ K₂ = {z : ℂ | ‖P.eval z‖≤1})
    (hsides : ∀ t ∈ Ioo a b, ∀ x ∈ {z : ℂ | ‖P.eval z‖ < Real.exp (n*t)},
      let U := connectedComponentIn {z : ℂ | ‖P.eval z‖ < Real.exp (n*t)} x
      Disjoint U K₁ ∨ Disjoint U K₂)
    (hM₁ : (rootCountIn P K₁ 0:ℝ)/n = M)
    (hM₂ : (rootCountIn P K₂ 0:ℝ)/n = 1-M)
    {κ : Type*} [Fintype κ] [Nonempty κ] (A : κ → ℂ) (hA : ∀ j,A j∈K₁)
    {k : ℕ} (hk : 0<k) (B : Fin (P.natDegree*k) → ℂ)
    (hB : polynomialUnitCharge P k = ∏ j, (X-C (B j)))
    (hsep : ∀ c : ℂ, ‖P.eval c‖≤1 → ∀ z : ℂ, Real.exp (n*a)≤‖P.eval z‖ → r<‖z-c‖) :
    ENNReal.ofReal (((2*π)*((1-M)/M))*(b-a)) ≤
      ∫⁻ z in polynomialGreenBand P n a b, ENNReal.ofReal (‖empiricalSignedCircleField A B r z‖^2) := by
  classical
  let s₀ : GreenStrip a b := (⟨(a+b)/2,by constructor <;> linarith⟩,0)
  have Hreg (s : GreenStrip a b) (z : ℂ) (e : P.eval z=greenStripTarget n a b s) :
      P.derivative.eval z ≠ 0 := by
    intro H
    apply hreg s.1.val s.1.property
    refine ⟨z,H,?_⟩
    change ‖P.eval z‖ = _
    rw [e]
    simp [greenStripTarget,greenLevelTarget,Complex.norm_exp,Complex.mul_re]
  obtain ⟨F,hbase,he,hi,hf⟩ := polynomial_green_strip_sheets P s₀ Hreg
  let I := {z : ℂ // P.eval z=greenStripTarget n a b s₀}
  letI : Finite I := polynomial_green_fiber_finite P hd _
  letI : Fintype I := Fintype.ofFinite I
  obtain ⟨σ,hσ⟩ := polynomial_green_strip_monodromy P s₀ Hreg F he hi hf
  letI : Fintype (GreenCycles σ) := Fintype.ofFinite _
  let G := empiricalSignedCircleField A B r
  have hr (i : I) (s : GreenStrip a b) : P.derivative.eval (F i s) ≠ 0 :=
    Hreg s _ (he i s)
  have hAc (j : κ) : ‖P.eval (A j)‖≤1 := by
    exact (show A j ∈ {z : ℂ | ‖P.eval z‖≤1} from hcover ▸ mem_union_left K₂ (hA j))
  have hBc (j : Fin (P.natDegree*k)) : ‖P.eval (B j)‖≤1 := by
    have hz : (polynomialUnitCharge P k).IsRoot (B j) := by
      rw [IsRoot.def,hB,eval_prod]
      exact Finset.prod_eq_zero (Finset.mem_univ j) (by simp)
    exact (polynomialUnitCharge_root_norm hk.ne' hz).le
  have hSep (t : Ioo a b) (i : I) (c : ℂ) (hc : ‖P.eval c‖≤1) (θ : ℝ) :
      r < ‖F i (t,θ)-c‖ := by
    apply hsep _ hc
    rw [green_sheet_point_norm F he]
    exact Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left t.property.1.le hn.le)
  have hcont (i : I) (x : Ioo a b) : Continuous (fun θ : ℝ => G (F i (x,θ))) := by
    unfold G empiricalSignedCircleField signedCircleField
    apply continuous_finsetSum
    intro j hj
    have hj' (θ : ℝ) : r < ‖F i (x,θ)-Sum.elim A B j‖ := by
      cases j with
      | inl u => exact hSep x i _ (hAc u) θ
      | inr v => exact hSep x i _ (hBc v) θ
    have hc : Continuous (fun θ : ℝ => F i (x,θ)) :=
      (F i).continuous.comp (continuous_const.prodMk continuous_id)
    have hC : Continuous (fun θ => conj (F i (x,θ)-Sum.elim A B j)) :=
      continuous_conj.comp (hc.sub continuous_const)
    have hz (θ : ℝ) : conj (F i (x,θ)-Sum.elim A B j) ≠ 0 := by
      apply norm_pos_iff.mp
      rw [norm_conj]
      exact h₀.trans_lt (hj' θ)
    simp_rw [circleChargeField, if_pos (hj' _)]
    exact continuous_const.mul (hC.inv₀ hz)
  apply green_band_energy_bridge hn (by positivity : 0≤(2*π)*((1-M)/M)) F he hr hi hf G
    (measurable_signedCircleField _ _ _ _) hcont
  intro t
  obtain ⟨s,has,hst⟩ := exists_between t.property.1
  let s' : Ioo a b := ⟨s,has,hst.trans t.property.2⟩
  exact green_sheet_slice_lower_on_separated_sides hm hd n hn F he hi hf hr σ hσ s' t hst
    (hreg s s'.property) (hreg t.val t.property) (ha.trans_lt t.property.1)
    A hk B hB h₀ hM hN K₁ K₂ hdis hcover (hsides t.val t.property) hA hM₁ hM₂
    (fun i j θ => hSep t i _ (hAc j) θ) (fun i j θ => hSep t i _ (hBc j) θ)

end
end Lemniscate22
#print axioms Lemniscate22.green_merger_regular_strip_energy
