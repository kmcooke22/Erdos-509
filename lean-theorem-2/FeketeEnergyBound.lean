import FeketeRootPolynomial
import PaperLib.Analysis.Complex.LogarithmicCapacity.Basic

namespace Lemniscate22
open Set Finset Complex Polynomial
open scoped Polynomial

/-- The finite Fekete product bounds capacity from above after the
usual normalization. In particular its off-diagonal logarithmic
energy has the upper bound needed for a regularized charge. -/
theorem capacity_pow_le_fekete_maximum {n : ℕ} (hn : 0<n) {K : Set ℂ}
    (hK : IsCompact K) {a : Fin (n+1) → ℂ} (ha : ∀ i, a i ∈ K)
    (hinj : Function.Injective a)
    (hmax : ∀ c : Fin (n+1) → ℂ, (∀ i, c i ∈ K) → feketeTotal c ≤ feketeTotal a) :
    (Complex.logCapacity K)^(n*(n+1)) ≤ feketeTotal a := by
  classical
  let c := Complex.logCapacity K
  have hc : 0 ≤ c := Complex.logCapacity_nonneg _
  by_contra! h
  have H : ∃ i, feketeRow a i < c^n := by
    by_contra! H'
    have Z := Finset.prod_le_prod (s := (Finset.univ : Finset (Fin (n+1))))
      (f := fun _ => c^n) (g := feketeRow a)
      (fun _ _ => pow_nonneg hc _) (fun i _ => H' i)
    rw [Finset.prod_const,Finset.card_univ,Fintype.card_fin,← pow_mul,← feketeTotal] at Z
    exact h.not_ge Z
  obtain ⟨i,hi⟩ := H
  let D := (Finset.univ : Finset (Fin (n+1))).erase i
  let P : ℂ[X] := ∏ j ∈ D, (X-C (a j))
  have hPm : P.Monic := monic_prod_X_sub_C a D
  have hPn : P.natDegree=n := by simp [P,D,Finset.card_erase_of_mem (Finset.mem_univ i)]
  have hbound (z : ℂ) (hz : z ∈ K) : ‖P.eval z‖ ≤ feketeRow a i := by
    have HU : ∀ j, Function.update a i z j ∈ K := by
      intro j
      by_cases hji : j=i
      · simpa [hji] using hz
      · simpa [Function.update_of_ne hji] using ha j
    simpa [P,D,eval_prod,norm_prod] using feketeRow_update_le a i z hinj (hmax _ HU)
  have E := Complex.logCapacity_le_of_monic hK.isBounded hPm (by omega : 1 ≤ P.natDegree) (feketeRow_nonneg a i) hbound
  rw [hPn] at E
  have E' := pow_le_pow_left₀ hc E n
  rw [Real.rpow_inv_natCast_pow (feketeRow_nonneg a i) (by omega : n ≠ 0)] at E'
  exact hi.not_ge E'

end Lemniscate22
#print axioms Lemniscate22.capacity_pow_le_fekete_maximum
