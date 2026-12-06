import PolynomialMergerSplit
import ConnectedSideFiniteCover
import FeketeInductiveTransfer

namespace Lemniscate22
open Set Complex Polynomial Metric
open scoped Polynomial

/-- The two sides have finite connected covers strictly smaller than
the number of original open sublevel components. -/
theorem polynomial_merger_sides_smaller_connected_covers
    {P : ℂ[X]} (hd : 0<P.natDegree) {n : ℝ} {A B : Set ℂ}
    (hA : IsCompact A) (hB : IsCompact B) (hnA : A.Nonempty) (hnB : B.Nonempty)
    (hdAB : Disjoint A B) (hAB : A ∪ B = polynomialClosedLogSublevel P n 0) :
    ∃ (α β : Type) (iα : Fintype α) (iβ : Fintype β) (E : α → Set ℂ) (F : β → Set ℂ),
      @Fintype.card α iα < (polynomialOpenComponents P 1).ncard ∧
      @Fintype.card β iβ < (polynomialOpenComponents P 1).ncard ∧
      (∀ i, IsConnected (E i)) ∧ (∀ i, IsConnected (F i)) ∧
      (⋃ i, E i) = A ∧ (⋃ i, F i) = B := by
  classical
  let W := polynomialOpenComponents P 1
  letI : Fintype W := (polynomialOpenComponents_finite P hd 1).fintype
  let K (U : W) := closure (U : Set ℂ)
  have Kconn (U : W) : IsConnected (K U) := by
    obtain ⟨V,x,hx,rfl⟩ := U
    apply IsConnected.closure
    apply isConnected_connectedComponentIn_iff.mpr
    change ‖P.eval x‖ < 1
    rw [hx.eq_zero,norm_zero]
    norm_num
  have Kcov : (⋃ i, K i) = A ∪ B := by
    rw [polynomialOpenComponents_closure_union P hd zero_lt_one, hAB]
    simp [polynomialClosedLogSublevel]
  obtain ⟨I,J,hI,hJ,hIE,hJE⟩ :=
    connected_cover_strict_subfamily_on_each_side K Kconn (fun _ => isClosed_closure)
      hA.isClosed hB.isClosed hnA hnB hdAB Kcov
  refine ⟨↥I,↥J,inferInstance,inferInstance,(fun i => K i.val),(fun j => K j.val),?_,?_,
    (fun i => Kconn i.val),(fun j => Kconn j.val),?_,?_⟩
  · simpa only [Fintype.card_coe,Set.fintypeCard_eq_ncard] using hI
  · simpa only [Fintype.card_coe,Set.fintypeCard_eq_ncard] using hJ
  · simpa only [iUnion_subtype] using hIE
  · simpa only [iUnion_subtype] using hJE

end Lemniscate22
#print axioms Lemniscate22.polynomial_merger_sides_smaller_connected_covers
