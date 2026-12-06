import PolynomialGreenBoundaryComponents

namespace Lemniscate22
open Set Complex Polynomial Function
open scoped Polynomial

/-- Equality of contour sheets depends only on their monodromy orbits,
so it is the same at all heights in a regular strip. -/
theorem green_sheet_range_eq_at_other_height {P : ℂ[X]} {a b n : ℝ} {ι : Type*}
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hsep : ∀ s,Injective (fun i => F i s)) (σ : Equiv.Perm ι)
    (hσ : ∀ i (r : Ioo a b) θ, F i (r,θ+2*Real.pi)=F (σ i) (r,θ))
    (s t : Ioo a b) (i j : ι)
    (h : range (fun θ => F i (t,θ)) = range (fun θ => F j (t,θ))) :
    range (fun θ => F i (s,θ)) = range (fun θ => F j (s,θ)) := by
  suffices G : ∀ (u v : ι) {x y : ℝ}, y ≤ x → F u (t,x) = F v (t,y) →
      range (fun θ => F u (s,θ)) = range (fun θ => F v (s,θ)) by
    have e : F i (t,0) ∈ range (fun θ => F j (t,θ)) := h ▸ mem_range_self _
    obtain ⟨φ,heq⟩ := e
    rcases le_total φ 0 with hφ|hφ
    · exact G i j hφ heq.symm
    · exact (G j i hφ heq).symm
  intro u v x y hyx e
  have E : greenLevelTarget n t.val x = greenLevelTarget n t.val y := by
    have V := congrArg P.eval e
    rw [he,he] at V
    exact V
  obtain ⟨k,hk⟩ := green_target_eq_angle_diff_turn E
  have K0 : (0:ℝ)≤(k:ℝ) := by
    by_contra! hneg
    have M := mul_neg_of_neg_of_pos hneg (by positivity : 0<2*Real.pi)
    linarith
  have k0 : 0≤k := by exact_mod_cast K0
  have K : x=y+(k.toNat:ℝ)*(2*Real.pi) := by
    rw [← Int.cast_natCast,Int.toNat_of_nonneg k0]
    exact hk
  rw [K,green_sheet_shift_nat F σ hσ] at e
  have jEq := hsep (t,y) e
  have H : F u (s,(k.toNat:ℝ)*(2*Real.pi)) = F v (s,0) := by
    rw [← zero_add ((k.toNat:ℝ)*(2*Real.pi)),green_sheet_shift_nat F σ hσ,jEq]
  exact green_sheet_ranges_eq_of_intersection F he hsep σ hσ s u v H

end Lemniscate22
#print axioms Lemniscate22.green_sheet_range_eq_at_other_height
