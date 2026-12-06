import GreenSheetMonodromyOrbit
import PolynomialRegularComponentExhaustion

namespace Lemniscate22
open Set Complex Polynomial Function Metric
open scoped Polynomial
noncomputable section

theorem green_sheet_point_norm {P : ℂ[X]} {a b n : ℝ} {ι : Type*}
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (i : ι) (t : Ioo a b) (θ : ℝ) :
    ‖P.eval (F i (t,θ))‖ = Real.exp (n*t.val) := by
  rw [he]
  change ‖cexp (((n*t.val:ℝ):ℂ)+(θ:ℂ)*Complex.I)‖ = _
  simp [Complex.norm_exp,Complex.mul_re]

theorem green_sheet_range_is_level_component {P : ℂ[X]} {a b n : ℝ} {ι : Type*} [Finite ι]
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hi : ∀ s,Injective (fun i => F i s))
    (hf : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z)
    (σ : Equiv.Perm ι)
    (hσ : ∀ i (r : Ioo a b) θ, F i (r,θ+2*Real.pi)=F (σ i) (r,θ))
    (t : Ioo a b) (i : ι) (θ : ℝ) :
    connectedComponentIn {w : ℂ | ‖P.eval w‖ = Real.exp (n*t.val)} (F i (t,θ)) =
      range (fun φ => F i (t,φ)) := by
  let U (j : ι) := range (fun φ => F j (t,φ))
  have cov : (⋃ j,U j) = {w : ℂ | ‖P.eval w‖ = Real.exp (n*t.val)} :=
    green_sheet_ranges_cover_level F he hf t
  have hcl (j : ι) : IsClosed (U j) := by
    let p := (minimalPeriod σ j:ℝ)*(2*Real.pi)
    have hm : 0 < minimalPeriod σ j := minimalPeriod_pos_of_mem_periodicPts (σ.injective.mem_periodicPts j)
    have hp : 0<p := mul_pos (by exact_mod_cast hm) (by positivity)
    letI : Fact (0<p) := ⟨hp⟩
    obtain ⟨γ,_,hγ⟩ := green_sheet_closed_boundary_circle F he hi σ hσ j t
    rw [show U j = range γ from (green_sheet_range_eq_period_image F σ hσ j t).trans hγ.symm]
    exact (isCompact_range γ.continuous).isClosed
  have hc (j : ι) : IsPreconnected (U j) :=
    isPreconnected_range ((F j).continuous.comp (continuous_const.prodMk continuous_id))
  have hd (i j : ι) : U i = U j ∨ Disjoint (U i) (U j) := by
    by_cases h : Disjoint (U i) (U j)
    · exact Or.inr h
    · left
      rcases not_disjoint_iff_nonempty_inter.mp h with ⟨z,⟨θ,hθ⟩,⟨φ,hφ⟩⟩
      exact green_sheet_ranges_eq_of_intersection F he hi σ hσ t i j (hθ.trans hφ.symm)
  rw [← cov]
  exact finite_closed_disjoint_cover_component U hcl hc hd i (mem_range_self θ)

theorem regular_sublevel_component_frontier_is_sheet_range {P : ℂ[X]} (hd : 0<P.natDegree)
    {a b n : ℝ} (hn : 0<n) {ι : Type*} [Finite ι]
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hi : ∀ s,Injective (fun i => F i s))
    (hf : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z)
    (σ : Equiv.Perm ι)
    (hσ : ∀ i (r : Ioo a b) θ, F i (r,θ+2*Real.pi)=F (σ i) (r,θ))
    (t : Ioo a b) (ht : Real.exp (n*t.val) ∉ criticalNormValues P)
    {x : ℂ} (hx : ‖P.eval x‖ < Real.exp (n*t.val)) :
    ∃ i, frontier (connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} x) =
      range (fun φ => F i (t,φ)) := by
  obtain ⟨z,hz,hzF⟩ := polynomial_regular_component_frontier_is_level_component P hd hn ht hx
  rw [polynomial_norm_sublevel_frontier P hd (Real.exp_pos _)] at hz hzF
  rw [← green_sheet_ranges_cover_level F he hf t] at hz
  obtain ⟨i,⟨θ,hθ⟩⟩ := mem_iUnion.mp hz
  rw [← hθ] at hzF
  exact ⟨i,hzF.trans (green_sheet_range_is_level_component F he hi hf σ hσ t i θ)⟩

end
end Lemniscate22
#print axioms Lemniscate22.green_sheet_range_is_level_component
#print axioms Lemniscate22.regular_sublevel_component_frontier_is_sheet_range
