import PolynomialGreenBoundaryComponents
import PolynomialGreenFluxInequality

namespace Lemniscate22
open Set Complex Polynomial Function
open scoped Polynomial

theorem polynomial_regular_level_components_smooth_loops (P : ℂ[X]) (hd : 0<P.natDegree)
    {a b n : ℝ} (s₀ : GreenStrip a b)
    (hreg : ∀ s : GreenStrip a b, ∀ z : ℂ,
      P.eval z=greenStripTarget n a b s → P.derivative.eval z≠0)
    (t : Ioo a b) {z : ℂ} (hz : ‖P.eval z‖ = Real.exp (n*t.val)) :
    ∃ p : ℝ, 0 < p ∧ ∃ f v : ℝ → ℂ, (∀ θ, HasDerivAt f (v θ) θ) ∧
      Continuous v ∧ f 0 = f p ∧ InjOn f (Ioc 0 p) ∧
      f '' Ioc 0 p = connectedComponentIn {w : ℂ | ‖P.eval w‖ = Real.exp (n*t.val)} z := by
  classical
  obtain ⟨F,_,he,hi,hf⟩ := polynomial_green_strip_sheets P s₀ hreg
  obtain ⟨σ,hσ⟩ := polynomial_green_strip_monodromy P s₀ hreg F he hi hf
  let ι := {w : ℂ // P.eval w=greenStripTarget n a b s₀}
  letI : Finite ι := polynomial_green_fiber_finite P hd _
  let U (i : ι) := range (fun θ => F i (t,θ))
  have cov : (⋃ j,U j) = {w : ℂ | ‖P.eval w‖ = Real.exp (n*t.val)} :=
    green_sheet_ranges_cover_level F he hf t
  have hγ (i : ι) : ∃ p : ℝ, 0<p ∧ ∃ γ : C(AddCircle p,ℂ), Injective γ ∧ range γ=U i := by
    let p := (minimalPeriod σ i:ℝ)*(2*Real.pi)
    have hm : 0 < minimalPeriod σ i :=
      minimalPeriod_pos_of_mem_periodicPts (σ.injective.mem_periodicPts i)
    have hp : 0<p := mul_pos (by exact_mod_cast hm) (by positivity)
    obtain ⟨γ,hinj,hr⟩ := green_sheet_closed_boundary_circle F he hi σ hσ i t
    exact ⟨p,hp,γ,hinj,hr.trans (green_sheet_range_eq_period_image F σ hσ i t).symm⟩
  have hcl (i : ι) : IsClosed (U i) := by
    obtain ⟨p,hp,γ,_,r⟩ := hγ i
    letI : Fact (0<p) := ⟨hp⟩
    rw [← r]
    exact (isCompact_range γ.continuous).isClosed
  have hc (i : ι) : IsPreconnected (U i) :=
    isPreconnected_range ((F i).continuous.comp (continuous_const.prodMk continuous_id))
  have hD (i j : ι) : U i=U j ∨ Disjoint (U i) (U j) := by
    by_cases h : Disjoint (U i) (U j)
    · exact Or.inr h
    · left
      rcases not_disjoint_iff_nonempty_inter.mp h with ⟨w,⟨θ,hθ⟩,⟨φ,hφ⟩⟩
      exact green_sheet_ranges_eq_of_intersection F he hi σ hσ t i j (hθ.trans hφ.symm)
  have hZ : z ∈ ⋃ j,U j := cov ▸ hz
  obtain ⟨i,hzi⟩ := mem_iUnion.mp hZ
  let m := minimalPeriod σ i
  let p := (m:ℝ)*(2*Real.pi)
  have hm : 0<m := minimalPeriod_pos_of_mem_periodicPts (σ.injective.mem_periodicPts i)
  have hp : 0<p := mul_pos (by exact_mod_cast hm) (by positivity)
  let f (θ : ℝ) := F i (t,θ)
  let v (θ : ℝ) := I*(P.eval (f θ)/P.derivative.eval (f θ))
  have hreg' (s : GreenStrip a b) : P.derivative.eval (F i s) ≠ 0 :=
    hreg s (F i s) (he i s)
  have hfcont : Continuous f := (F i).continuous.comp (continuous_const.prodMk continuous_id)
  have hv : Continuous v := continuous_const.mul ((P.continuous.comp hfcont).div
    (P.derivative.continuous.comp hfcont) (fun θ => hreg' (t,θ)))
  have hclosed : f 0=f p := by
    change F i (t,0)=F i (t,(m:ℝ)*(2*Real.pi))
    have base : (σ^m) i=i := by
      rw [Equiv.Perm.coe_pow]
      exact isPeriodicPt_minimalPeriod σ i
    rw [← zero_add ((m:ℝ)*(2*Real.pi)),green_sheet_shift_nat F σ hσ,base]
  refine ⟨p,hp,f,v,green_sheet_hasDerivAt_angle (F i) (he i) hreg' t,hv,hclosed,
    green_sheet_injOn_one_cycle F he hi σ hσ i t,?_⟩
  rw [← cov,finite_closed_disjoint_cover_component U hcl hc hD i hzi]
  exact (green_sheet_range_eq_period_image F σ hσ i t).symm

end Lemniscate22
#print axioms Lemniscate22.polynomial_regular_level_components_smooth_loops
