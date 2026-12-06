import GreenSheetVerticalPath

namespace Lemniscate22
open Set Complex Polynomial Function Metric
open scoped Polynomial
noncomputable section

/-- Distinct lower components cannot coalesce in a strip with a single
regular inverse-sheet monodromy. -/
theorem polynomial_regular_strip_components_persist_with_sheets
    {P : ℂ[X]} (hd : 0<P.natDegree) {a b n : ℝ} (hn : 0<n)
    {ι : Type*} [Finite ι]
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hi : ∀ s,Injective (fun i => F i s))
    (hf : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z)
    (σ : Equiv.Perm ι)
    (hσ : ∀ i (r : Ioo a b) θ, F i (r,θ+2*Real.pi)=F (σ i) (r,θ))
    (s t : Ioo a b) (hst : s.val<t.val)
    (hs : Real.exp (n*s.val) ∉ criticalNormValues P)
    (ht : Real.exp (n*t.val) ∉ criticalNormValues P)
    {x y : ℂ} (hx : ‖P.eval x‖ < Real.exp (n*s.val)) (hy : ‖P.eval y‖ < Real.exp (n*s.val))
    (hxy : connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} x =
      connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} y) :
    connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*s.val)} x =
      connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*s.val)} y := by
  let S := {w : ℂ | ‖P.eval w‖ < Real.exp (n*s.val)}
  let T := {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)}
  let U := connectedComponentIn T x
  have hρ := Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left hst hn)
  have hST : S ⊆ T := fun z hz => (show ‖P.eval z‖ < Real.exp (n*s.val) from hz).trans hρ
  have hxt : ‖P.eval x‖ < Real.exp (n*t.val) := hST hx
  obtain ⟨i,hiF⟩ := regular_sublevel_component_frontier_is_sheet_range hd hn F he hi hf σ hσ s hs hx
  obtain ⟨j,hjF⟩ := regular_sublevel_component_frontier_is_sheet_range hd hn F he hi hf σ hσ s hs hy
  have H (z : ℂ) (k : ι) (hk : frontier (connectedComponentIn S z) =
      range (fun φ => F k (s,φ))) (hz : connectedComponentIn S z ⊆ U) :
      F k (t,0) ∈ frontier U := by
    have hcl : F k (s,0) ∈ closure U :=
      closure_mono hz (frontier_subset_closure (hk.symm ▸ mem_range_self 0))
    have hmem : F k (s,0) ∈ U := by
      by_contra hnmem
      have hfront : F k (s,0) ∈ frontier U :=
        ⟨hcl,fun h => hnmem (interior_subset h)⟩
      have E := polynomial_sublevel_component_frontier_subset P hxt hfront
      have e : ‖P.eval (F k (s,0))‖ = Real.exp (n*t.val) := E
      rw [green_sheet_point_norm F he] at e
      exact hρ.ne e
    have E := green_sheet_vertical_path_hits_upper_frontier hn F he s t hst k 0
    change F k (t,0) ∈ frontier (connectedComponentIn T (F k (s,0))) at E
    rwa [← connectedComponentIn_eq hmem] at E
  have hiT := H x i hiF (connectedComponentIn_mono _ hST)
  have hjT := H y j hjF ((connectedComponentIn_mono _ hST).trans (by change connectedComponentIn T y ⊆ connectedComponentIn T x; exact le_of_eq hxy.symm))
  obtain ⟨w,hw,hF⟩ := polynomial_regular_component_frontier_is_level_component P hd hn ht hxt
  change frontier U = _ at hF
  rw [polynomial_norm_sublevel_frontier P hd (Real.exp_pos _)] at hF
  have hiC := connectedComponentIn_eq (hF ▸ hiT)
  have hjC := connectedComponentIn_eq (hF ▸ hjT)
  have hu : range (fun θ => F i (t,θ)) = range (fun θ => F j (t,θ)) := by
    rw [← green_sheet_range_is_level_component F he hi hf σ hσ t i 0,
      ← green_sheet_range_is_level_component F he hi hf σ hσ t j 0,← hiC,← hjC]
  have hl := green_sheet_range_eq_at_other_height F he hi σ hσ s t i j hu
  have heq : frontier (connectedComponentIn S x) = frontier (connectedComponentIn S y) :=
    hiF.trans (hl.trans hjF.symm)
  have hz : F i (s,0) ∈ frontier (connectedComponentIn S x) := hiF.symm ▸ mem_range_self 0
  exact polynomial_sublevel_components_eq_of_regular_common_closure P _
    (fun h => hs ⟨F i (s,0),h,green_sheet_point_norm F he i s 0⟩)
    (frontier_subset_closure hz) (frontier_subset_closure (heq ▸ hz))

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_regular_strip_components_persist_with_sheets

namespace Lemniscate22
open Set Complex Polynomial Function
open scoped Polynomial

theorem polynomial_no_merger_on_regular_strip {P : ℂ[X]} (hd : 0<P.natDegree)
    {a b n : ℝ} (hn : 0<n)
    (hreg : ∀ u ∈ Ioo a b, Real.exp (n*u) ∉ criticalNormValues P)
    {s t : ℝ} (hs : s ∈ Ioo a b) (ht : t ∈ Ioo a b) (hst : s<t)
    {x y : ℂ} (hx : ‖P.eval x‖ < Real.exp (n*s)) (hy : ‖P.eval y‖ < Real.exp (n*s))
    (hxy : connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t)} x =
      connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t)} y) :
    connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*s)} x =
      connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*s)} y := by
  let s₀ : GreenStrip a b := (⟨s,hs⟩,0)
  have H (u : GreenStrip a b) (z : ℂ) (E : P.eval z = greenStripTarget n a b u) :
      P.derivative.eval z ≠ 0 := by
    have hz : ‖P.eval z‖ = Real.exp (n*u.1.val) := by
      rw [E]
      change ‖cexp (((n*u.1.val:ℝ):ℂ)+(u.2:ℂ)*Complex.I)‖ = _
      simp [Complex.norm_exp,Complex.mul_re]
    exact fun h => hreg u.1 u.1.property ⟨z,h,hz⟩
  obtain ⟨F,_,he,hi,hf⟩ := polynomial_green_strip_sheets P s₀ H
  obtain ⟨σ,hσ⟩ := polynomial_green_strip_monodromy P s₀ H F he hi hf
  letI : Finite {z : ℂ // P.eval z = greenStripTarget n a b s₀} :=
    polynomial_green_fiber_finite P hd _
  exact polynomial_regular_strip_components_persist_with_sheets hd hn F he hi hf σ hσ
    ⟨s,hs⟩ ⟨t,ht⟩ hst (hreg s hs) (hreg t ht) hx hy hxy

end Lemniscate22
#print axioms Lemniscate22.polynomial_no_merger_on_regular_strip
