import PolynomialGreenBoundaryComponents
import Mathlib.Analysis.Normed.Module.RCLike.Real
import Mathlib.Analysis.Complex.OpenMapping

namespace Lemniscate22
open Set Complex Polynomial Metric
open scoped Polynomial

theorem polynomial_norm_sublevel_frontier (P : ℂ[X]) (hd : 0<P.natDegree)
    {r : ℝ} (hr : 0<r) :
    frontier {z : ℂ | ‖P.eval z‖ ≤ r} = {z : ℂ | ‖P.eval z‖ = r} := by
  have H : {z : ℂ | ‖P.eval z‖ ≤ r} = P.eval ⁻¹' closedBall 0 r := by
    ext z
    simp only [mem_ofPred_eq,mem_preimage,mem_closedBall,dist_zero_right]
  rw [H,← (P.isOpenQuotientMap_eval hd.ne').isOpenMap.preimage_frontier_eq_frontier_preimage
      P.continuous, frontier_closedBall _ hr.ne']
  ext z
  simp only [mem_ofPred_eq,mem_preimage,mem_sphere,dist_zero_right]

theorem polynomial_norm_sublevel_closure_open (P : ℂ[X]) (hd : 0<P.natDegree)
    {r : ℝ} (hr : 0<r) :
    closure {z : ℂ | ‖P.eval z‖ < r} = {z : ℂ | ‖P.eval z‖ ≤ r} := by
  have H : {z : ℂ | ‖P.eval z‖ < r} = P.eval ⁻¹' ball 0 r := by
    ext z
    simp only [mem_ofPred_eq,mem_preimage,mem_ball,dist_zero_right]
  rw [H,← (P.isOpenQuotientMap_eval hd.ne').isOpenMap.preimage_closure_eq_closure_preimage
      P.continuous, closure_ball _ hr.ne']
  ext z
  simp only [mem_ofPred_eq,mem_preimage,mem_closedBall,dist_zero_right]

/-- Actual sublevel boundary components, not just an abstract fiber, are
embedded circles at every regular height. -/
theorem polynomial_regular_sublevel_frontier_components_are_circles (P : ℂ[X]) (hd : 0<P.natDegree)
    {a b n : ℝ} (s₀ : GreenStrip a b)
    (hreg : ∀ s : GreenStrip a b, ∀ z : ℂ,
      P.eval z=greenStripTarget n a b s → P.derivative.eval z≠0)
    (t : Ioo a b) {z : ℂ} (hz : z ∈ frontier {w : ℂ | ‖P.eval w‖ ≤ Real.exp (n*t.val)}) :
    ∃ p : ℝ, 0<p ∧ ∃ γ : C(AddCircle p,ℂ), Function.Injective γ ∧
      range γ = connectedComponentIn (frontier {w : ℂ | ‖P.eval w‖ ≤ Real.exp (n*t.val)}) z := by
  rw [polynomial_norm_sublevel_frontier P hd (Real.exp_pos _)] at hz ⊢
  exact polynomial_regular_level_components_are_circles P hd s₀ hreg t hz

/-- A single noncritical height suffices: the critical values form a finite
set, so the height can be thickened to a regular band. -/
theorem polynomial_regular_frontier_jordan (P : ℂ[X]) (hd : 0<P.natDegree)
    {n t : ℝ} (hn : 0<n) (ht : Real.exp (n*t) ∉ criticalNormValues P)
    {z : ℂ} (hz : z ∈ frontier {w : ℂ | ‖P.eval w‖ ≤ Real.exp (n*t)}) :
    ∃ p : ℝ, 0<p ∧ ∃ γ : C(AddCircle p,ℂ), Function.Injective γ ∧
      range γ = connectedComponentIn (frontier {w : ℂ | ‖P.eval w‖ ≤ Real.exp (n*t)}) z := by
  let S := {q : ℝ | Real.exp (n*q) ∈ criticalNormValues P}ᶜ
  have hS : IsOpen S := (finite_polynomial_critical_heights P hd hn).isClosed.isOpen_compl
  obtain ⟨ε,hε,hsub⟩ := Metric.isOpen_iff.mp hS t ht
  let a := t-ε
  let b := t+ε
  have htab : t ∈ Ioo a b := ⟨by dsimp [a]; linarith,by dsimp [b]; linarith⟩
  let s₀ : GreenStrip a b := (⟨t,htab⟩,0)
  refine polynomial_regular_sublevel_frontier_components_are_circles P hd s₀
    (fun s w he => ?_) ⟨t,htab⟩ hz
  have Hn : ‖P.eval w‖ = Real.exp (n*s.1.val) := by
    rw [he]
    change ‖cexp (((n*s.1.val:ℝ):ℂ)+(s.2:ℂ)*I)‖ = _
    simp [Complex.norm_exp,Complex.mul_re]
  have hS' : s.1.val ∈ S := hsub (by
    rw [Real.ball_eq_Ioo]
    exact s.1.property)
  intro e
  exact hS' ⟨w,e,Hn⟩

end Lemniscate22
#print axioms Lemniscate22.polynomial_norm_sublevel_frontier
#print axioms Lemniscate22.polynomial_norm_sublevel_closure_open
#print axioms Lemniscate22.polynomial_regular_sublevel_frontier_components_are_circles

#print axioms Lemniscate22.polynomial_regular_frontier_jordan
