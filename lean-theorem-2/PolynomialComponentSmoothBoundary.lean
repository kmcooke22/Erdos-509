import PolynomialGreenSmoothLoop
import PolynomialRegularComponentMeasures
import PolynomialRegularLevelFiniteLength

namespace Lemniscate22
open Set Complex Polynomial Metric
open scoped Polynomial

theorem polynomial_regular_component_has_smooth_boundary (P : ℂ[X])
    (hd : 0<P.natDegree) {n t : ℝ} (hn : 0<n)
    (ht : Real.exp (n*t) ∉ criticalNormValues P)
    (U : polynomialOpenComponents P (Real.exp (n*t))) :
    ∃ p : ℝ, 0<p ∧ ∃ f v : ℝ → ℂ, (∀ θ, HasDerivAt f (v θ) θ) ∧
      Continuous v ∧ f 0 = f p ∧ InjOn f (Ioc 0 p) ∧
      f '' Ioc 0 p = frontier (closure (U : Set ℂ)) := by
  have hcl := polynomialOpenComponent_frontier_closure P hd (Real.exp_pos (n*t)) U
  rw [hcl]
  obtain ⟨U,x,hx,rfl⟩ := U
  have hx' : ‖P.eval x‖ < Real.exp (n*t) := by rw [hx.eq_zero,norm_zero]; exact Real.exp_pos _
  obtain ⟨z,hz,hUC⟩ := polynomial_regular_component_frontier_is_level_component P hd hn ht hx'
  rw [polynomial_norm_sublevel_frontier P hd (Real.exp_pos _)] at hz hUC
  let S := {q : ℝ | Real.exp (n*q) ∈ criticalNormValues P}ᶜ
  have hS : IsOpen S := (finite_polynomial_critical_heights P hd hn).isClosed.isOpen_compl
  obtain ⟨ε,hε,hsub⟩ := Metric.isOpen_iff.mp hS t ht
  let a := t-ε
  let b := t+ε
  have htab : t ∈ Ioo a b := ⟨by dsimp [a]; linarith,by dsimp [b]; linarith⟩
  let s₀ : GreenStrip a b := (⟨t,htab⟩,0)
  have hreg (s : GreenStrip a b) (w : ℂ)
      (he : P.eval w = greenStripTarget n a b s) : P.derivative.eval w ≠ 0 := by
    have Hn : ‖P.eval w‖ = Real.exp (n*s.1.val) := by
      rw [he]
      change ‖cexp (((n*s.1.val:ℝ):ℂ)+(s.2:ℂ)*Complex.I)‖ = _
      simp [Complex.norm_exp,Complex.mul_re]
    have hS' : s.1.val ∈ S := hsub (by rw [Real.ball_eq_Ioo]; exact s.1.property)
    intro e
    exact hS' ⟨w,e,Hn⟩
  rw [hUC]
  exact polynomial_regular_level_components_smooth_loops P hd s₀ hreg ⟨t,htab⟩ hz

end Lemniscate22
#print axioms Lemniscate22.polynomial_regular_component_has_smooth_boundary
