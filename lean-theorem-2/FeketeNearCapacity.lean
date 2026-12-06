import ChebyshevGeometricAdapter
import PaperLib.Analysis.Complex.LogarithmicCapacity.Basic

namespace Lemniscate22
open Set Filter Complex Polynomial
open scoped Polynomial Topology

/-- Every compact set covered by finitely many nonempty connected pieces
admits a regular polynomial enclosure arbitrarily close in capacity
with no more open components than pieces in the given cover. -/
theorem exists_regular_controlled_enclosure_near_capacity {ι : Type*} [Fintype ι]
    (E : ι → Set ℂ) (hne : ∀ i, (E i).Nonempty)
    (hconn : ∀ i, IsPreconnected (E i)) (hK : IsCompact (⋃ i, E i))
    (hKi : (⋃ i, E i).Infinite) {b : ℝ} (hb : Complex.logCapacity (⋃ i, E i) < b) :
    ∃ (P : ℂ[X]) (r : ℝ), P.Monic ∧ 0 < P.natDegree ∧ 0 < r ∧
      Complex.logCapacity {z : ℂ | ‖P.eval z‖ ≤ r} < b ∧
      r ∉ criticalNormValues P ∧
      (⋃ i, E i) ⊆ {z : ℂ | ‖P.eval z‖ < r} ∧
      (polynomialOpenComponents P r).ncard ≤ Fintype.card ι := by
  let K := ⋃ i, E i
  let c := Complex.logCapacity K
  have hc : 0 ≤ c := Complex.logCapacity_nonneg _
  let d := (c+b)/2
  have hcd : c < d := by dsimp [d,c]; linarith
  have hd : 0 < d := hc.trans_lt hcd
  have hdb : d < b := by dsimp [d,c]; linarith
  choose p hpm hpn hpr using fun n => Complex.exists_monic_chebyshevPolynomial hK hKi.nonempty n
  have hL : Tendsto (fun j : ℕ => Real.rpow (Complex.chebyshevNumber j K) ((1:ℝ)/j))
      atTop (𝓝 c) := by
    change Tendsto (fun j : ℕ => (Complex.chebyshevNumber j K) ^ ((1:ℝ)/j)) atTop (𝓝 c)
    apply (tendsto_add_atTop_iff_nat 1).mp
    simpa only [one_div] using Complex.tendsto_chebyshevNumber_rpow_inv hK.isBounded
  obtain ⟨C, hC, hG⟩ := monic_geometric_bound_of_root_limit
    (fun j => Complex.chebyshevNumber_nonneg j K) hd hcd hL
  obtain ⟨P, r, hp, hP, hr, hrb, hcrit, hsub, hcard⟩ :=
    exists_regular_controlled_enclosure_of_monic_geometric E hne hconn hK hKi p hC hd hdb hpn hpm
      (fun j z hz => (hpr j z hz).trans (hG j))
  let δ := r ^ ((P.natDegree:ℝ)⁻¹)
  have hδ : 0 ≤ δ := Real.rpow_nonneg hr.le _
  have hδr : δ ^ P.natDegree = r := Real.rpow_inv_natCast_pow hr.le (by omega)
  have hδb : δ < b := by
    by_contra! h
    have H : b^P.natDegree ≤ δ^P.natDegree := pow_le_pow_left₀ (lt_trans hd hdb).le h _
    rw [hδr] at H
    exact (not_le_of_gt hrb) H
  refine ⟨P, r, hp, hP, hr, ?_, hcrit, hsub, hcard⟩
  rw [← hδr, Complex.logCapacity_lemniscate hp hP hδ]
  exact hδb

end Lemniscate22

#print axioms Lemniscate22.exists_regular_controlled_enclosure_near_capacity
