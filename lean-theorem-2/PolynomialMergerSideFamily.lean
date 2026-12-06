import PolynomialMergerOpenSide
import RootCountFinitePartition
import PolynomialGreenComponentFlux
import PolynomialRegularComponentMeasures

namespace Lemniscate22
open Set Complex Polynomial
open scoped Polynomial BigOperators Function

/-- Label one side by precisely the open merger components meeting it.
This finite family covers its original part, misses the other side, and
has exactly its root mass. -/
theorem polynomial_merger_side_family {P : ℂ[X]} (hd : 0<P.natDegree)
    {n T : ℝ} (hn : 0<n) (hT : 0<T) {K J : Set ℂ}
    (hcover : K ∪ J = polynomialClosedLogSublevel P n 0)
    (hsep : ∀ z∈polynomialOpenLogSublevel P n T,
      Disjoint (connectedComponentIn (polynomialOpenLogSublevel P n T) z) K ∨
      Disjoint (connectedComponentIn (polynomialOpenLogSublevel P n T) z) J) :
    ∃ (ι : Type) (inst : Fintype ι) (x : ι → ℂ),
      let U (i : ι) := polynomialUpperBandComponent P n T (x i)
      K ⊆ (⋃ i, U i) ∧ Disjoint (⋃ i, U i) J ∧
      Pairwise (Disjoint on U) ∧ (∀ i, ¬ Disjoint (U i) K) ∧
      (∑ i, rootCountIn P (U i) 0) = rootCountIn P K 0 := by
  classical
  let R := Real.exp (n*T)
  let S := polynomialOpenLogSublevel P n T
  let V := polynomialOpenComponents P R
  let W := {v : V // ¬ Disjoint (v : Set ℂ) K}
  letI : Fintype V := (polynomialOpenComponents_finite P hd R).fintype
  letI : Fintype W := Fintype.ofFinite W
  have hExists (v : W) : ∃ x : ℂ, P.IsRoot x ∧ (v.val : Set ℂ) = connectedComponentIn S x :=
    by
      obtain ⟨x,hx,he⟩ := v.val.property
      exact ⟨x,hx,he.symm⟩
  choose x hxroot hx using hExists
  let U (i : W) := polynomialUpperBandComponent P n T (x i)
  have hU (i : W) : U i = (i.val : Set ℂ) := (hx i).symm
  have hKS : K ⊆ S := by
    intro z hz
    have h := show z∈K∪J from Or.inl hz
    rw [hcover] at h
    change ‖P.eval z‖ ≤ Real.exp (n*0) at h
    exact h.trans_lt (Real.exp_lt_exp.mpr (by nlinarith [mul_pos hn hT]))
  have hCov : K ⊆ ⋃ i, U i := by
    intro z hz
    have h := hKS hz
    change z ∈ {z : ℂ | ‖P.eval z‖<R} at h
    rw [← polynomialOpenComponents_union P hd R] at h
    obtain ⟨v,hv⟩ := mem_iUnion.mp h
    have hW : ¬ Disjoint (v : Set ℂ) K := fun H => Set.disjoint_left.mp H hv hz
    exact mem_iUnion.mpr ⟨⟨v,hW⟩,by rwa [hU]⟩
  have hDJ (i : W) : Disjoint (U i) J := by
    have hXS : x i ∈ S := by
      change ‖P.eval (x i)‖ < R
      rw [(hxroot i).eq_zero,norm_zero]
      exact Real.exp_pos _
    rcases hsep (x i) hXS with H | H
    · exact False.elim (i.property (hU i ▸ H))
    · exact H
  have hUn : Disjoint (⋃ i, U i) J := by
    apply Set.disjoint_left.mpr
    intro z hz hJ
    obtain ⟨i,hi⟩ := mem_iUnion.mp hz
    exact Set.disjoint_left.mp (hDJ i) hi hJ
  have hPair : Pairwise (Disjoint on U) := by
    intro i j hij
    apply Set.disjoint_left.mpr
    intro z hi hj
    have hics : z ∈ connectedComponentIn S (x i) := hi
    have hjcs : z ∈ connectedComponentIn S (x j) := hj
    have He := (connectedComponentIn_eq hics).trans (connectedComponentIn_eq hjcs).symm
    have Hu : U i = U j := He
    rw [hU,hU] at Hu
    exact hij (Subtype.ext (Subtype.ext Hu))
  refine ⟨W,inferInstance,x,hCov,hUn,hPair,(fun i => by change ¬ Disjoint (U i) K; rw [hU]; exact i.property),?_⟩
  rw [← rootCountIn_disjoint_iUnion P 0 U hPair]
  unfold rootCountIn
  simp only [map_zero,sub_zero]
  congr 1
  apply Multiset.filter_congr
  intro z hz
  refine ⟨?_,fun h => hCov h⟩
  intro h
  have hKJ : z ∈ K∪J := by
    rw [hcover]
    change ‖P.eval z‖ ≤ Real.exp (n*0)
    rw [(isRoot_of_mem_roots hz).eq_zero,norm_zero]
    positivity
  exact hKJ.resolve_right (Set.disjoint_left.mp hUn h)

end Lemniscate22
#print axioms Lemniscate22.polynomial_merger_side_family
