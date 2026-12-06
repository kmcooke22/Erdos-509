import PolynomialExteriorRadiusReduction

namespace Lemniscate22
open Set Metric Complex Polynomial MeasureTheory Filter
open scoped Polynomial Topology

/-- The same checked radius reduction yields the universal bound two by
letting the exterior test radius tend to infinity. -/
theorem polynomial_radius_two (hDist : ExteriorSharpDistortion)
    {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {u v : ℝ} (hu : 0≤u) (huv : u<v)
    (hK : IsConnected {w : ℂ | ‖P.eval w‖≤u}) :
    let c := v ^ ((P.natDegree:ℝ)⁻¹)
    ∃ a : ℂ, {z : ℂ | ‖P.eval ((c:ℂ)*z)‖≤v} ⊆ closedBall a 2 := by
  intro c
  have hv := hu.trans_lt huv
  have hc : 0<c := Real.rpow_pos_of_pos hv _
  have hcC : (c:ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hc.ne'
  let E := {z : ℂ | ‖P.eval ((c:ℂ)*z)‖≤v}
  have hE : IsCompact E := (Homeomorph.mulLeft₀ (c:ℂ) hcC).isCompact_preimage.mpr
    (isCompact_polynomial_norm_sublevel P hd _)
  have hN : E.Nonempty := by
    obtain ⟨z,hz⟩ := hK.nonempty
    refine ⟨(c:ℂ)⁻¹*z,?_⟩
    change ‖P.eval ((c:ℂ)*((c:ℂ)⁻¹*z))‖ ≤ v
    rw [← mul_assoc,mul_inv_cancel₀ hcC,one_mul]
    exact (show ‖P.eval z‖ ≤ u from hz).trans huv.le
  obtain ⟨a,S,_,hSa,hMin⟩ := exists_smallest_closedBall hE hN
  let D := 1-(volume E).toReal/Real.pi
  let f (s : ℝ) := 2-s⁻¹ + Real.sqrt (D * Real.artanh ((s⁻¹)^2))
  have hflim : Tendsto f atTop (𝓝 2) := by
    have hinv : Tendsto (fun s : ℝ => s⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero
    have hFrac : ContinuousAt (fun x : ℝ => (1+x)/(1-x)) 0 :=
      ((continuousAt_const.add continuousAt_id).div (continuousAt_const.sub continuousAt_id) (by norm_num))
    have hLog : ContinuousAt Real.log (((fun x : ℝ => (1+x)/(1-x)) 0)) :=
      Real.continuousAt_log (by norm_num)
    have hLogC : ContinuousAt (Real.log ∘ fun x : ℝ => (1+x)/(1-x)) 0 :=
      ContinuousAt.comp (f := fun x : ℝ => (1+x)/(1-x)) (x := (0:ℝ)) hLog hFrac
    have h0 : ContinuousAt (fun x : ℝ => 1/2 * Real.log ((1+x)/(1-x))) 0 :=
      (show ContinuousAt (fun _ : ℝ => (1/2:ℝ)) 0 from continuousAt_const).mul hLogC
    have hArt0 : ContinuousAt Real.artanh 0 := by
      apply h0.congr_of_eventuallyEq
      filter_upwards [Ioo_mem_nhds (by norm_num : (-1:ℝ)<0) (by norm_num : (0:ℝ)<1)] with x hx
      exact Real.artanh_eq_half_log (Ioo_subset_Icc_self hx)
    have hpow : Tendsto (fun s : ℝ => (s⁻¹)^2) atTop (𝓝 0) := by simpa using hinv.pow 2
    have hAr : Tendsto (fun s : ℝ => Real.artanh ((s⁻¹)^2)) atTop (𝓝 0) := by
      simpa only [Real.artanh_zero, Function.comp_def] using hArt0.tendsto.comp hpow
    have hD : Tendsto (fun s : ℝ => D * Real.artanh ((s⁻¹)^2)) atTop (𝓝 0) := by
      simpa only [mul_zero] using hAr.const_mul D
    have hB : Tendsto (fun s : ℝ => Real.sqrt (D * Real.artanh ((s⁻¹)^2))) atTop (𝓝 0) := by
      simpa only [Real.sqrt_zero,Function.comp_def] using
        (Real.continuous_sqrt.continuousAt (x := 0)).tendsto.comp hD
    simpa [f] using (tendsto_const_nhds.sub hinv).add hB
  have hS : S ≤ 2 := le_of_tendsto_of_tendsto tendsto_const_nhds hflim (by
    filter_upwards [eventually_gt_atTop (1:ℝ)] with s hs
    obtain ⟨d,hd'⟩ := polynomial_exterior_radius_reduction hDist hm hd hu huv hK hs
    exact hMin d (f s) hd')
  exact ⟨a,hSa.trans (closedBall_subset_closedBall hS)⟩

end Lemniscate22
#print axioms Lemniscate22.polynomial_radius_two
