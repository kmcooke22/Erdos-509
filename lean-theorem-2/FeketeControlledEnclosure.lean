import FeketeChebyshevBound
import PolynomialComponentControlledApprox
import PolynomialCriticalLevels
import Mathlib.Order.Interval.Set.Infinite

namespace Lemniscate22
open Set Complex Polynomial Filter
open scoped Polynomial

/-- A regular polynomial enclosure with a controlled level and no increase
in the number of components. The geometric monic estimates are the input
to be supplied by Chebyshev convergence. -/
theorem exists_regular_controlled_enclosure_of_monic_geometric {ι : Type*} [Fintype ι]
    (E : ι → Set ℂ) (hne : ∀ i, (E i).Nonempty)
    (hconn : ∀ i, IsPreconnected (E i)) (hK : IsCompact (⋃ i, E i))
    (hKi : (⋃ i, E i).Infinite)
    (p : ℕ → ℂ[X]) {C d b : ℝ} (hC : 0 ≤ C) (hd : 0 < d) (hdb : d < b)
    (hp : ∀ j, (p j).natDegree = j) (hm : ∀ j, (p j).Monic)
    (hB : ∀ j z, z ∈ (⋃ i, E i) → ‖(p j).eval z‖ ≤ C*d^j) :
    ∃ (P : ℂ[X]) (r : ℝ), P.Monic ∧ 0 < P.natDegree ∧
      0 < r ∧ r < b^P.natDegree ∧ r ∉ criticalNormValues P ∧
      (⋃ i, E i) ⊆ {z : ℂ | ‖P.eval z‖ < r} ∧
      (polynomialOpenComponents P r).ncard ≤ Fintype.card ι := by
  let q := (d+b)/2
  have hq : 0 < q := by dsimp [q]; linarith
  have hqd : d < q := by dsimp [q]; linarith
  have hqb : q < b := by dsimp [q]; linarith
  have H := eventually_fekete_bound_of_monic_geometric p hC hd hqd hp hm hB
  obtain ⟨k, hk, hk1⟩ := (H.and (eventually_ge_atTop (1:ℕ))).exists
  let g := hKi.natEmbedding _
  let a₀ : Fin (2*k+1) → ℂ := fun i => g i.val
  have ha₀ (i : Fin (2*k+1)) : a₀ i ∈ ⋃ i, E i := (g i.val).property
  have hai : Function.Injective a₀ := by
    intro i j hij
    exact Fin.ext (g.injective (Subtype.ext hij))
  obtain ⟨P, hPm, hPn, hPr, hP⟩ := exists_monic_all_roots_in_of_fekete_bound
    hK ha₀ hai (pow_pos hq (2*k)) hk
  have hPpos : 0 < P.natDegree := by omega
  have ht : q^(2*k) < b^P.natDegree := by
    rw [hPn]
    exact pow_lt_pow_left₀ hqb hq.le (by omega)
  obtain ⟨r, hr, hr'⟩ := (Ioo_infinite ht).exists_notMem_finset
    (finite_criticalNormValues P hPpos).toFinset
  have hrc : r ∉ criticalNormValues P := by
    simpa using hr'
  have hrp := (pow_pos hq (2*k)).trans hr.1
  have hsub : (⋃ i, E i) ⊆ {z : ℂ | ‖P.eval z‖ < r} :=
    fun z hz => (hP z hz).trans_lt hr.1
  exact ⟨P, r, hPm, hPpos, hrp, hr.2, hrc, hsub,
    polynomialOpenComponents_card_le_of_root_cover P hPpos hrp E hne hconn
      (fun i => (subset_iUnion E i).trans hsub) hPr⟩

end Lemniscate22
#print axioms Lemniscate22.exists_regular_controlled_enclosure_of_monic_geometric
