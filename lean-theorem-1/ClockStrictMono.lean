import ClockIntegrability
namespace Lemniscate22
noncomputable section
open MeasureTheory Set

theorem angular_integrand_positive {x : ℝ} (hx : 0<x) (h : x^2≤5/2) :
    0 < angularIntegrand x := by
  have L := sinc_lower_bounds hx (by linarith) 5 (by decide)
  have D : 0 < Real.sin x/x := by linarith only [L.1,L.2,h]
  have hs : 0<Real.sin x := by
    simpa only [zero_mul] using (lt_div_iff₀ hx).1 D
  have eq : angularIntegrand x = clockNumerator x / (Real.sin x/x) := by
    unfold angularIntegrand clockNumerator
    field_simp [hx.ne',hs.ne']
  have V := (v_polynomial_bounds hx (by linarith) 1).1
  have E : vPoly 2 x = 1/3-x^2/30 := by
    simp only [vPoly,Finset.sum_range_succ,Finset.sum_range_zero,vTerm]
    norm_num [Nat.factorial]
    ring
  rw [E] at V
  rw [eq]
  exact div_pos (by linarith only [V,h]) D

theorem angular_clock_strict_of_sq {x y : ℝ} (hx : 0≤x) (hxy : x<y) (hy : y^2≤5/2) :
    angularClock x < angularClock y := by
  let z := (x+y)/2
  have hz : 0<z := by dsimp [z]; linarith only [hx,hxy]
  have xz : x≤z := by dsimp [z]; linarith
  have zy : z<y := by dsimp [z]; linarith
  have y0 := hx.trans hxy.le
  have bnd (w : ℝ) (w0 : 0≤w) (wy : w≤y) : w^2≤5/2 :=
    (((sq_le_sq₀ w0 y0).2 wy).trans hy)
  have Hx := angular_integrable hx (bnd x hx hxy.le)
  have Hz := angular_integrable hz.le (bnd z hz.le zy.le)
  have Hy := angular_integrable y0 hy
  have N : 0≤∫ u in x..z, angularIntegrand u := by
    refine intervalIntegral.integral_nonneg xz ?_
    intro w hw
    exact angular_integrand_nonnegative (hx.trans hw.1) (bnd w (hx.trans hw.1) (hw.2.trans zy.le))
  have cp : ContinuousOn angularIntegrand (Icc z y) := by
    intro w hw
    have p : 0<w := hz.trans_le hw.1
    have q := bnd w p.le hw.2
    have L := sinc_lower_bounds p (by linarith) 5 (by decide)
    have D : 0 < Real.sin w/w := by linarith only [L.1,L.2,q]
    have hs : 0<Real.sin w := by
      simpa only [zero_mul] using (lt_div_iff₀ p).1 D
    apply ContinuousAt.continuousWithinAt
    unfold angularIntegrand
    fun_prop (disch := positivity)
  have P : 0<∫ u in z..y, angularIntegrand u := by
    refine intervalIntegral.integral_pos zy cp ?_ ⟨z,left_mem_Icc.mpr zy.le,angular_integrand_positive hz (bnd z hz.le zy.le)⟩
    intro w hw
    exact (angular_integrand_positive (hz.trans hw.1) (bnd w (hz.le.trans hw.1.le) hw.2)).le
  have j1 := intervalIntegral.integral_add_adjacent_intervals Hx (Hx.symm.trans Hz)
  have j2 := intervalIntegral.integral_add_adjacent_intervals Hz (Hz.symm.trans Hy)
  unfold angularClock
  apply mul_lt_mul_of_pos_left _ (by positivity [Real.pi_pos])
  linarith only [N,P,j1,j2]

end
end Lemniscate22
#print axioms Lemniscate22.angular_clock_strict_of_sq
