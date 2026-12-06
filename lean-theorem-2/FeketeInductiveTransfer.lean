import FeketeNearCapacity
import LemniscateStatement

namespace Lemniscate22
open Set Complex Polynomial
open scoped Polynomial

/-- A bound for polynomial sublevels with fewer than m components carries
over, with arbitrary capacity slack, to any compact side with fewer than
m connected pieces. -/
theorem coveredAtCost_side_of_fewer_polynomial_components {ι : Type*} [Fintype ι]
    (E : ι → Set ℂ) (hne : ∀ i, (E i).Nonempty) (hconn : ∀ i, IsPreconnected (E i))
    (hK : IsCompact (⋃ i, E i)) (hKi : (⋃ i, E i).Infinite)
    {m : ℕ} (hcard : Fintype.card ι < m) {B b : ℝ} (hB : 0 ≤ B)
    (hb : Complex.logCapacity (⋃ i, E i) < b)
    (hind : ∀ (P : ℂ[X]) (r : ℝ), P.Monic → 0 < P.natDegree → 0 < r →
      r ∉ criticalNormValues P → (polynomialOpenComponents P r).ncard < m →
      CoveredAtCost {z : ℂ | ‖P.eval z‖ ≤ r}
        (B * Complex.logCapacity {z : ℂ | ‖P.eval z‖ ≤ r})) :
    CoveredAtCost (⋃ i, E i) (B*b) := by
  obtain ⟨P, r, hm, hd, hr, hcap, hcrit, hsub, hcount⟩ :=
    exists_regular_controlled_enclosure_near_capacity E hne hconn hK hKi hb
  obtain ⟨n, c, ρ, hn, hcov, hsum⟩ := hind P r hm hd hr hcrit (hcount.trans_lt hcard)
  exact ⟨n, c, ρ, hn, (fun x hx => hcov (show ‖P.eval x‖ ≤ r from le_of_lt (hsub hx))),
    hsum.trans (mul_le_mul_of_nonneg_left hcap.le hB)⟩

end Lemniscate22
#print axioms Lemniscate22.coveredAtCost_side_of_fewer_polynomial_components
