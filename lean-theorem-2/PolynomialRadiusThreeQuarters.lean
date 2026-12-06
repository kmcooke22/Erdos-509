import PolynomialExteriorRadiusReduction

namespace Lemniscate22
open Set Metric MeasureTheory Complex Polynomial
open scoped Polynomial

/-- The exact numerical specialization used by the 2.2 theorem. -/
theorem polynomial_radius_three_quarters (hDist : ExteriorSharpDistortion)
    {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {u v : ℝ} (hu : 0≤u) (huv : u<v)
    (hK : IsConnected {w : ℂ | ‖P.eval w‖≤u}) :
    let c := v ^ ((P.natDegree:ℝ)⁻¹)
    let E := {z : ℂ | ‖P.eval ((c:ℂ)*z)‖≤v}
    ∃ a : ℂ, E ⊆ closedBall a
      (2-Real.sqrt 3/2 + Real.sqrt ((Real.log 7/2)*(1-(volume E).toReal/Real.pi))) := by
  intro c E
  let r := Real.sqrt 3 / 2
  have hr0 : 0 < r := div_pos (Real.sqrt_pos_of_pos (by norm_num)) two_pos
  have hr2 : r^2 = 3/4 := by
    dsimp [r]
    rw [div_pow,Real.sq_sqrt (by norm_num : (0:ℝ)≤3)]
    norm_num
  have hr1 : r < 1 := by
    by_contra! h
    have H := (sq_le_sq₀ (by norm_num : (0:ℝ)≤1) hr0.le).mpr h
    rw [hr2] at H
    norm_num at H
  have hs : 1 < r⁻¹ := (one_lt_inv₀ hr0).mpr hr1
  obtain ⟨a,h⟩ := polynomial_exterior_radius_reduction hDist hm hd hu huv hK hs
  have ha : Real.artanh (3/4:ℝ) = Real.log 7/2 := by
    rw [Real.artanh_eq_half_log (x := (3/4:ℝ)) (by norm_num : (3/4:ℝ) ∈ Icc (-1) 1)]
    norm_num
    ring
  refine ⟨a,?_⟩
  simpa only [inv_inv,hr2,ha,mul_comm (Real.log _ / _),r] using h

end Lemniscate22
#print axioms Lemniscate22.polynomial_radius_three_quarters
