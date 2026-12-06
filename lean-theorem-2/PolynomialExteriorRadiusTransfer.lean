import ExteriorCircleRadius
import ExteriorLaurentSeries

namespace Lemniscate22
open Set Metric Complex Polynomial
open scoped Polynomial Topology

/-- The full exterior contour is exactly the corresponding polynomial level. -/
theorem polynomial_exterior_collar_circle_image {P : ℂ[X]} {F : ℂ → ℂ}
    {c v s : ℝ} (hv : 0 < v) (hs : 1 < s) (hd : 0 < P.natDegree)
    (hF : BijOn F unitExterior {z : ℂ | v < ‖P.eval ((c:ℂ)*z)‖})
    (hP : ∀ w∈unitExterior, P.eval ((c:ℂ)*F w) = (v:ℂ)*w^P.natDegree) :
    F '' sphere 0 s = {z : ℂ | ‖P.eval ((c:ℂ)*z)‖ = v*s^P.natDegree} := by
  have hsp : 0 < s := zero_lt_one.trans hs
  have hp (w : ℂ) (hw : w∈unitExterior) :
      ‖P.eval ((c:ℂ)*F w)‖ = v*‖w‖^P.natDegree := by
    rw [hP _ hw,norm_mul,norm_pow,Complex.norm_of_nonneg hv.le]
  ext z
  constructor
  · rintro ⟨w,hw,rfl⟩
    rw [mem_sphere_zero_iff_norm] at hw
    have hwu : w∈unitExterior := by
      change 1 < ‖w‖
      rwa [hw]
    simp only [mem_ofPred_eq,hp _ hwu,hw]
  · intro hz
    change ‖P.eval ((c:ℂ)*z)‖ = v*s^P.natDegree at hz
    have ht : v < ‖P.eval ((c:ℂ)*z)‖ := (by
      rw [hz]
      nth_rw 1 [← mul_one v]
      rw [mul_lt_mul_iff_right₀ hv]
      exact one_lt_pow₀ hs hd.ne')
    obtain ⟨w,hw,rfl⟩ := hF.surjOn ht
    refine ⟨w,mem_sphere_zero_iff_norm.mpr ?_,rfl⟩
    rw [hp _ hw, mul_right_inj' hv.ne'] at hz
    exact (pow_left_inj₀ (norm_nonneg _) hsp.le hd.ne').mp hz

/-- For a compact polynomial sublevel, every closed ball covering the entire
level curve covers the whole sublevel. Follow a ray from the proposed centre
through each point until it meets the level curve. -/
theorem polynomial_level_cover_set {P : ℂ[X]} (hd : 0 < P.natDegree)
    {c : ℝ} (hc : c ≠ 0) {v R : ℝ} (u : ℂ)
    (hcov : {z : ℂ | ‖P.eval ((c:ℂ)*z)‖ = v} ⊆ closedBall u R) :
    {z : ℂ | ‖P.eval ((c:ℂ)*z)‖ ≤ v} ⊆ closedBall u R := by
  have hcC : (c : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hc
  let K := {z : ℂ | ‖P.eval ((c:ℂ)*z)‖ ≤ v}
  have hK : IsCompact K := by
    let g : ℂ ≃ₜ ℂ := Homeomorph.mulLeft₀ (c:ℂ) hcC
    exact g.isCompact_preimage.mpr (isCompact_polynomial_norm_sublevel P hd v)
  intro x hx
  obtain ⟨y,hy,heq,hybound⟩ := enclosingRadiusAt_attained hK ⟨x,hx⟩ u
  have hb : ‖P.eval ((c:ℂ)*y)‖ = v := by
    apply le_antisymm hy
    by_contra! hn
    have hcP : Continuous (fun z : ℂ => ‖P.eval ((c:ℂ)*z)‖) :=
      (P.continuous.comp (continuous_const.mul continuous_id)).norm
    have hnh : K ∈ 𝓝 y := Filter.mem_of_superset
      ((isOpen_lt hcP continuous_const).mem_nhds hn) fun z hz => show ‖P.eval ((c:ℂ)*z)‖ ≤ v from le_of_lt hz
    obtain ⟨ε,hε,hsub⟩ := Metric.mem_nhds_iff.mp hnh
    have : ∃ z ∈ ball y ε, dist y u < dist z u := by
      by_cases H : y = u
      · refine ⟨y+(ε/2:ℝ),?_,?_⟩
        · rw [mem_ball,dist_eq_norm,add_sub_cancel_left,Complex.norm_of_nonneg (by positivity)]
          linarith
        · rw [H,dist_self,dist_eq_norm,add_sub_cancel_left]
          exact norm_pos_iff.mpr (Complex.ofReal_ne_zero.mpr (half_pos hε).ne')
      · let a : ℝ := ε/(2*‖y-u‖)
        have hA : 0 < a := div_pos hε (by exact mul_pos two_pos (norm_pos_iff.mpr (sub_ne_zero.mpr H)))
        have hn0 : 0 < ‖y-u‖ := norm_pos_iff.mpr (sub_ne_zero.mpr H)
        refine ⟨y+(a:ℂ)*(y-u),?_,?_⟩
        · rw [mem_ball,dist_eq_norm,add_sub_cancel_left,norm_mul,Complex.norm_of_nonneg hA.le]
          dsimp [a]
          have he : ε / (2*‖y-u‖) * ‖y-u‖ = ε/2 := by field_simp
          rw [he]
          linarith
        · rw [dist_eq_norm,dist_eq_norm,
            show y+(a:ℂ)*(y-u)-u = ((1+a:ℝ):ℂ)*(y-u) by push_cast; ring,
            norm_mul,Complex.norm_of_nonneg (by positivity)]
          nlinarith [mul_pos hA hn0]
    obtain ⟨z,hz,hzy⟩ := this
    exact (not_lt_of_ge (hybound z (hsub hz))) (heq ▸ hzy)
  exact mem_closedBall.mpr ((hybound x hx).trans (heq ▸ mem_closedBall.mp (hcov hb)))

end Lemniscate22
#print axioms Lemniscate22.polynomial_exterior_collar_circle_image
#print axioms Lemniscate22.polynomial_level_cover_set
