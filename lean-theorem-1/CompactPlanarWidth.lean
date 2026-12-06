import ClosedCurveWidthHausdorff
import Mathlib.Analysis.Convex.Topology

namespace Lemniscate22
open Set Complex MeasureTheory
noncomputable section

def planeProjection (θ : ℝ) : ℂ →ₗ[ℝ] ℝ where
  toFun z := (z * Complex.exp ((θ:ℂ)*I)).re
  map_add' x y := by rw [add_mul, Complex.add_re]
  map_smul' r z := by
    simp [Complex.real_smul, mul_assoc, Complex.mul_re]

theorem continuous_planeProjection : Continuous (fun p : ℝ × ℂ => planeProjection p.1 p.2) := by
  exact Complex.continuous_re.comp (continuous_snd.mul
    (Complex.continuous_exp.comp ((Complex.continuous_ofReal.comp continuous_fst).mul continuous_const)))

def planarWidth (K : Set ℂ) (θ : ℝ) : ℝ :=
  sSup (planeProjection θ '' K) - sInf (planeProjection θ '' K)

theorem continuous_planarWidth {K : Set ℂ} (hK : IsCompact K) : Continuous (planarWidth K) :=
  (hK.continuous_sSup continuous_planeProjection).sub (hK.continuous_sInf continuous_planeProjection)

private theorem extremal_linear_mem_frontier {K : Set ℂ} (hK : IsClosed K)
    {f : ℂ →ₗ[ℝ] ℝ} {z : ℂ} (hz : z ∈ K)
    (hm : ∀ x ∈ K, f x ≤ f z) {w : ℂ} (hw : 0 < f w) : z ∈ frontier K := by
  rw [frontier, hK.closure_eq]
  refine ⟨hz, fun h => ?_⟩
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp h)
  let t := ε/(2*(‖w‖+1))
  have ht : 0 < t := by dsimp [t]; positivity
  have hd : dist (z+t • w) z < ε := by
    rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_pos ht]
    dsimp [t]
    have hden : 0 < 2*(‖w‖+1) := by positivity
    rw [div_mul_eq_mul_div, div_lt_iff₀ hden]
    nlinarith [mul_nonneg hε.le (norm_nonneg w)]
  have hbound := hm (z+t • w) (hball hd)
  rw [map_add, map_smul, smul_eq_mul] at hbound
  linarith [mul_pos ht hw]

theorem planarWidth_attained_on_frontier {K : Set ℂ} (hK : IsCompact K)
    (hne : K.Nonempty) (θ : ℝ) :
    ∃ z ∈ frontier K, ∃ w ∈ frontier K,
      planarWidth K θ = |planeProjection θ z - planeProjection θ w| := by
  let f := planeProjection θ
  have hf : Continuous f := continuous_planeProjection.comp (continuous_const.prodMk continuous_id)
  obtain ⟨z,hz,hz',hzm⟩ := hK.exists_sSup_image_eq_and_ge hne hf.continuousOn
  obtain ⟨w,hw,hw',hwm⟩ := hK.exists_sInf_image_eq_and_le hne hf.continuousOn
  let u := (Complex.exp ((θ:ℂ)*I))⁻¹
  have U : f u = 1 := by
    change ((Complex.exp ((θ:ℂ)*I))⁻¹ * Complex.exp ((θ:ℂ)*I)).re = 1
    rw [inv_mul_cancel₀ (Complex.exp_ne_zero _), Complex.one_re]
  have Z : z ∈ frontier K :=
    extremal_linear_mem_frontier hK.isClosed hz hzm (show 0 < f u by rw [U]; norm_num)
  have W : w ∈ frontier K :=
    extremal_linear_mem_frontier hK.isClosed (f := -f) hw
      (fun x hx => by simpa using neg_le_neg (hwm x hx))
      (w := -u) (by simp [U])
  exact ⟨z,Z,w,W,by change sSup (f '' K)-sInf (f '' K) = _; rw [hz',hw',
    abs_of_nonneg (sub_nonneg.mpr (hzm w hw))]⟩

theorem planarWidth_closure_convexHull {K : Set ℂ} (hK : IsCompact K)
    (hne : K.Nonempty) (θ : ℝ) : planarWidth (closure (convexHull ℝ K)) θ = planarWidth K θ := by
  let f := planeProjection θ
  have hf : Continuous f := continuous_planeProjection.comp (continuous_const.prodMk continuous_id)
  obtain ⟨z,hz,hz',hzm⟩ := hK.exists_sSup_image_eq_and_ge hne hf.continuousOn
  obtain ⟨w,hw,hw',hwm⟩ := hK.exists_sInf_image_eq_and_le hne hf.continuousOn
  let T := closure (convexHull ℝ K)
  have Ksub : K ⊆ T := (subset_convexHull ℝ K).trans subset_closure
  have hbound : T ⊆ f ⁻¹' Icc (f w) (f z) := by
    apply closure_minimal _ (isClosed_Icc.preimage hf)
    apply convexHull_min (fun x hx => (show f x ∈ Icc (f w) (f z) from ⟨hwm x hx,hzm x hx⟩))
    exact (convex_Icc (f w) (f z)).linear_preimage f
  have hBU : BddAbove (f '' T) := ⟨f z,by rintro _ ⟨x,hx,rfl⟩; exact (hbound hx).2⟩
  have hBL : BddBelow (f '' T) := ⟨f w,by rintro _ ⟨x,hx,rfl⟩; exact (hbound hx).1⟩
  have hSU : sSup (f '' T) = f z := le_antisymm
    (csSup_le ⟨f z,mem_image_of_mem _ (Ksub hz)⟩ (by rintro _ ⟨x,hx,rfl⟩; exact (hbound hx).2))
    (le_csSup hBU (mem_image_of_mem _ (Ksub hz)))
  have hSL : sInf (f '' T) = f w := le_antisymm
    (csInf_le hBL (mem_image_of_mem _ (Ksub hw)))
    (le_csInf ⟨f w,mem_image_of_mem _ (Ksub hw)⟩ (by rintro _ ⟨x,hx,rfl⟩; exact (hbound hx).1))
  change sSup (f '' T) - sInf (f '' T) = sSup (f '' K) - sInf (f '' K)
  rw [hSU,hSL,hz',hw']


theorem planarWidth_integral_le_frontier_length_of_smooth_loop {K : Set ℂ}
    (hK : IsCompact K) (hne : K.Nonempty) {a b : ℝ} (hab : a < b)
    {γ v : ℝ → ℂ} (hD : ∀ t, HasDerivAt γ (v t) t) (hv : Continuous v)
    (hcl : γ a = γ b) (hI : InjOn γ (Ioc a b)) (hfront : γ '' Ioc a b = frontier K) :
    (∫ θ in (0:ℝ)..Real.pi, planarWidth K θ) ≤
      (Measure.hausdorffMeasure 1 (frontier K)).toReal := by
  rw [← hfront]
  apply closed_curve_width_le_hausdorff hab hD hv hcl hI (continuous_planarWidth hK)
  intro θ _
  obtain ⟨z,hz,w,hw,he⟩ := planarWidth_attained_on_frontier hK hne θ
  rw [← hfront] at hz hw
  obtain ⟨t,ht,rfl⟩ := hz
  obtain ⟨s,hs,rfl⟩ := hw
  exact ⟨s,Ioc_subset_Icc_self hs,t,Ioc_subset_Icc_self ht,he.le⟩

end
end Lemniscate22
#print axioms Lemniscate22.planarWidth_integral_le_frontier_length_of_smooth_loop
