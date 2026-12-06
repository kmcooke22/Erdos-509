import FeketeReplacement
import Mathlib.Algebra.Polynomial.Roots

namespace Lemniscate22
open Set Finset Complex Polynomial
open scoped Polynomial

/-- A finite-product bound supplies a monic polynomial with all roots in
the compact set and a uniform bound there. -/
theorem exists_monic_all_roots_in_of_fekete_bound {n : ℕ} {K : Set ℂ}
    (hK : IsCompact K) {a₀ : Fin (n+1) → ℂ} (ha₀ : ∀ i, a₀ i ∈ K)
    (ha₀i : Function.Injective a₀) {B : ℝ} (hB : 0 < B)
    (hbound : ∀ c : Fin (n+1) → ℂ, (∀ i, c i ∈ K) →
      feketeTotal c ≤ B ^ (n+1)) :
    ∃ P : ℂ[X], P.Monic ∧ P.natDegree = n ∧
      (∀ w, P.IsRoot w → w ∈ K) ∧ ∀ z ∈ K, ‖P.eval z‖ ≤ B := by
  obtain ⟨a, i, ha, -, hs⟩ := exists_fekete_omission hK ha₀ ha₀i hB
    (fun c hc => by simpa using hbound c hc)
  let D := (Finset.univ : Finset (Fin (n+1))).erase i
  let P : ℂ[X] := ∏ j ∈ D, (X-C (a j))
  have hd : P.natDegree = n := by
    simp [P, D, Finset.card_erase_of_mem (Finset.mem_univ i)]
  refine ⟨P, monic_prod_X_sub_C a D, hd, ?_, ?_⟩
  · intro w hw
    change (∏ j ∈ D, (X-C (a j))).IsRoot w at hw
    rw [Polynomial.isRoot_prod] at hw
    obtain ⟨j, _, hj⟩ := hw
    rw [Polynomial.IsRoot, eval_sub, eval_X, eval_C, sub_eq_zero] at hj
    exact hj ▸ ha j
  · intro z hz
    simpa [P, D, Polynomial.eval_prod, norm_prod] using hs z hz

end Lemniscate22
#print axioms Lemniscate22.exists_monic_all_roots_in_of_fekete_bound
