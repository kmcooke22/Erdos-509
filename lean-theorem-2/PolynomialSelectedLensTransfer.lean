import PolynomialSelectedLensGeometry
import PolynomialSelectedComponentPartition
import PolynomialGroupedSideClock

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory
open scoped Polynomial ENNReal BigOperators Function

theorem measure_real_finite_disjoint_sum {α ι : Type*} [MeasurableSpace α] [Fintype ι]
    (μ : Measure α) (K : ι → Set α) (hm : ∀ i, MeasurableSet (K i))
    (hd : Pairwise (Disjoint on K)) (hf : ∀ i, μ (K i) ≠ ⊤) :
    (μ (⋃ i, K i)).toReal = ∑ i, (μ (K i)).toReal := by
  rw [measure_iUnion hd hm,tsum_fintype,ENNReal.toReal_sum (fun i _ => hf i)]

/-- Selected-component geometry supplies precisely the grouped side
perimeter input of the two-phase area lower bound. -/
theorem polynomial_selected_lens_transfer {ι : Type*} [Fintype ι] (x : ι → ℂ)
    (P : ℂ[X]) (hd : 0<P.natDegree) {B t R : ℝ} (htB : t<B) (hR : 0<R)
    (hreg : Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P)
    (hG : PolynomialLevelFavard P t)
    (hDisj : Pairwise (Disjoint on (fun i =>
      polynomialUpperBandComponent P P.natDegree B (x i))))
    {K : Set ℂ} (hK : K ⊆ (⋃ i, polynomialUpperBandComponent P P.natDegree B (x i)) ∩
      {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)})
    (hnot : ¬ FixedCoverAtCost K P.natDegree R) :
    let U (i : ι) := polynomialUpperBandComponent P P.natDegree B (x i)
    let A := ∑ i, polynomialRestrictedLogSublevelArea P P.natDegree (U i) t
    let L := ∑ i, (Measure.hausdorffMeasure 1 (U i ∩ frontier
      {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)})).toReal
    (2*Real.pi)*scaledLensRate actualLensPerimeterProfile R A ≤ L^2 := by
  classical
  intro U A L
  let q := Real.exp ((P.natDegree:ℝ)*t)
  let Q := Real.exp ((P.natDegree:ℝ)*B)
  let V := polynomialOpenComponents P q
  let H := {z : ℂ | ‖P.eval z‖≤q}
  let Uall := ⋃ i, U i
  let W := {V' : V // closure (V' : Set ℂ) ⊆ Uall}
  letI : Fintype V := (polynomialOpenComponents_finite P hd q).fintype
  letI : Fintype W := Fintype.ofFinite W
  let k := Fintype.card W
  let e : Fin k ≃ W := (Fintype.equivFin W).symm
  let K' (i : Fin k) := closure ((e i).val : Set ℂ)
  have hn : (0:ℝ)<P.natDegree := by exact_mod_cast hd
  have hq : 0<q := Real.exp_pos _
  have hqQ : q<Q := Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left htB hn)
  obtain ⟨hPart,hFront⟩ := polynomial_selected_restriction_partition hd hq hqQ x
  change Uall ∩ H = (⋃ w : W, closure (w.val : Set ℂ)) at hPart
  change Uall ∩ frontier H = (⋃ w : W, frontier (closure (w.val : Set ℂ))) at hFront
  have hPu : Uall ∩ H = ⋃ i, K' i := by
    rw [hPart]; ext z
    constructor
    · intro h; obtain ⟨w,hw⟩ := mem_iUnion.mp h
      obtain ⟨i,rfl⟩ := e.surjective w
      exact mem_iUnion.mpr ⟨i,hw⟩
    · intro h; obtain ⟨i,hi⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨e i,hi⟩
  have hFu : Uall ∩ frontier H = ⋃ i, frontier (K' i) := by
    rw [hFront]; ext z
    constructor
    · intro h; obtain ⟨w,hw⟩ := mem_iUnion.mp h
      obtain ⟨i,rfl⟩ := e.surjective w
      exact mem_iUnion.mpr ⟨i,hw⟩
    · intro h; obtain ⟨i,hi⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨e i,hi⟩
  have hp0 : P ≠ 0 := fun h => by simp [h] at hd
  let fromRoot (z : ↥P.roots.toFinset) : V :=
    ⟨connectedComponentIn {w : ℂ | ‖P.eval w‖ < q} z,
      ⟨z,(Polynomial.mem_roots hp0).mp (Multiset.mem_toFinset.mp z.property),rfl⟩⟩
  have hs : Function.Surjective fromRoot := by
    rintro ⟨_,z,hz,rfl⟩
    exact ⟨⟨z,Multiset.mem_toFinset.mpr ((Polynomial.mem_roots hp0).mpr hz)⟩,rfl⟩
  have hk : k ≤ P.natDegree :=
    (Fintype.card_le_of_injective Subtype.val (Subtype.val_injective : Function.Injective (Subtype.val : W → V))).trans
      ((Fintype.card_le_of_surjective fromRoot hs).trans
        ((Fintype.card_coe P.roots.toFinset).le.trans
          ((Multiset.toFinset_card_le _).trans (Polynomial.card_roots' P))))
  have hGeo := polynomial_selected_lens_geometry P hd hR hreg hG hk (fun i => (e i).val)
    (hK.trans hPu.subset) hnot
  have gReg (z : ℂ) (hz : ‖P.eval z‖ = q) : P.derivative.eval z ≠ 0 :=
    fun H => hreg ⟨z,H,hz⟩
  have hSub (i : Fin k) : K' i ⊆ H := by
    change closure ((e i).val : Set ℂ) ⊆ {z : ℂ | ‖P.eval z‖ ≤ q}
    rw [← polynomialOpenComponents_closure_union P hd hq]
    exact subset_iUnion (fun w : V => closure (w : Set ℂ)) (e i).val
  have hFrontSub (i : Fin k) : frontier (K' i) ⊆ frontier H := by
    rw [show frontier (K' i) = frontier ((e i).val : Set ℂ) from
      polynomialOpenComponent_frontier_closure P hd hq (e i).val,
      ← polynomialOpenComponents_frontiers_union P hd hq]
    exact subset_iUnion (fun w : V => frontier (w : Set ℂ)) (e i).val
  have hlf : Measure.hausdorffMeasure 1 (frontier H) ≠ ⊤ :=
    polynomial_regular_level_length_ne_top P hd hn hreg
  have haf : volume H ≠ ⊤ := (isCompact_polynomial_norm_sublevel P hd q).measure_lt_top.ne
  have hDisc : Pairwise (Disjoint on K') := fun i j hij =>
    polynomialOpenComponents_closures_disjoint P hq gReg
      (fun he => hij (e.injective (Subtype.ext he)))
  have hUB (i : ι) : MeasurableSet (U i) :=
    (isOpen_lt P.continuous.norm continuous_const).connectedComponentIn.measurableSet
  have hA : (volume (Uall∩H)).toReal = A := by
    rw [iUnion_inter]
    exact measure_real_finite_disjoint_sum volume (fun i => U i∩H)
      (fun i => (hUB i).inter (isClosed_le P.continuous.norm continuous_const).measurableSet)
      (fun i j hij => (hDisj hij).mono inter_subset_left inter_subset_left)
      (fun i => ne_top_of_le_ne_top haf (measure_mono inter_subset_right))
  have hL : ((Measure.hausdorffMeasure 1) (Uall∩frontier H)).toReal = L := by
    rw [iUnion_inter]
    exact measure_real_finite_disjoint_sum (Measure.hausdorffMeasure 1)
      (fun i => U i∩frontier H) (fun i => (hUB i).inter isClosed_frontier.measurableSet)
      (fun i j hij => (hDisj hij).mono inter_subset_left inter_subset_left)
      (fun i => ne_top_of_le_ne_top hlf (measure_mono inter_subset_right))
  rw [hPu,measure_real_finite_disjoint_sum volume K' (fun _ => isClosed_closure.measurableSet)
    hDisc (fun i => ne_top_of_le_ne_top haf (measure_mono (hSub i)))] at hA
  rw [hFu,measure_real_finite_disjoint_sum (Measure.hausdorffMeasure 1)
    (fun i => frontier (K' i)) (fun _ => isClosed_frontier.measurableSet)
    (fun i j hij => (hDisc hij).mono (isClosed_closure.frontier_subset)
      (isClosed_closure.frontier_subset))
    (fun i => ne_top_of_le_ne_top hlf (measure_mono (hFrontSub i)))] at hL
  rwa [← hA,← hL]

end Lemniscate22
#print axioms Lemniscate22.polynomial_selected_lens_transfer
