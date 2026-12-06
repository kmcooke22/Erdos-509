import PolynomialMergerSideFamily
import PolynomialSelectedLensTransfer

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory
open scoped Polynomial ENNReal BigOperators Function

/-- At the last merger, the two area predictions add even when either
side comprises multiple components and when the merger itself is critical. -/
theorem polynomial_merger_two_side_area {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {T r₁ r₂ : ℝ} (hT : 0<T) (hr₁ : 0<r₁) (hr₂ : 0<r₂) {K J : Set ℂ}
    (hcover : K ∪ J = polynomialClosedLogSublevel P P.natDegree 0)
    (hsep : ∀ z∈polynomialOpenLogSublevel P P.natDegree T,
      Disjoint (connectedComponentIn (polynomialOpenLogSublevel P P.natDegree T) z) K ∨
      Disjoint (connectedComponentIn (polynomialOpenLogSublevel P P.natDegree T) z) J)
    (hmK : 0 < rootCountIn P K 0) (hmJ : 0 < rootCountIn P J 0)
    (hnK : ¬ FixedCoverAtCost K P.natDegree r₁) (hnJ : ¬ FixedCoverAtCost J P.natDegree r₂)
    (hFav : ∀ t ∈ Ioo 0 T, Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P →
      PolynomialLevelFavard P t) :
    let M := (rootCountIn P K 0:ℝ)/P.natDegree
    let N := (rootCountIn P J 0:ℝ)/P.natDegree
    Real.pi*(r₁^2*definedY (T/M) + r₂^2*definedY (T/N)) ≤
      polynomialLogSublevelArea P P.natDegree T := by
  classical
  intro M N
  have hn : (0:ℝ) < P.natDegree := by exact_mod_cast hd
  obtain ⟨ι,iι,x,hCov,hDis,hPair,hMeet,hMass⟩ :=
    polynomial_merger_side_family hd hn hT hcover hsep
  letI := iι
  obtain ⟨κ,iκ,y,hCov',hDis',hPair',hMeet',hMass'⟩ :=
    polynomial_merger_side_family hd hn hT (by rwa [union_comm]) (fun z hz => (hsep z hz).symm)
  letI := iκ
  let U (i : ι) := polynomialUpperBandComponent P P.natDegree T (x i)
  let V (j : κ) := polynomialUpperBandComponent P P.natDegree T (y j)
  let H := polynomialClosedLogSublevel P P.natDegree T
  have hM : (∑ i, (rootCountIn P (U i) 0:ℝ)/P.natDegree) = M := by
    simp only [div_eq_mul_inv,← Finset.sum_mul,← Nat.cast_sum,M]
    change (↑(∑ i, rootCountIn P (U i) 0):ℝ) * _ = _
    rw [show (∑ i, rootCountIn P (U i) 0) = rootCountIn P K 0 from hMass]
  have hN : (∑ i, (rootCountIn P (V i) 0:ℝ)/P.natDegree) = N := by
    simp only [div_eq_mul_inv,← Finset.sum_mul,← Nat.cast_sum,N]
    change (↑(∑ j, rootCountIn P (V j) 0):ℝ) * _ = _
    rw [show (∑ j, rootCountIn P (V j) 0) = rootCountIn P J 0 from hMass']
  have hPosM : 0<M := div_pos (by exact_mod_cast hmK) hn
  have hPosN : 0<N := div_pos (by exact_mod_cast hmJ) hn
  have hAux (t : ℝ) (ht : 0<t) :
      K ⊆ {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)} ∧
      J ⊆ {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)} := by
    have H : K∪J ⊆ {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)} := by
      rw [hcover]
      intro z hz
      exact (show ‖P.eval z‖ ≤ Real.exp ((P.natDegree:ℝ)*0) from hz).trans
        (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left ht.le hn.le))
    exact ⟨subset_union_left.trans H,subset_union_right.trans H⟩
  have A₁ := polynomial_grouped_side_area x P hm hd hn hT.le le_rfl hr₁
    (hM.symm ▸ hPosM) (fun t ht hreg =>
      polynomial_selected_lens_transfer x P hd ht.2 hr₁ hreg (hFav t ht hreg)
        hPair (subset_inter hCov (hAux t ht.1).1) hnK)
  have A₂ := polynomial_grouped_side_area y P hm hd hn hT.le le_rfl hr₂
    (hN.symm ▸ hPosN) (fun t ht hreg =>
      polynomial_selected_lens_transfer y P hd ht.2 hr₂ hreg (hFav t ht hreg)
        hPair' (subset_inter hCov' (hAux t ht.1).2) hnJ)
  change Real.pi*r₁^2*definedY ((T-0)/(∑ i, (rootCountIn P (U i) 0:ℝ)/P.natDegree)) ≤ _ at A₁
  change Real.pi*r₂^2*definedY ((T-0)/(∑ i, (rootCountIn P (V i) 0:ℝ)/P.natDegree)) ≤ _ at A₂
  rw [sub_zero,hM] at A₁
  rw [sub_zero,hN] at A₂
  have hCross (i : ι) (j : κ) : Disjoint (U i) (V j) := by
    apply Set.disjoint_left.mpr
    intro z hz hz'
    have eU : connectedComponentIn (polynomialOpenLogSublevel P P.natDegree T) z = U i :=
      (connectedComponentIn_eq hz).symm
    have eV : connectedComponentIn (polynomialOpenLogSublevel P P.natDegree T) z = V j :=
      (connectedComponentIn_eq hz').symm
    apply hMeet' j
    change Disjoint (V j) J
    rw [← eV, eU]
    exact hDis.mono_left (subset_iUnion U i)
  let W : ι ⊕ κ → Set ℂ := Sum.elim U V
  have hPairW : Pairwise (Disjoint on W) := by
    rintro (i|i) (j|j) hij
    · exact hPair (fun h => hij (congrArg Sum.inl h))
    · exact hCross i j
    · exact (hCross j i).symm
    · exact hPair' (fun h => hij (congrArg Sum.inr h))
  have hWH (i : ι ⊕ κ) : W i ⊆ H := by
    rcases i with i|i
    · intro z hz
      change ‖P.eval z‖ ≤ _
      have hz' : z ∈ polynomialOpenLogSublevel P P.natDegree T :=
        connectedComponentIn_subset (polynomialOpenLogSublevel P P.natDegree T) (x i) hz
      exact (show ‖P.eval z‖ < _ from hz').le
    · intro z hz
      change ‖P.eval z‖ ≤ _
      have hz' : z ∈ polynomialOpenLogSublevel P P.natDegree T :=
        connectedComponentIn_subset (polynomialOpenLogSublevel P P.natDegree T) (y i) hz
      exact (show ‖P.eval z‖ < _ from hz').le
  have hf : volume H ≠ ⊤ := (isCompact_polynomial_norm_sublevel P hd _).measure_lt_top.ne
  have hUW : (⋃ i, W i) ⊆ H := iUnion_subset hWH
  have hEqW : (volume (⋃ i, W i)).toReal = ∑ i, (volume (W i)).toReal :=
    measure_real_finite_disjoint_sum volume W (fun i => by
      rcases i with i|i <;> exact
        (isOpen_lt P.continuous.norm continuous_const).connectedComponentIn.measurableSet)
      hPairW (fun i => ne_top_of_le_ne_top hf (measure_mono (hWH i)))
  have Hsum := ENNReal.toReal_mono hf (measure_mono hUW)
  rw [hEqW,Fintype.sum_sum_type] at Hsum
  have eU (i : ι) : polynomialRestrictedLogSublevelArea P P.natDegree (U i) T =
      (volume (U i)).toReal := by
    change (volume (U i ∩ H)).toReal = _
    rw [inter_eq_left.mpr (show U i ⊆ H from hWH (Sum.inl i))]
  have eV (j : κ) : polynomialRestrictedLogSublevelArea P P.natDegree (V j) T =
      (volume (V j)).toReal := by
    change (volume (V j ∩ H)).toReal = _
    rw [inter_eq_left.mpr (show V j ⊆ H from hWH (Sum.inr j))]
  change _ ≤ ∑ i, polynomialRestrictedLogSublevelArea P P.natDegree (U i) T at A₁
  change _ ≤ ∑ j, polynomialRestrictedLogSublevelArea P P.natDegree (V j) T at A₂
  simp_rw [eU] at A₁
  simp_rw [eV] at A₂
  change (∑ i, (volume (U i)).toReal) + (∑ j, (volume (V j)).toReal) ≤
      polynomialLogSublevelArea P P.natDegree T at Hsum
  rw [mul_add]
  exact (add_le_add (by simpa only [mul_assoc] using A₁) (by simpa only [mul_assoc] using A₂)).trans Hsum

end Lemniscate22
#print axioms Lemniscate22.polynomial_merger_two_side_area
