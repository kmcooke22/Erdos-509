import CircumdiskHelly
import Mathlib.Analysis.Convex.Caratheodory
import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional

namespace Lemniscate22
open Set Complex Metric
open scoped BigOperators
noncomputable section

theorem antipodal_of_zero_mem_unit_pair {a b : ℂ} (ha : ‖a‖=1) (hb : ‖b‖=1)
    (h : (0:ℂ) ∈ convexHull ℝ ({a,b}:Set ℂ)) : b=-a := by
  rw [convexHull_pair] at h
  obtain ⟨u,v,hu,hv,hs,he⟩ := h
  have E : u • a = -(v • b) := eq_neg_of_add_eq_zero_left he
  have H : u=v := by
    have Q := congrArg norm E
    rwa [norm_neg,norm_smul,norm_smul,ha,hb,mul_one,mul_one,Real.norm_eq_abs,Real.norm_eq_abs,
      abs_of_nonneg hu,abs_of_nonneg hv] at Q
  have huP : u ≠ 0 := by intro h; linarith
  rw [← H,← smul_neg] at E
  rw [(smul_right_injective ℂ huP) E,neg_neg]

theorem unit_disk_contact_cases {K : Set ℂ} (hK : IsCompact K) (hN : K.Nonempty)
    (hB : K ⊆ closedBall 0 1)
    (hmin : ∀ (c : ℂ) (r : ℝ), K ⊆ closedBall c r → 1 ≤ r) :
    (∃ a ∈ K, -a ∈ K ∧ ‖a‖ = 1) ∨
      ∃ b : AffineBasis (Fin 3) ℝ ℂ, range b ⊆ K ∧ (∀ i, ‖b i‖=1) ∧
        (0:ℂ) ∈ convexHull ℝ (range b) := by
  classical
  obtain ⟨F,hF,hsub,h0⟩ := smallest_centered_disk_has_contact_triangle hK hN
    (by norm_num : (0:ℝ)<1) hB hmin
  let G := Caratheodory.minCardFinsetOfMemConvexHull h0
  have hGF : (G:Set ℂ) ⊆ ↑F := Caratheodory.minCardFinsetOfMemConvexHull_subseteq h0
  have hG0 : (0:ℂ) ∈ convexHull ℝ (G:Set ℂ) := Caratheodory.mem_minCardFinsetOfMemConvexHull h0
  have hGne : G.Nonempty := Caratheodory.minCardFinsetOfMemConvexHull_nonempty h0
  have hg2 : 2 ≤ G.card := by
    by_contra! hlt
    obtain ⟨a,ha⟩ := Finset.card_eq_one.mp (by linarith [Finset.card_pos.mpr hGne])
    have han : ‖a‖=1 := (hsub (hGF (by simp [ha]))).2
    rw [ha,Finset.coe_singleton,convexHull_singleton] at hG0
    have H : (0:ℂ)=a := hG0
    rw [← H,norm_zero] at han
    norm_num at han
  have hg3 : G.card ≤ 3 := (Finset.card_le_card hGF).trans hF
  rcases hg2.eq_or_lt with h2|h3
  · obtain ⟨a,b,hab,H⟩ := Finset.card_eq_two.mp h2.symm
    have hGa : a ∈ G := by simp [H]
    have hGb : b ∈ G := by simp [H]
    have ha := hsub (hGF hGa)
    have hb := hsub (hGF hGb)
    rw [H,Finset.coe_insert,Finset.coe_singleton] at hG0
    have E := antipodal_of_zero_mem_unit_pair ha.2 hb.2 hG0
    exact Or.inl ⟨a,ha.1,E ▸ hb.1,ha.2⟩
  · have H : Fintype.card G = 3 := by rw [Fintype.card_coe]; omega
    let e : Fin 3 ≃ G := ((Fintype.equivFin G).trans (finCongr H)).symm
    let x (i : Fin 3) : ℂ := e i
    have hInd0 := Caratheodory.affineIndependent_minCardFinsetOfMemConvexHull h0
    have hInd : AffineIndependent ℝ x := hInd0.comp_embedding e.toEmbedding
    have hSpan : affineSpan ℝ (range x) = ⊤ :=
      hInd.affineSpan_eq_top_iff_card_eq_finrank_add_one.mpr
        (by simp [Complex.finrank_real_complex])
    let b : AffineBasis (Fin 3) ℝ ℂ := ⟨x,hInd,hSpan⟩
    have hsubG : (G:Set ℂ) ⊆ K ∩ {z : ℂ | ‖z‖=1} := hGF.trans hsub
    have hrange : range b = (G:Set ℂ) := by
      ext z
      constructor
      · rintro ⟨i,rfl⟩
        exact (e i).property
      · intro hz
        obtain ⟨i,he⟩ := e.surjective ⟨z,hz⟩
        exact ⟨i,congrArg Subtype.val he⟩
    exact Or.inr ⟨b,fun z hz => (hsubG (hrange ▸ hz)).1,
      fun i => (hsubG (hrange ▸ mem_range_self i)).2,hrange.symm ▸ hG0⟩

end
end Lemniscate22
#print axioms Lemniscate22.antipodal_of_zero_mem_unit_pair
#print axioms Lemniscate22.unit_disk_contact_cases
