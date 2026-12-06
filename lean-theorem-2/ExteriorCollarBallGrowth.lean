import CompactCircumdisk
open scoped ComplexConjugate
namespace Lemniscate22
open Set Complex Metric Real

/-- Enlarging a compact set by all points less than distance D from it
increases the necessary enclosing radius by at least D. -/
theorem enclosingRadius_grows_with_collar {K E : Set ℂ} (hK : IsCompact K)
    (hN : K.Nonempty) {D R : ℝ} (hD : 0<D) (c : ℂ)
    (hthick : ∀ x∈K, ∀ y : ℂ, dist y x < D → y∈E)
    (hcover : E ⊆ closedBall c R) :
    enclosingRadiusAt K c+D ≤ R := by
  obtain ⟨x,hx,hxr,hxmax⟩ := enclosingRadiusAt_attained hK hN c
  rw [← hxr]
  by_contra! H
  let d : ℝ := (max 0 (R-dist x c)+D)/2
  have hd : 0<d := by dsimp [d]; positivity
  have hmax : max 0 (R-dist x c)<D := max_lt hD (by linarith)
  have hdD : d<D := by dsimp [d]; linarith
  have hdR : R < dist x c+d := by dsimp [d]; linarith [le_max_right 0 (R-dist x c)]
  have Hy : ∃ y : ℂ, dist y x=d ∧ dist y c=dist x c+d := by
    by_cases h : x=c
    · refine ⟨x+(d:ℂ),?_ ,?_⟩
      · rw [dist_eq_norm,add_sub_cancel_left,Complex.norm_real,Real.norm_eq_abs,abs_of_pos hd]
      · rw [h,dist_self,zero_add,dist_eq_norm,add_sub_cancel_left,
          Complex.norm_real,Real.norm_eq_abs,abs_of_pos hd]
    · let r := ‖x-c‖
      have hr : 0<r := norm_pos_iff.mpr (sub_ne_zero.mpr h)
      let s := d/r
      have hs : 0 ≤ s := div_nonneg hd.le hr.le
      let y := x+(s:ℂ)*(x-c)
      have Ea : y-x=(s:ℂ)*(x-c) := by dsimp [y]; ring
      have Eb : y-c=((1+s:ℝ):ℂ)*(x-c) := by dsimp [y]; push_cast; ring
      refine ⟨y,?_ ,?_⟩
      · rw [dist_eq_norm,Ea,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg hs]
        change d/r*r = d
        exact div_mul_cancel₀ _ hr.ne'
      · rw [dist_eq_norm,dist_eq_norm,Eb,norm_mul,Complex.norm_real,Real.norm_eq_abs,
          abs_of_pos (by positivity : 0<1+s)]
        change (1+d/r)*r=r+d
        field_simp [hr.ne'] <;> ring
  obtain ⟨y,hy₁,hy₂⟩ := Hy
  have hc := mem_closedBall.mp (hcover (hthick x hx y (hy₁ ▸ hdD)))
  rw [hy₂] at hc
  exact hdR.not_ge hc

end Lemniscate22
#print axioms Lemniscate22.enclosingRadius_grows_with_collar
