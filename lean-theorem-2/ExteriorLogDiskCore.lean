import ExteriorLogDiskRealBounds

namespace Lemniscate22

/-- The logarithm of a circle with real centre `cosh A` and radius `sinh A`
lies in the radius-`A` disk. This is the sharp scalar inequality in the
logarithmic kernel estimate, stated in terms of its exact circle identity. -/
theorem exterior_log_disk_core {A u v : ℝ} (hA : 0 ≤ A)
    (hv : |v| < Real.pi / 2) (h : Real.cosh u = Real.cosh A * Real.cos v) :
    u^2 + v^2 ≤ A^2 := by
  have hcv : 0 < Real.cos v := Real.cos_pos_of_mem_Ioo
    ⟨(abs_lt.mp hv).1,(abs_lt.mp hv).2⟩
  have huA : |u| ≤ A := by
    have hh : Real.cosh u ≤ Real.cosh A := by
      rw [h]
      calc
        Real.cosh A * Real.cos v ≤ Real.cosh A * 1 :=
          mul_le_mul_of_nonneg_left (Real.cos_le_one _) (Real.cosh_pos _).le
        _ = _ := mul_one _
    simpa [abs_of_nonneg hA] using Real.cosh_le_cosh.mp hh
  let R := Real.sqrt (u^2+v^2)
  have hR : 0 ≤ R := Real.sqrt_nonneg _
  have hR2 : R^2 = u^2+v^2 := Real.sq_sqrt (by positivity)
  have huR : |u| ≤ R := by
    by_contra! hn
    have := (sq_lt_sq₀ hR (abs_nonneg u)).mpr hn
    rw [hR2, sq_abs] at this
    nlinarith
  have hb := exterior_log_cosh_sub_le (abs_nonneg u) huR
  rw [hR2, Real.cosh_abs, sq_abs] at hb
  have hl := exterior_neg_log_cos_ge (abs_nonneg v) hv
  rw [sq_abs, Real.cos_abs] at hl
  have hlog : -Real.log (Real.cos v) =
      Real.log (Real.cosh A) - Real.log (Real.cosh u) := by
    rw [h, Real.log_mul (Real.cosh_pos A).ne' hcv.ne']
    ring
  have hlogR : Real.log (Real.cosh R) ≤ Real.log (Real.cosh A) := by
    rw [hlog] at hl
    linarith
  have hRA : R ≤ A := by
    by_contra! hn
    have hc : Real.cosh A < Real.cosh R := Real.cosh_lt_cosh.mpr (by
      simpa [abs_of_nonneg hA, abs_of_nonneg hR] using hn)
    exact (not_lt_of_ge hlogR) (Real.log_lt_log (Real.cosh_pos A) hc)
  rw [← hR2]
  exact (sq_le_sq₀ hR hA).mpr hRA

end Lemniscate22
#print axioms Lemniscate22.exterior_log_disk_core
