import ExteriorUnivalentAnalyticTools
import ExteriorLaurentRegularPart

namespace Lemniscate22
open Set Metric Filter Bornology Complex
open scoped Topology

/-- The logarithm of the normalized exterior divided difference, expressed
in the inverse coordinate; it extends through the diagonal and infinity. -/
theorem exterior_divided_difference_log {F : ℂ → ℂ} (hinj : InjOn F unitExterior)
    (hF : ∀ w∈unitExterior, AnalyticAt ℂ F w)
    (hInf : Tendsto (fun w => F w/w) (cobounded ℂ) (𝓝 1))
    {z : ℂ} (hz : 1 < ‖z‖) :
    ∃ L : ℂ → ℂ, DifferentiableOn ℂ L (ball 0 1) ∧ L 0 = 0 ∧
      Complex.exp (L z⁻¹) = deriv F z ∧
      (∀ w : ℂ, 1 < ‖w‖ → w ≠ z →
        Complex.exp (L w⁻¹) = (F w-F z)/(w-z)) := by
  obtain ⟨B,hBd,hB⟩ := exterior_regular_part hF hInf
  have hzne : z ≠ 0 := norm_pos_iff.mp (zero_lt_one.trans hz)
  have hi (w : ℂ) (hw : 1<‖w‖) : w⁻¹∈ball (0:ℂ) 1 := by
    rw [mem_ball_zero_iff,norm_inv]
    exact inv_lt_one_of_one_lt₀ hw
  let K (u : ℂ) := 1 - u*z⁻¹ * dslope B z⁻¹ u
  have hDb := (Complex.differentiableOn_dslope (isOpen_ball.mem_nhds (hi z hz))).mpr hBd
  have hKd : DifferentiableOn ℂ K (ball 0 1) :=
    (show DifferentiableOn ℂ (fun _ : ℂ => (1:ℂ)) (ball 0 1) from differentiableOn_const (1:ℂ)).sub ((differentiableOn_id.mul_const _).mul hDb)
  have hK₀ : K 0 = 1 := by simp [K]
  have hKgen (w : ℂ) (hw : 1<‖w‖) (hwz : w ≠ z) :
      K w⁻¹ = (F w-F z)/(w-z) := by
    have hwne : w ≠ 0 := norm_pos_iff.mp (zero_lt_one.trans hw)
    have hInv : w⁻¹ ≠ z⁻¹ := fun h => hwz (inv_injective h)
    rw [show K w⁻¹ = 1 - w⁻¹*z⁻¹ * dslope B z⁻¹ w⁻¹ from rfl,
      dslope_of_ne _ hInv,slope_def_field,hB w hw,hB z hz]
    field_simp [hzne,hwne,sub_ne_zero.mpr hInv,sub_ne_zero.mpr hwz]
    ring
  have hKdiag : K z⁻¹ = deriv F z := by
    have haz : DifferentiableAt ℂ B z⁻¹ := hBd.differentiableAt (isOpen_ball.mem_nhds (hi z hz))
    have h₁ := haz.hasDerivAt.comp z ((hasDerivAt_id z).inv hzne)
    have h₂ := (hasDerivAt_id z).add h₁
    have hEq : (fun w => w + B w⁻¹) =ᶠ[𝓝 z] F := by
      filter_upwards [(isOpen_lt continuous_const continuous_norm).mem_nhds hz] with w hw
      exact (hB w hw).symm
    have HD := (show HasDerivAt (fun w => w+B w⁻¹) _ z from h₂).congr_of_eventuallyEq hEq.symm
    rw [HD.deriv]
    simp only [K,dslope_same,id_eq]
    field_simp [hzne]
    ring
  have hh (u : ℂ) (hu : u∈ball (0:ℂ) 1) : K u ≠ 0 := by
    by_cases hu0 : u=0
    · rw [hu0,hK₀]
      exact one_ne_zero
    by_cases huz : u=z⁻¹
    · rw [huz,hKdiag]
      exact exterior_deriv_ne_zero_of_injOn (hF z hz)
        ((isOpen_lt continuous_const continuous_norm).mem_nhds hz) hinj
    have hUw : 1<‖u⁻¹‖ := by
      rw [norm_inv]
      exact (one_lt_inv₀ (norm_pos_iff.mpr hu0)).mpr (mem_ball_zero_iff.mp hu)
    have hne : u⁻¹ ≠ z := fun e => huz (by rw [← e,inv_inv])
    have H := hKgen (u⁻¹) hUw hne
    rw [inv_inv] at H
    rw [H]
    exact div_ne_zero (sub_ne_zero.mpr fun h => hne (hinj hUw hz h)) (sub_ne_zero.mpr hne)
  obtain ⟨L,hLd,hLe⟩ := exterior_exists_log hKd hh
  let L₀ (u : ℂ) := L u - L 0
  have he (u : ℂ) (hu : u ∈ ball (0:ℂ) 1) : Complex.exp (L₀ u) = K u := by
    rw [show L₀ u = L u-L 0 from rfl,Complex.exp_sub,hLe u hu,
      hLe 0 (mem_ball_self zero_lt_one),hK₀,div_one]
  refine ⟨L₀,fun w hw => ((hLd w hw).sub_const _).differentiableAt.differentiableWithinAt,
    sub_self _,(he _ (hi z hz)).trans hKdiag,?_⟩
  intro w hw hwz
  exact (he _ (hi w hw)).trans (hKgen w hw hwz)

end Lemniscate22
#print axioms Lemniscate22.exterior_divided_difference_log
