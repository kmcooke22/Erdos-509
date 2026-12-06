import GreenAngularCauchyGeneral
import CircleFieldIntegrable
open scoped ComplexConjugate BigOperators
namespace Lemniscate22
open Complex Real Set MeasureTheory
noncomputable section

/-- A full contour with angular length 2π times its sheet count must pay
the stated energy for a fixed normalized outward flux. -/
theorem green_contour_energy_of_flux {G D : ℝ → ℂ} {m δ : ℝ} (hm : 0<m)
    (hG : ContinuousOn G (Icc 0 (m*(2*π))))
    (hD : ContinuousOn D (Icc 0 (m*(2*π))))
    (hflux : (∫ θ in 0..m*(2*π), chargeDot (G θ) (-Complex.I*D θ)) = (2*π)*δ) :
    (2*π)*δ^2/m ≤ ∫ θ in Ioc (0:ℝ) (m*(2*π)), ‖G θ‖^2*‖D θ‖^2 := by
  let R := m*(2*π)
  let f : ℝ → ℝ := fun θ => chargeDot (G θ) (-Complex.I*D θ)
  have hR : 0<R := by dsimp [R]; positivity
  have hf : ContinuousOn f (Icc 0 R) := by
    have hN : ContinuousOn (fun θ => -Complex.I*D θ) (Icc 0 R) := continuous_const.continuousOn.mul hD
    exact ((continuous_re.comp_continuousOn hG).mul (continuous_re.comp_continuousOn hN)).add
      ((continuous_im.comp_continuousOn hG).mul (continuous_im.comp_continuousOn hN))
  have hf2 : IntegrableOn (fun θ => (f θ)^2) (Ioc 0 R) :=
    (hf.pow 2).integrableOn_compact isCompact_Icc |>.mono_set Ioc_subset_Icc_self
  have hq : ContinuousOn (fun θ => ‖G θ‖^2*‖D θ‖^2) (Icc 0 R) :=
    (hG.norm.pow 2).mul (hD.norm.pow 2)
  have hq2 : IntegrableOn (fun θ => ‖G θ‖^2*‖D θ‖^2) (Ioc 0 R) :=
    hq.integrableOn_compact isCompact_Icc |>.mono_set Ioc_subset_Icc_self
  have hm' : (∫ θ in Ioc (0:ℝ) R, (f θ)^2)
      ≤ ∫ θ in Ioc (0:ℝ) R, ‖G θ‖^2*‖D θ‖^2 := by
    apply setIntegral_mono_on hf2 hq2 measurableSet_Ioc
    intro θ hθ
    have H := chargeDot_abs_le (G θ) (-Complex.I*D θ)
    rw [norm_mul,norm_neg,Complex.norm_I,one_mul] at H
    have H' : (f θ)^2 ≤ (‖G θ‖*‖D θ‖)^2 := sq_le_sq.mpr
      (by rwa [abs_of_nonneg (by positivity : 0 ≤ ‖G θ‖*‖D θ‖)])
    simpa only [mul_pow] using H'
  have HC := green_angular_integral_sq_le_on hR hf
  have hE : (∫ θ in Ioc (0:ℝ) R, f θ) = (2*π)*δ := by
    rw [← intervalIntegral.integral_of_le hR.le]
    exact hflux
  rw [hE] at HC
  have H := HC.trans (mul_le_mul_of_nonneg_left hm' hR.le)
  have L : 0 < 2*π := by positivity
  apply (div_le_iff₀ hm).mpr
  apply (mul_le_mul_iff_right₀ L).mp
  dsimp [R] at H
  nlinarith only [H]
end
end Lemniscate22
#print axioms Lemniscate22.green_contour_energy_of_flux
