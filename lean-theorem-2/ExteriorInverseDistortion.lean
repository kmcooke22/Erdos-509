import ExteriorCollarPadding
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.Basic

namespace Lemniscate22
open Set Filter Complex
open scoped Topology

/-- Converts the classical lower bound for the exterior derivative
into the real operator-norm bound required by the collar proof. -/
theorem exterior_inverse_distortion {F G : ℂ → ℂ} {r : ℂ → ℝ}
    (hr : Continuous r) (hG : ∀ z, 1 < r z → ‖G z‖ = r z)
    (hinv : ∀ z, 1 < r z → F (G z) = z)
    (hGa : ∀ z, 1 < r z → DifferentiableAt ℂ G z)
    (hFa : ∀ w, 1 < ‖w‖ → DifferentiableAt ℂ F w)
    (hFd : ∀ w, 1 < ‖w‖ → 1-‖w‖⁻¹^2 ≤ ‖deriv F w‖)
    (z : ℂ) (hz : 1 < r z) :
    DifferentiableAt ℝ G z ∧ (1-(r z)⁻¹^2)*‖fderiv ℝ G z‖ ≤ 1 := by
  have h := hGa z hz
  refine ⟨h.restrictScalars ℝ,?_⟩
  have hw : 1 < ‖G z‖ := by rwa [hG z hz]
  have H := ((hFa (G z) hw).hasDerivAt.comp z h.hasDerivAt)
  have Hlocal : (F ∘ G) =ᶠ[𝓝 z] fun x => x := by
    filter_upwards [(isOpen_lt continuous_const hr).mem_nhds hz] with x hx
    exact hinv x hx
  have H' := H.congr_of_eventuallyEq Hlocal.symm
  have he := H'.unique (hasDerivAt_id z)
  have hn : ‖deriv F (G z)‖*‖deriv G z‖ = 1 := by
    rw [← norm_mul,he,norm_one]
  have hf : 1-(r z)⁻¹^2 ≤ ‖deriv F (G z)‖ := by simpa only [hG z hz] using hFd (G z) hw
  have hfr : ‖fderiv ℝ G z‖ = ‖deriv G z‖ := by
    have heq := (h.hasFDerivAt.restrictScalars ℝ).fderiv
    rw [heq,ContinuousLinearMap.norm_restrictScalars]
    exact (norm_deriv_eq_norm_fderiv (𝕜 := ℂ) (f := G) (x := z)).symm
  rw [hfr]
  exact (mul_le_mul_of_nonneg_right hf (norm_nonneg _)).trans_eq hn

end Lemniscate22
#print axioms Lemniscate22.exterior_inverse_distortion
