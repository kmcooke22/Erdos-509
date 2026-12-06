import PolynomialRegularComponentMeasures
import PolynomialExactClockBound
import FixedDiskCoverLimit

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory Metric
open scoped Polynomial ENNReal
noncomputable section

/-- The individual sharp geometric inequality and the hull-perimeter
comparison, in the form needed for a single actual compact component. -/
structure CompactLensWitness (K : Set ℂ) where
  center : ℂ
  radius : ℝ
  q : ℝ
  radius_nonneg : 0 ≤ radius
  covers : K ⊆ closedBall center radius
  quotient_range : q ∈ Icc 4 (2*Real.pi)
  lens : (volume K).toReal ≤ radius^2 * lensAreaEnvelope q
  compare : radius*q ≤ (Measure.hausdorffMeasure 1 (frontier K)).toReal

def PolynomialLevelFavard (P : ℂ[X]) (t : ℝ) : Prop :=
  ∀ U : polynomialOpenComponents P (Real.exp ((P.natDegree:ℝ)*t)),
    Nonempty (CompactLensWitness (closure (U : Set ℂ)))

theorem polynomial_build_lensComponentData (P : ℂ[X]) (hd : 0 < P.natDegree)
    {t R : ℝ} (ht : 0 ≤ t)
    (hreg : Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P)
    (hG : PolynomialLevelFavard P t) (hcov : ¬ FixedCoverAtCost (unitLemniscate P) P.natDegree R) :
    Nonempty (LensComponentData R (polynomialLogSublevelArea P P.natDegree t)
      (Measure.hausdorffMeasure 1 (frontier
        {z : ℂ | ‖P.eval z‖ ≤ Real.exp ((P.natDegree:ℝ)*t)})).toReal) := by
  classical
  let r := Real.exp ((P.natDegree:ℝ)*t)
  let K := {z : ℂ | ‖P.eval z‖ ≤ r}
  let W := polynomialOpenComponents P r
  letI : Fintype W := (polynomialOpenComponents_finite P hd r).fintype
  let k := Fintype.card W
  let e : Fin k ≃ W := (Fintype.equivFin W).symm
  let B (i : Fin k) := closure ((e i : W) : Set ℂ)
  let D (i : Fin k) : CompactLensWitness (B i) := Classical.choice (hG (e i))
  let A (i : Fin k) := volume (B i)
  let L (i : Fin k) := Measure.hausdorffMeasure 1 (frontier (B i))
  have hr : 0 < r := Real.exp_pos _
  have hn : 0 < (P.natDegree:ℝ) := by exact_mod_cast hd
  have Hreg (z : ℂ) (hz : ‖P.eval z‖ = r) : P.derivative.eval z ≠ 0 :=
    fun h => hreg ⟨z,h,hz⟩
  have Hsub (i : Fin k) : B i ⊆ K := by
    rw [← show (⋃ U : W, closure (U : Set ℂ)) = K from polynomialOpenComponents_closure_union P hd hr]
    exact subset_iUnion (fun U : W => closure (U : Set ℂ)) (e i)
  have Hcompact (i : Fin k) : IsCompact (B i) :=
    (isCompact_polynomial_norm_sublevel P hd r).of_isClosed_subset isClosed_closure (Hsub i)
  have HL (i : Fin k) : frontier (B i) ⊆ frontier K := by
    rw [show frontier (B i) = frontier ((e i : W) : Set ℂ) from
      polynomialOpenComponent_frontier_closure P hd hr (e i)]
    rw [← show (⋃ U : W, frontier (U : Set ℂ)) = frontier K from
      polynomialOpenComponents_frontiers_union P hd hr]
    exact subset_iUnion (fun U : W => frontier (U : Set ℂ)) (e i)
  have Lfin : Measure.hausdorffMeasure 1 (frontier K) ≠ ⊤ :=
    polynomial_regular_level_length_ne_top P hd hn hreg
  have Lfin' (i : Fin k) : L i ≠ ⊤ := ne_top_of_le_ne_top Lfin (measure_mono (HL i))
  have Afin' (i : Fin k) : A i ≠ ⊤ := (Hcompact i).measure_lt_top.ne
  have ecA : volume K = ∑ i, A i := by
    rw [show volume K = ∑' U : W, volume (closure (U : Set ℂ)) from
      polynomialOpenComponents_measure_sum P hd hr Hreg volume,
      ← e.tsum_eq (fun U : W => volume (closure (U : Set ℂ))),tsum_fintype]
  have ecL : Measure.hausdorffMeasure 1 (frontier K) = ∑ i, L i := by
    rw [show Measure.hausdorffMeasure 1 (frontier K) = ∑' U : W,
        Measure.hausdorffMeasure 1 (frontier (U : Set ℂ)) from
      polynomialOpenComponents_perimeter_sum P hd hr Hreg,
      ← e.tsum_eq (fun U : W => Measure.hausdorffMeasure 1 (frontier (U : Set ℂ))),tsum_fintype]
    exact Finset.sum_congr rfl fun i _ => congrArg _ (polynomialOpenComponent_frontier_closure P hd hr (e i)).symm
  have hp0 : P ≠ 0 := fun h => by simp [h] at hd
  let fromRoot (z : ↥P.roots.toFinset) : W :=
    ⟨connectedComponentIn {w : ℂ | ‖P.eval w‖ < r} z,
      ⟨z,(Polynomial.mem_roots hp0).mp (Multiset.mem_toFinset.mp z.property),rfl⟩⟩
  have hsurj : Function.Surjective fromRoot := by
    rintro ⟨U,z,hz,rfl⟩
    refine ⟨⟨z,Multiset.mem_toFinset.mpr ((Polynomial.mem_roots hp0).mpr hz)⟩,rfl⟩
  have hk : k ≤ P.natDegree :=
    (Fintype.card_le_of_surjective fromRoot hsurj).trans
      ((Fintype.card_coe P.roots.toFinset).le.trans
        ((Multiset.toFinset_card_le _).trans (Polynomial.card_roots' P)))
  have hR : R ≤ ∑ i, (D i).radius := by
    by_contra! H
    apply hcov
    apply FixedCoverAtCost.mono_size _ hk
    refine ⟨fun i => (D i).center,fun i => (D i).radius,fun i => (D i).radius_nonneg,?_,H.le⟩
    intro z hz
    have hzK : z ∈ K := (show ‖P.eval z‖ ≤ 1 from hz).trans (Real.one_le_exp (mul_nonneg hn.le ht))
    rw [← show (⋃ U : W, closure (U : Set ℂ)) = K from polynomialOpenComponents_closure_union P hd hr] at hzK
    obtain ⟨U,hU⟩ := mem_iUnion.mp hzK
    obtain ⟨i,rfl⟩ := e.surjective U
    exact mem_iUnion.mpr ⟨i,(D i).covers hU⟩
  refine ⟨⟨k,fun i => (D i).radius,fun i => (D i).q,
    fun i => (A i).toReal,fun i => (L i).toReal,
    fun i => (D i).radius_nonneg,hR,fun i => (D i).quotient_range,
    fun i => ENNReal.toReal_nonneg,fun i => (D i).lens,fun i => (D i).compare,
    fun i => ENNReal.toReal_nonneg,?_,?_,?_,ENNReal.toReal_nonneg⟩⟩
  · intro i
    have H := planar_iso_transport planar_isoperimetry_verified (B i) (Hcompact i)
    have H' := ENNReal.toReal_mono (ENNReal.pow_ne_top (Lfin' i)) H
    simpa [A,L,ENNReal.toReal_mul,ENNReal.toReal_pow,ENNReal.toReal_ofReal Real.pi_pos.le] using H'
  · change (∑ i, (A i).toReal) = (volume K).toReal
    rw [ecA,ENNReal.toReal_sum (fun i _ => Afin' i)]
  · change (∑ i, (L i).toReal) ≤ (Measure.hausdorffMeasure 1 (frontier K)).toReal
    rw [ecL,ENNReal.toReal_sum (fun i _ => Lfin' i)]

/-- With the single-component Favard geometry, every cost above the
manuscript's exact constant has a finite closed disk cover. -/
theorem polynomial_cover_above_stated_constant_of_favard (P : ℂ[X]) (hm : P.Monic)
    (hd : 0 < P.natDegree)
    (hG : ∀ t ∈ Ioo 0 saturationTime,
      Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P → PolynomialLevelFavard P t)
    {R : ℝ} (hR : (∏' n : ℕ, statedLensConstantFactor n) < R) :
    FixedCoverAtCost (unitLemniscate P) P.natDegree R := by
  by_contra hcov
  have hRp : 0 < R := (show 0 < ∏' n : ℕ, statedLensConstantFactor n from
    lens_exact_stated_product ▸ Real.exp_pos _).trans hR
  have H := polynomial_radius_le_exact_product_of_lens_geometry P hm hd hRp
    (fun t ht hreg => polynomial_build_lensComponentData P hd ht.1.le hreg (hG t ht hreg) hcov)
  exact (not_lt_of_ge H) hR

/-- Theorem 1(a) at the exact infinite-product constant, conditional only on
the sharp single-component lens geometry. The cost is attained. -/
theorem polynomial_cover_at_stated_constant_of_favard (P : ℂ[X]) (hm : P.Monic)
    (hd : 0 < P.natDegree)
    (hG : ∀ t ∈ Ioo 0 saturationTime,
      Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P → PolynomialLevelFavard P t) :
    CoveredAtCost (unitLemniscate P) (∏' n : ℕ, statedLensConstantFactor n) := by
  apply FixedCoverAtCost.toCoveredAtCost (N := P.natDegree)
  apply fixedCoverAtCost_of_forall_gt
  · rw [← lens_exact_stated_product]
    exact (Real.exp_pos _).le
  · exact (isCompact_polynomial_norm_sublevel P hd 1).isBounded
  · exact fun _ h => polynomial_cover_above_stated_constant_of_favard P hm hd hG h

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_build_lensComponentData
#print axioms Lemniscate22.polynomial_cover_above_stated_constant_of_favard
#print axioms Lemniscate22.polynomial_cover_at_stated_constant_of_favard
