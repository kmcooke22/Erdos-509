import PolynomialLevelAreaContinuity
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Topology.Sequences

namespace Lemniscate22
open Set Complex Polynomial Filter Function
open scoped Topology Polynomial
noncomputable section

theorem polynomial_sub_C_monic {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree) (w : ℂ) :
    (P-C w).Monic := by
  apply Monic.sub_of_left
  · exact hm
  · exact lt_of_le_of_lt degree_C_le (natDegree_pos_iff_degree_pos.mp hd)

theorem polynomial_exists_root_tuple {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree) (w : ℂ) :
    ∃ f : Fin P.natDegree → ℂ,
      ((List.ofFn f : List ℂ) : Multiset ℂ) = (P-C w).roots := by
  let l := (P-C w).roots.toList
  have e : l.length = P.natDegree := by
    rw [show l.length = (P-C w).roots.card from Multiset.length_toList _,
      IsAlgClosed.card_roots_eq_natDegree,natDegree_sub_C]
  refine ⟨fun i => l.get (Fin.cast e.symm i),?_⟩
  have A : List.ofFn (fun i : Fin P.natDegree => l.get (Fin.cast e.symm i)) = l := by
    apply List.ext_get
    · simpa using e.symm
    · intro i h₁ h₂
      simp
  rw [A]
  exact Multiset.coe_toList _

theorem polynomial_root_tuple_factor {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {w : ℂ} {f : Fin P.natDegree → ℂ}
    (hf : ((List.ofFn f : List ℂ) : Multiset ℂ) = (P-C w).roots) :
    P-C w = ∏ i, (X-C (f i)) := by
  rw [(IsAlgClosed.splits (P-C w)).eq_prod_roots_of_monic (polynomial_sub_C_monic hm hd w),← hf]
  change (List.map (fun x : ℂ => X-C x) (List.ofFn f)).prod = _
  rw [List.map_ofFn,List.prod_ofFn]
  rfl

theorem polynomial_root_tuple_of_factor {P : ℂ[X]} {w : ℂ} {f : Fin P.natDegree → ℂ}
    (hf : P-C w = ∏ i, (X-C (f i))) :
    ((List.ofFn f : List ℂ) : Multiset ℂ) = (P-C w).roots := by
  rw [hf, ← List.prod_ofFn]
  change _ = (List.ofFn ((fun x : ℂ => X-C x) ∘ f)).prod.roots
  rw [← List.map_ofFn]
  exact (roots_multiset_prod_X_sub_C ((List.ofFn f : List ℂ) : Multiset ℂ)).symm

theorem polynomial_root_tuple_eval {P : ℂ[X]} {w : ℂ} {f : Fin P.natDegree → ℂ}
    (hf : P-C w = ∏ i, (X-C (f i))) (i : Fin P.natDegree) : P.eval (f i)=w := by
  have H := congrArg (Polynomial.eval (f i)) hf
  rw [eval_sub,eval_C,eval_prod] at H
  have E : (∏ j, (X-C (f j)).eval (f i)) = 0 := by
    apply Finset.prod_eq_zero (Finset.mem_univ i)
    simp
  exact sub_eq_zero.mp (H.trans E)

theorem polynomial_factor_tuple_tendsto {P : ℂ[X]} {w : ℕ→ℂ} {w₀ : ℂ}
    {f : ℕ → Fin P.natDegree → ℂ} {f₀ : Fin P.natDegree → ℂ}
    (hw : Tendsto w atTop (𝓝 w₀)) (hf : Tendsto f atTop (𝓝 f₀))
    (hfac : ∀ j, P-C (w j) = ∏ i,(X-C (f j i))) :
    P-C w₀ = ∏ i,(X-C (f₀ i)) := by
  apply Polynomial.funext
  intro z
  have E (j : ℕ) : P.eval z - w j = ∏ i, (z-f j i) := by
    simpa [eval_prod] using congrArg (Polynomial.eval z) (hfac j)
  have A : Tendsto (fun j => P.eval z - w j) atTop (𝓝 (P.eval z - w₀)) :=
    tendsto_const_nhds.sub hw
  have B : Tendsto (fun j => ∏ i, (z - f j i)) atTop (𝓝 (∏ i,(z-f₀ i))) :=
    tendsto_finsetProd _ fun i _ => tendsto_const_nhds.sub (tendsto_pi_nhds.mp hf i)
  have H := tendsto_nhds_unique A (B.congr' (Eventually.of_forall (fun j => (E j).symm)))
  simpa [eval_prod] using H

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_root_tuple_of_factor
#print axioms Lemniscate22.polynomial_factor_tuple_tendsto
