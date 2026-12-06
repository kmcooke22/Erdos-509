import FeketeInductiveTransfer
import DiskCoverContentCalculus

namespace Lemniscate22
open Set Complex Polynomial
open scoped Polynomial

/-- The lower-component induction bounds the content of a true compact
merger side at its exact capacity, even if no optimal cover of the side
has yet been exhibited. -/
theorem merger_side_content_bound {ι : Type*} [Fintype ι] (E : ι → Set ℂ)
    (hconn : ∀ i, IsConnected (E i)) (hK : IsCompact (⋃ i, E i))
    (hcap : 0<Complex.logCapacity (⋃ i, E i))
    {m : ℕ} (hcard : Fintype.card ι < m) {B : ℝ} (hB : 0<B)
    (hind : ∀ (P : ℂ[X]) (r : ℝ), P.Monic → 0 < P.natDegree → 0 < r →
      r ∉ criticalNormValues P → (polynomialOpenComponents P r).ncard < m →
      CoveredAtCost {z : ℂ | ‖P.eval z‖ ≤ r}
        (B * Complex.logCapacity {z : ℂ | ‖P.eval z‖ ≤ r})) :
    diskCoverContent (⋃ i, E i) ≤ B*Complex.logCapacity (⋃ i, E i) := by
  apply le_of_forall_gt
  intro R hR
  let b := (Complex.logCapacity (⋃ i, E i)+R/B)/2
  have hb : Complex.logCapacity (⋃ i, E i)<b := by
    dsimp [b]
    linarith [(lt_div_iff₀ hB).mpr (by simpa [mul_comm] using hR)]
  have hbr : B*b<R := by
    dsimp [b]
    field_simp
    nlinarith
  have hi : (⋃ i, E i).Infinite := by
    intro h
    exact hcap.ne' (Complex.logCapacity_of_finite h)
  have H := coveredAtCost_side_of_fewer_polynomial_components E
    (fun i => (hconn i).nonempty) (fun i => (hconn i).isPreconnected) hK hi hcard hB.le hb hind
  exact (diskCoverContent_le_of_covered H).trans_lt hbr

end Lemniscate22
#print axioms Lemniscate22.merger_side_content_bound
