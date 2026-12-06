import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Data.Fintype.Card

namespace Lemniscate22
open Set

/-- Splitting a finite connected cover into two nonempty disjoint closed
sides yields a strictly smaller connected cover for each side. -/
theorem connected_cover_strict_subfamily_on_each_side
    {X ι : Type*} [TopologicalSpace X] [Fintype ι]
    (E : ι → Set X) (hE : ∀ i, IsConnected (E i))
    (hEc : ∀ i, IsClosed (E i)) {A B : Set X}
    (ha : IsClosed A) (hb : IsClosed B) (hnA : A.Nonempty) (hnB : B.Nonempty)
    (hd : Disjoint A B) (hU : (⋃ i, E i) = A ∪ B) :
    ∃ I J : Finset ι, I.card < Fintype.card ι ∧ J.card < Fintype.card ι ∧
      (⋃ i ∈ I, E i) = A ∧ (⋃ i ∈ J, E i) = B := by
  classical
  let I : Finset ι := Finset.univ.filter (fun i => E i ⊆ A)
  let J : Finset ι := Finset.univ.filter (fun i => E i ⊆ B)
  have hp (i : ι) : E i ⊆ A ∨ E i ⊆ B :=
    (isPreconnected_iff_subset_of_fully_disjoint_closed (hEc i)).mp (hE i).isPreconnected
      A B ha hb (hU ▸ subset_iUnion E i) hd
  have pA : (⋃ i ∈ I,E i) = A := by
    apply subset_antisymm
    · intro x hx
      obtain ⟨i,hi,hxi⟩ := mem_iUnion₂.mp hx
      exact (Finset.mem_filter.mp hi).2 hxi
    · intro x hx
      have H : x ∈ ⋃ i,E i := hU.symm ▸ mem_union_left B hx
      obtain ⟨i,hi⟩ := mem_iUnion.mp H
      have hAi := (hp i).resolve_right (fun Z => Set.disjoint_left.mp hd hx (Z hi))
      exact mem_iUnion₂.mpr ⟨i,Finset.mem_filter.mpr ⟨Finset.mem_univ i,hAi⟩,hi⟩
  have pB : (⋃ i ∈ J,E i) = B := by
    apply subset_antisymm
    · intro x hx
      obtain ⟨i,hi,hxi⟩ := mem_iUnion₂.mp hx
      exact (Finset.mem_filter.mp hi).2 hxi
    · intro x hx
      have H : x ∈ ⋃ i,E i := hU.symm ▸ mem_union_right A hx
      obtain ⟨i,hi⟩ := mem_iUnion.mp H
      have hBi := (hp i).resolve_left (fun Z => Set.disjoint_left.mp hd (Z hi) hx)
      exact mem_iUnion₂.mpr ⟨i,Finset.mem_filter.mpr ⟨Finset.mem_univ i,hBi⟩,hi⟩
  obtain ⟨x,hx⟩ := hnA
  obtain ⟨u,hu,hxu⟩ := mem_iUnion₂.mp (pA.symm ▸ hx)
  obtain ⟨y,hy⟩ := hnB
  obtain ⟨v,hv,hyv⟩ := mem_iUnion₂.mp (pB.symm ▸ hy)
  have hvi : v ∉ I := fun h => Set.disjoint_left.mp hd ((Finset.mem_filter.mp h).2 hyv) hy
  have huj : u ∉ J := fun h => Set.disjoint_left.mp hd hx ((Finset.mem_filter.mp h).2 hxu)
  have HI : I ⊂ Finset.univ :=
    lt_of_le_of_ne (Finset.subset_univ _) (fun h => hvi (h.symm ▸ Finset.mem_univ v))
  have HJ : J ⊂ Finset.univ :=
    lt_of_le_of_ne (Finset.subset_univ _) (fun h => huj (h.symm ▸ Finset.mem_univ u))
  exact ⟨I,J,by simpa using Finset.card_lt_card HI,by simpa using Finset.card_lt_card HJ,pA,pB⟩

end Lemniscate22
#print axioms Lemniscate22.connected_cover_strict_subfamily_on_each_side
