import GreenSheetVerticalPath
open scoped Polynomial
namespace Lemniscate22
open Set Complex Polynomial Function
noncomputable section

/-- A point on a lower regular level is inside exactly the upper component
whose boundary orbit its vertical sheet meets. -/
theorem green_lower_orbit_inside_upper_iff {P : ℂ[X]} (hd : 0<P.natDegree)
    {a b n : ℝ} (hn : 0<n) {ι : Type*} [Finite ι]
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hi : ∀ s,Injective (fun i => F i s))
    (hf : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z)
    (σ : Equiv.Perm ι)
    (hσ : ∀ i (u : Ioo a b) θ, F i (u,θ+2*Real.pi)=F (σ i) (u,θ))
    (s t : Ioo a b) (hst : s.val<t.val)
    (ht : Real.exp (n*t.val) ∉ criticalNormValues P)
    {x : ℂ} (hx : ‖P.eval x‖ < Real.exp (n*t.val))
    (i : ι) (hU : frontier (connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} x)
      = range (fun θ => F i (t,θ))) {z : ℂ}
    (hz : ‖P.eval z‖ = Real.exp (n*s.val)) :
    z ∈ connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} x ↔
      z ∈ range (fun θ => F i (s,θ)) := by
  let T := {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)}
  let U := connectedComponentIn T x
  change frontier U = _ at hU
  have hzT : z ∈ T := by
    change ‖P.eval z‖ < Real.exp (n*t.val)
    rw [hz]
    exact Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left hst hn)
  obtain ⟨j,⟨θ,hθ⟩⟩ : ∃ j : ι, z ∈ range (fun θ => F j (s,θ)) := by
    have h := green_sheet_ranges_cover_level F he hf s
    have hz' : z ∈ {w : ℂ | ‖P.eval w‖ = Real.exp (n*s.val)} := hz
    rw [← h] at hz'
    exact mem_iUnion.mp hz'
  have hfront : F j (t,θ) ∈ frontier (connectedComponentIn T z) := by
    rw [← hθ]
    exact green_sheet_vertical_path_hits_upper_frontier hn F he s t hst j θ
  constructor
  · intro hzU
    change z ∈ U at hzU
    have E : U = connectedComponentIn T z := connectedComponentIn_eq hzU
    rw [← E,hU] at hfront
    obtain ⟨φ,hφ⟩ := hfront
    have H := green_sheet_ranges_eq_of_intersection F he hi σ hσ t i j hφ
    have H' := green_sheet_range_eq_at_other_height F he hi σ hσ s t i j H
    rw [H']
    exact ⟨θ,hθ⟩
  · intro hzF
    obtain ⟨φ,hφ⟩ := hzF
    have H := green_sheet_ranges_eq_of_intersection F he hi σ hσ s j i (hθ.trans hφ.symm)
    have H' := green_sheet_range_eq_at_other_height F he hi σ hσ t s j i H
    have hfrontU : F j (t,θ) ∈ frontier U := hU.symm ▸ (H' ▸ mem_range_self θ)
    have hreg : P.derivative.eval (F j (t,θ)) ≠ 0 :=
      fun hh => ht ⟨F j (t,θ),hh,green_sheet_point_norm F he j t θ⟩
    have Hcomp := polynomial_sublevel_components_eq_of_regular_common_closure P _ hreg
      (frontier_subset_closure hfront) (frontier_subset_closure hfrontU)
    exact Hcomp ▸ mem_connectedComponentIn hzT

end
end Lemniscate22
#print axioms Lemniscate22.green_lower_orbit_inside_upper_iff
