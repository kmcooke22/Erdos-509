import CircumdiskContactCases
import ContactTriangleAngles
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

namespace Lemniscate22
open Set Complex Metric EuclideanGeometry
open scoped EuclideanGeometry RealInnerProductSpace Pointwise

/-- A triangle inscribed in the unit circle and containing its center
has perimeter at least four. -/
theorem unit_centered_contact_triangle_perimeter (b : AffineBasis (Fin 3) ℝ ℂ)
    (hv : ∀ i, ‖b i‖=1) (h0 : (0:ℂ) ∈ convexHull ℝ (range b)) :
    4 ≤ ‖b 1-b 2‖ + ‖b 2-b 0‖ + ‖b 0-b 1‖ := by
  let j (i : Fin 3) := i+1
  let k (i : Fin 3) := i+2
  have hij (i : Fin 3) : i≠j i := by fin_cases i <;> decide
  have hik (i : Fin 3) : i≠k i := by fin_cases i <;> decide
  have hjk (i : Fin 3) : j i≠k i := by fin_cases i <;> decide
  let a (i : Fin 3) := ∠ (b (j i)) (b i) (b (k i))
  have angleSum : a 0 + a 1 + a 2 = Real.pi := by
    have H := EuclideanGeometry.angle_add_angle_add_angle_eq_pi (b 2)
      (b.ind.injective.ne (by decide : (1:Fin 3) ≠ 0))
    change ∠ (b 1) (b 0) (b 2) + ∠ (b 2) (b 1) (b 0) + ∠ (b 0) (b 2) (b 1) = _
    rw [EuclideanGeometry.angle_comm (b 1) (b 0) (b 2),
      EuclideanGeometry.angle_comm (b 2) (b 1) (b 0),
      EuclideanGeometry.angle_comm (b 0) (b 2) (b 1)]
    linarith only [H]
  let T : Affine.Triangle ℝ ℂ := ⟨b,b.ind⟩
  have hrad : (1:ℝ) = T.circumradius := by
    apply T.eq_circumradius_of_dist_eq (p := (0:ℂ))
    · change (0:ℂ) ∈ affineSpan ℝ (range b)
      rw [b.tot]
      trivial
    · intro i
      simpa [T,dist_zero_right] using hv i
  have step (i : Fin 3) : 4 / Real.pi * a i ≤ ‖b (j i)-b (k i)‖ := by
    obtain ⟨e,d,c,hd,hc,hdc,hi,ho⟩ := triangle_chord_rotation b hv h0 (hij i) (hik i) (hjk i)
    have ha : a i ∈ Ioc 0 (Real.pi/2) := by
      rcases ho with ⟨hj,hk⟩|⟨hj,hk⟩
      · exact (normalized_chord_angle b hv (hij i) (hik i) (hjk i) e hd hc hdc hi hj hk).1
      · rw [show a i = ∠ (b (k i)) (b i) (b (j i)) from EuclideanGeometry.angle_comm _ _ _]
        exact (normalized_chord_angle b hv (hik i) (hij i) (hjk i).symm e hd hc hdc hi hk hj).1
    have hs := Real.mul_le_sin ha.1.le ha.2
    have hs0 : Real.sin (a i) > 0 := Real.sin_pos_of_pos_of_lt_pi ha.1 (by linarith [ha.2,Real.pi_pos])
    have HD := T.dist_div_sin_angle_eq_two_mul_circumradius (hij i).symm (hjk i) (hik i)
    change dist (b (j i)) (b (k i)) / Real.sin (a i) = 2 * T.circumradius at HD
    rw [← hrad,mul_one,div_eq_iff hs0.ne',dist_eq_norm] at HD
    rw [HD]
    calc _ = 2 * (2/Real.pi*a i) := by ring
         _ ≤ _ := mul_le_mul_of_nonneg_left hs (by norm_num)
  have H := add_le_add (add_le_add (step 0) (step 1)) (step 2)
  change 4/Real.pi*a 0+4/Real.pi*a 1+4/Real.pi*a 2 ≤
    ‖b 1-b 2‖ + ‖b 2-b 0‖ + ‖b 0-b 1‖ at H
  rwa [← mul_add,← mul_add,angleSum,div_mul_cancel₀ _ Real.pi_ne_zero] at H

theorem smallest_closedBall_contact_triple {K : Set ℂ} (hK : IsCompact K)
    (hN : K.Nonempty) {c : ℂ} {R : ℝ} (hR : 0 < R)
    (hB : K ⊆ closedBall c R)
    (hmin : ∀ (d : ℂ) (r : ℝ), K ⊆ closedBall d r → R ≤ r) :
    ∃ x ∈ K, ∃ y ∈ K, ∃ z ∈ K, 4*R ≤ ‖x-y‖+‖y-z‖+‖z-x‖ := by
  let N (x : ℂ) := R⁻¹ • (-c+x)
  let U := N '' K
  have hU : IsCompact U := hK.image (by dsimp [N]; fun_prop)
  have hUN : U.Nonempty := hN.image _
  have hUsub : U ⊆ closedBall 0 1 := by
    rintro _ ⟨x,hx,rfl⟩
    have H : ‖-c+x‖ ≤ R := by
      simpa [dist_eq_norm,sub_eq_add_neg,add_comm] using mem_closedBall.mp (hB hx)
    apply mem_closedBall_zero_iff.mpr
    change ‖R⁻¹ • (-c+x)‖ ≤ 1
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hR)]
    exact (mul_le_mul_of_nonneg_left H (inv_nonneg.mpr hR.le)).trans_eq (inv_mul_cancel₀ hR.ne')
  have hUmin (d : ℂ) (r : ℝ) (H : U ⊆ closedBall d r) : 1≤r := by
    have G : K ⊆ closedBall (c+R • d) (R*r) := by
      intro x hx
      have Hr := mem_closedBall.mp (H (mem_image_of_mem N hx))
      have E : x-(c+R • d) = R • (N x-d) := by
        change x-(c+R • d) = R • (R⁻¹ • (-c+x)-d)
        rw [smul_sub,smul_smul,mul_inv_cancel₀ hR.ne',one_smul]
        abel
      rw [mem_closedBall,dist_eq_norm,E,norm_smul,Real.norm_eq_abs,abs_of_pos hR]
      exact mul_le_mul_of_nonneg_left (by simpa [dist_eq_norm] using Hr) hR.le
    have HH := hmin _ _ G
    exact le_of_mul_le_mul_left (by simpa using HH) hR
  have Q : ∃ x ∈ U, ∃ y ∈ U, ∃ z ∈ U, 4 ≤ ‖x-y‖+‖y-z‖+‖z-x‖ := by
    rcases unit_disk_contact_cases hU hUN hUsub hUmin with ⟨a,ha,hna,hunit⟩ | ⟨b,hb,hv,hzero⟩
    · refine ⟨a,ha,-a,hna,a,ha,?_⟩
      rw [sub_self,norm_zero,add_zero,norm_sub_rev (-a) a,sub_neg_eq_add,← two_smul ℝ a,
        norm_smul,Real.norm_of_nonneg (by norm_num : 0 ≤ (2:ℝ)),hunit,mul_one]
      norm_num
    · exact ⟨b 1,hb (mem_range_self 1),b 2,hb (mem_range_self 2),b 0,hb (mem_range_self 0),
        unit_centered_contact_triangle_perimeter b hv hzero⟩
  obtain ⟨x,⟨x₀,hx,rfl⟩,y,⟨y₀,hy,rfl⟩,z,⟨z₀,hz,rfl⟩,h⟩ := Q
  have F (x y : ℂ) : ‖N x-N y‖ = R⁻¹*‖x-y‖ := by
    change ‖R⁻¹ • (-c+x)-R⁻¹ • (-c+y)‖ = _
    rw [← smul_sub,norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hR)]
    congr 2
    abel
  simp only [F] at h
  refine ⟨x₀,hx,y₀,hy,z₀,hz,?_⟩
  rw [← mul_add,← mul_add,← div_eq_inv_mul] at h
  exact (le_div_iff₀ hR).mp h


end Lemniscate22
#print axioms Lemniscate22.unit_centered_contact_triangle_perimeter

#print axioms Lemniscate22.smallest_closedBall_contact_triple
