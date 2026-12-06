import GreenSheetInsideRootCount
import PolynomialRootMass
open scoped Polynomial
namespace Lemniscate22
open Set Complex Polynomial Function
noncomputable section

/-- Sheet period equals the actual P-root count of the bounded branch,
including multiplicities. -/
theorem green_upper_branch_root_count_eq_period {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {a b n : ℝ} (hn : 0<n) {ι : Type*} [Finite ι]
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hi : ∀ s,Injective (fun i => F i s))
    (hf : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z)
    (σ : Equiv.Perm ι)
    (hσ : ∀ i (u : Ioo a b) θ, F i (u,θ+2*Real.pi)=F (σ i) (u,θ))
    (s t : Ioo a b) (hst : s.val<t.val)
    (hs : Real.exp (n*s.val) ∉ criticalNormValues P)
    (ht : Real.exp (n*t.val) ∉ criticalNormValues P)
    {x : ℂ} (hx : ‖P.eval x‖ < Real.exp (n*t.val))
    (i : ι) (hU : frontier (connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} x)
      = range (fun θ => F i (t,θ))) :
    let U := connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} x
    rootCountIn P U 0 = minimalPeriod σ i := by
  classical
  intro U
  let ζ := greenLevelTarget n s.val 0
  have hz : ‖ζ‖ = Real.exp (n*s.val) := by simp [ζ,greenLevelTarget,Complex.norm_exp,Complex.mul_re]
  have hsmall : ‖ζ‖ < Real.exp (n*t.val) := by
    rw [hz]
    exact Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left hst hn)
  rw [← polynomial_component_root_mass_const P hm hd (Real.exp_pos _) x hsmall]
  exact green_lower_target_roots_inside_card hd hn F he hi hf σ hσ s t hst hs ht hx i hU
end
end Lemniscate22
#print axioms Lemniscate22.green_upper_branch_root_count_eq_period
