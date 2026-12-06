import SignedCircleChargeCrossBound
open scoped Polynomial
namespace Lemniscate22
open Set Complex Real Polynomial Metric
noncomputable section

/-- Choose one radius for every possible charge placement supported on the
unit sublevel and every contour at or above a strictly higher level. -/
theorem green_charge_uniform_separation (P : ℂ[X]) (hd : 0<P.natDegree)
    {ρ : ℝ} (hρ : 1<ρ) :
    ∃ R : ℝ, 0<R ∧ ∀ r ≤ R, ∀ c : ℂ, ‖P.eval c‖ ≤ 1 →
      ∀ z : ℂ, ρ ≤ ‖P.eval z‖ → r < ‖z-c‖ := by
  let K := {z : ℂ | ‖P.eval z‖ ≤ 1}
  let U := {z : ℂ | ‖P.eval z‖ < ρ}
  have hK : IsCompact K := isCompact_polynomial_norm_sublevel P hd 1
  have hU : IsOpen U := isOpen_lt P.continuous.norm continuous_const
  have hKU : K ⊆ U := fun _ h => (show ‖P.eval _‖ ≤ 1 from h).trans_lt hρ
  obtain ⟨R,hR,H⟩ := hK.exists_cthickening_subset_open hU hKU
  refine ⟨R,hR,?_⟩
  intro r hr c hc z hz
  by_contra! hzr
  have h := H (mem_cthickening_of_dist_le z c R K hc
    (by rw [dist_eq_norm]; exact hzr.trans hr))
  exact (show ‖P.eval z‖ < ρ from h).not_ge hz
end
end Lemniscate22
#print axioms Lemniscate22.green_charge_uniform_separation
