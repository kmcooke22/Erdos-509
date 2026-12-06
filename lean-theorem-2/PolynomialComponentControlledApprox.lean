import PolynomialRegularComponentPartition

namespace Lemniscate22
open Set Complex Polynomial
open scoped Polynomial

/-- A polynomial enclosure whose roots all lie in the compact set cannot
have more open components than a finite connected cover of the set. -/
theorem polynomialOpenComponents_card_le_of_root_cover {ι : Type*} [Fintype ι]
    (P : ℂ[X]) (hd : 0 < P.natDegree) {r : ℝ} (hr : 0 < r)
    
    (E : ι → Set ℂ) (hne : ∀ i, (E i).Nonempty)
    (hconn : ∀ i, IsPreconnected (E i))
    (hsub : ∀ i, E i ⊆ {w : ℂ | ‖P.eval w‖ < r})
    (hroots : ∀ w, P.IsRoot w → w ∈ ⋃ i, E i) :
    (polynomialOpenComponents P r).ncard ≤ Fintype.card ι := by
  classical
  let S := {w : ℂ | ‖P.eval w‖ < r}
  choose a ha using hne
  let U (i : ι) := connectedComponentIn S (a i)
  have hmem (i : ι) : U i ∈ polynomialOpenComponents P r := by
    obtain ⟨w, hw, hwr⟩ := polynomial_open_sublevel_component_has_root P hd (a i) (hsub i (ha i))
    refine ⟨w, hwr, ?_⟩
    exact (connectedComponentIn_eq hw).symm
  let f : ι → polynomialOpenComponents P r := fun i => ⟨U i, hmem i⟩
  have fsurj : Function.Surjective f := by
    rintro ⟨V, w, hw, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hroots w hw)
    have H := (hconn i).subset_connectedComponentIn (ha i) (hsub i) hi
    exact ⟨i, Subtype.ext (connectedComponentIn_eq H)⟩
  letI : Fintype (polynomialOpenComponents P r) :=
    (polynomialOpenComponents_finite P hd r).fintype
  rw [← Set.fintypeCard_eq_ncard]
  exact Fintype.card_le_of_surjective f fsurj

end Lemniscate22
#print axioms Lemniscate22.polynomialOpenComponents_card_le_of_root_cover
