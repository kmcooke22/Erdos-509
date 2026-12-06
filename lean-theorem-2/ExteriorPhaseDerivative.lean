import ExteriorFourierPairing

namespace Lemniscate22
open Complex

theorem exterior_power_phase_derivative (a : ℂ) (k : ℤ) (θ : ℝ) :
    HasDerivAt (fun θ => a*exteriorPhase k θ) ((k:ℂ)*I*(a*exteriorPhase k θ)) θ := by
  have hr : HasDerivAt (fun x : ℝ => (x:ℂ)) (1:ℂ) θ :=
    Complex.ofRealCLM.hasDerivAt
  have h := ((((hr.const_mul (k:ℂ)).mul_const I).cexp).const_mul a)
  have he : a * (cexp ((k:ℂ)*(θ:ℂ)*I) * ((k:ℂ)*1*I)) =
      (k:ℂ)*I*(a*exteriorPhase k θ) := by unfold exteriorPhase; ring
  rw [he] at h
  exact h

end Lemniscate22
#print axioms Lemniscate22.exterior_power_phase_derivative
