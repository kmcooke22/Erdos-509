import PolynomialFavardAssembly

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory Metric
open scoped Polynomial ENNReal BigOperators

/-- The sharp lens estimate applies to any selected family of regular
polynomial components covering the original part of one merger side. -/
theorem polynomial_selected_lens_geometry (P : ℂ[X]) (hd : 0<P.natDegree)
    {t R : ℝ} (hR : 0<R)
    (hreg : Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P)
    (hG : PolynomialLevelFavard P t)
    {K : Set ℂ} {k : ℕ} (hk : k ≤ P.natDegree)
    (V : Fin k → polynomialOpenComponents P (Real.exp ((P.natDegree:ℝ)*t)))
    (hcov : K ⊆ ⋃ i, closure (V i : Set ℂ))
    (hnot : ¬ FixedCoverAtCost K P.natDegree R) :
    let A := ∑ i, (volume (closure (V i : Set ℂ))).toReal
    let L := ∑ i, (Measure.hausdorffMeasure 1 (frontier (closure (V i : Set ℂ)))).toReal
    (2*Real.pi)*scaledLensRate actualLensPerimeterProfile R A ≤ L^2 := by
  classical
  intro A L
  let r := Real.exp ((P.natDegree:ℝ)*t)
  let H := {z : ℂ | ‖P.eval z‖ ≤ r}
  let C (i : Fin k) := closure (V i : Set ℂ)
  let D (i : Fin k) : CompactLensWitness (C i) := Classical.choice (hG (V i))
  have hr : 0 < r := Real.exp_pos _
  have hn : 0 < (P.natDegree:ℝ) := by exact_mod_cast hd
  have hsub (i : Fin k) : C i ⊆ H := by
    rw [← show (⋃ U : polynomialOpenComponents P r, closure (U : Set ℂ)) = H from
      polynomialOpenComponents_closure_union P hd hr]
    exact subset_iUnion (fun U : polynomialOpenComponents P r => closure (U : Set ℂ)) (V i)
  have hC (i : Fin k) : IsCompact (C i) :=
    (isCompact_polynomial_norm_sublevel P hd r).of_isClosed_subset isClosed_closure (hsub i)
  have hF (i : Fin k) : frontier (C i) ⊆ frontier H := by
    rw [show frontier (C i) = frontier (V i : Set ℂ) from
      polynomialOpenComponent_frontier_closure P hd hr (V i)]
    rw [← show (⋃ U : polynomialOpenComponents P r, frontier (U : Set ℂ)) = frontier H from
      polynomialOpenComponents_frontiers_union P hd hr]
    exact subset_iUnion (fun U : polynomialOpenComponents P r => frontier (U : Set ℂ)) (V i)
  have hf : Measure.hausdorffMeasure 1 (frontier H) ≠ ⊤ :=
    polynomial_regular_level_length_ne_top P hd hn hreg
  have hfin (i : Fin k) : Measure.hausdorffMeasure 1 (frontier (C i)) ≠ ⊤ :=
    ne_top_of_le_ne_top hf (measure_mono (hF i))
  have hRsum : R ≤ ∑ i, (D i).radius := by
    by_contra! H'
    apply hnot
    apply FixedCoverAtCost.mono_size _ hk
    refine ⟨fun i => (D i).center,fun i => (D i).radius,fun i => (D i).radius_nonneg,?_,H'.le⟩
    intro z hz
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hcov hz)
    exact mem_iUnion.mpr ⟨i,(D i).covers hi⟩
  let data : LensComponentData R A L :=
    ⟨k,fun i => (D i).radius,fun i => (D i).q,
      fun i => (volume (C i)).toReal,fun i => (Measure.hausdorffMeasure 1 (frontier (C i))).toReal,
      fun i => (D i).radius_nonneg,hRsum,fun i => (D i).quotient_range,
      fun _ => ENNReal.toReal_nonneg,fun i => (D i).lens,fun i => (D i).compare,
      fun _ => ENNReal.toReal_nonneg,?_,rfl,le_rfl,
      Finset.sum_nonneg (fun _ _ => ENNReal.toReal_nonneg)⟩
  · exact data.lower_rate hR
  · intro i
    have H := planar_iso_transport planar_isoperimetry_verified (C i) (hC i)
    have H' := ENNReal.toReal_mono (ENNReal.pow_ne_top (hfin i)) H
    simpa [ENNReal.toReal_mul,ENNReal.toReal_pow,ENNReal.toReal_ofReal Real.pi_pos.le] using H'

end Lemniscate22
#print axioms Lemniscate22.polynomial_selected_lens_geometry
