import ExteriorApproximateContact
import CircumdiskContact

namespace Lemniscate22
open Set Metric
open scoped BigOperators

/-- Lemma 12 for the exterior contour, with the Laurent energy (D) as
an explicit input. Identifying (D) with the area deficit is separate. -/
theorem exterior_circle_radius (F : ℂ → ℂ) {s D R : ℝ} (hs : 1 < s)
    (hcont : ContinuousOn F (sphere 0 s)) (c : ℂ)
    (hc : F '' sphere 0 s ⊆ closedBall c R)
    (hmin : ∀ c' R', F '' sphere 0 s ⊆ closedBall c' R' → R ≤ R')
    (b₀ : ℂ) (b : ℕ → ℂ)
    (hd : HasSum (fun n : ℕ => (n+1:ℕ) * ‖b n‖^2) D)
    (hF : ∀ w : ℂ, 1 < ‖w‖ →
      HasSum (fun n : ℕ => b n * (w⁻¹)^(n+1)) (F w-w-b₀)) :
    R ≤ s + Real.sqrt (D * Real.artanh ((s⁻¹)^2)) := by
  classical
  by_cases hR : 0 < R
  · let K := (fun w => F w-c) '' sphere (0:ℂ) s
    have hsp : 0 < s := zero_lt_one.trans hs
    have hK : IsCompact K := (isCompact_sphere _ _).image_of_continuousOn
      (hcont.sub continuousOn_const)
    have hKs : sphere (0:ℂ) s |>.Nonempty := by
      refine ⟨(s:ℂ),?_⟩
      rw [mem_sphere_zero_iff_norm,Complex.norm_of_nonneg hsp.le]
    have hN : K.Nonempty := hKs.image _
    have hcov : K ⊆ closedBall 0 R := by
      rintro x ⟨w,hw,rfl⟩
      simpa [mem_closedBall,dist_eq_norm] using hc (mem_image_of_mem F hw)
    have hminK (u : ℂ) (r : ℝ) (hu : K ⊆ closedBall u r) : R ≤ r := by
      apply hmin (c+u) r
      rintro x ⟨w,hw,rfl⟩
      have H := hu (mem_image_of_mem (fun w => F w-c) hw)
      simpa only [mem_closedBall,dist_eq_norm,sub_sub] using H
    let T := K ∩ {x : ℂ | ‖x‖ = R}
    have hzero : (0:ℂ) ∈ closure (convexHull ℝ T) :=
      smallest_centered_disk_contact_hull_closure hK hN hR hcov hminK
    by_contra! hbad
    let ε := R - (s + Real.sqrt (D * Real.artanh ((s⁻¹)^2)))
    have hε : 0 < ε := sub_pos.mpr hbad
    obtain ⟨m,hm,hmε⟩ := Metric.mem_closure_iff.mp hzero ε hε
    obtain ⟨ι,inst,p,x,hp,hp₁,hx,hxm⟩ :=
      mem_convexHull_iff_exists_fintype.mp hm
    letI := inst
    choose w hw hwe using fun i => (hx i).1
    have hw' (i : ι) : ‖w i‖ = s := mem_sphere_zero_iff_norm.mp (hw i)
    have hwn (i : ι) : w i ≠ 0 := norm_ne_zero_iff.mp (by rw [hw']; exact hsp.ne')
    let z (i : ι) : ℂ := (s:ℂ)/(w i)
    have hz (i : ι) : ‖z i‖ = 1 := by
      rw [show z i = (s:ℂ)/w i from rfl,norm_div,hw',Complex.norm_of_nonneg hsp.le,
        div_self hsp.ne']
    have hzw (i : ι) : (s:ℂ) * (z i)⁻¹ = w i := by
      dsimp [z]
      field_simp [Complex.ofReal_ne_zero.mpr hsp.ne',hwn i]
    obtain ⟨a,hab,ham,hval⟩ := exterior_approximate_contact p x c m hR hp hp₁
      (fun i => (hx i).2) (by simpa only [Complex.real_smul] using hxm)
    have H := exterior_balanced_laurent F a z hs hz hab ham b₀ b hd hF
    have hEq : (∑ i, a i * F ((s:ℂ) * (z i)⁻¹)) = ∑ i, a i * (x i+c) := by
      refine Finset.sum_congr rfl (fun i _ => ?_)
      rw [hzw,← hwe,sub_add_cancel]
    rw [hEq,hval] at H
    rw [dist_zero_left] at hmε
    dsimp [ε] at hmε
    linarith
  · have : 0 ≤ Real.sqrt (D * Real.artanh ((s⁻¹)^2)) := Real.sqrt_nonneg _
    linarith

end Lemniscate22
#print axioms Lemniscate22.exterior_circle_radius
