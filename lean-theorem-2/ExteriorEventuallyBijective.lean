import ExteriorInverseChart
open scoped Topology
namespace Lemniscate22
open Set Complex Filter Bornology
noncomputable section

/-- A normalized holomorphic map has a single sheet at the point at
infinity. This isolates the asymptotic input to the proper-map argument. -/
theorem exterior_eventually_one_sheet {G : ℂ → ℂ} {Ω : Set ℂ}
    (hΩ : Ω ∈ cobounded ℂ) (hG : Tendsto (fun z => G z/z) (cobounded ℂ) (𝓝 1))
    (hd : ∀ z∈Ω, DifferentiableAt ℂ G z) (hne : ∀ z∈Ω, G z≠0) :
    (∃ V ∈ cobounded ℂ, V⊆Ω ∧ Set.InjOn G V) ∧
      (∀ᶠ w in cobounded ℂ, ∃ z ∈ Ω, G z = w) := by
  classical
  let f := inverseInfinityChart G
  have hf0 : f 0 = 0 := by simp [f,inverseInfinityChart]
  have hfD : HasDerivAt f 1 0 := inverseInfinityChart_hasDerivAt hG
  have hfa : AnalyticAt ℂ f 0 := inverseInfinityChart_analyticAt hΩ hG hd hne
  have hfs : HasStrictDerivAt f 1 0 := by
    simpa only [hfD.deriv] using hfa.hasStrictDerivAt
  let F := hfs.localInverse f 1 0 one_ne_zero
  have hleft : ∀ᶠ w in 𝓝 (0:ℂ), F (f w) = w := hfs.eventually_left_inverse one_ne_zero
  have hright : ∀ᶠ w in 𝓝 (0:ℂ), f (F w) = w := by
    simpa only [hf0] using hfs.eventually_right_inverse one_ne_zero
  have hF0 : F 0 = 0 := by
    have H := mem_of_mem_nhds hleft
    change F (f 0) = 0 at H
    rwa [hf0] at H
  have hF : Tendsto F (𝓝 (0:ℂ)) (𝓝 0) := by
    have H : Tendsto F (𝓝 (f 0)) (𝓝 (F (f 0))) :=
      (hfs.to_localInverse one_ne_zero).hasDerivAt.continuousAt.tendsto
    rwa [hf0,hF0] at H
  have hinv : Tendsto (fun w : ℂ => w⁻¹) (cobounded ℂ) (𝓝 (0:ℂ)) := tendsto_inv₀_cobounded
  have hInvNE : Tendsto (fun w : ℂ => w⁻¹) (cobounded ℂ) (𝓝[≠] (0:ℂ)) :=
    tendsto_inv₀_cobounded'
  constructor
  · let V : Set ℂ := {z∈Ω | z≠0 ∧ F (f z⁻¹)=z⁻¹}
    have hV : V ∈ cobounded ℂ := by
      filter_upwards [hΩ,eventually_ne_cobounded (0:ℂ),hinv.eventually hleft] with z hz hz' hzL
      exact ⟨hz,hz',hzL⟩
    refine ⟨V,hV,inter_subset_left,?_⟩
    intro x hx y hy he
    have hfw (z : ℂ) (hz : z≠0) : f z⁻¹ = (G z)⁻¹ := by
      simp [f,inverseInfinityChart,hz]
    have H := congrArg (fun z : ℂ => F z⁻¹) he
    rw [← hfw x hx.2.1,← hfw y hy.2.1,hx.2.2,hy.2.2] at H
    exact inv_injective H
  · have hR : ∀ᶠ w : ℂ in cobounded ℂ, f (F w⁻¹) = w⁻¹ := hinv.eventually hright
    have hFne : ∀ᶠ w : ℂ in 𝓝[≠] 0, F w ≠ 0 := by
      filter_upwards [hright.filter_mono nhdsWithin_le_nhds,self_mem_nhdsWithin] with w hw hw'
      intro h
      rw [h,hf0] at hw
      exact (show w≠0 from hw') hw.symm
    have hFt : Tendsto F (𝓝[≠] (0:ℂ)) (𝓝[≠] (0:ℂ)) := by
      apply tendsto_inf.mpr
      refine ⟨hF.mono_left nhdsWithin_le_nhds,?_⟩
      exact tendsto_principal.mpr hFne
    have hO : ∀ᶠ w : ℂ in cobounded ℂ, (F w⁻¹)⁻¹ ∈ Ω :=
      ((tendsto_inv₀_nhdsNE_zero.comp hFt).comp hInvNE).eventually hΩ
    filter_upwards [hR,hO,hInvNE.eventually hFne] with w hw hwo hwne
    refine ⟨(F w⁻¹)⁻¹,hwo,?_⟩
    have E : (G ((F w⁻¹)⁻¹))⁻¹ = w⁻¹ := by
      simpa only [f,inverseInfinityChart,if_neg hwne] using hw
    exact inv_injective E

end
end Lemniscate22
#print axioms Lemniscate22.exterior_eventually_one_sheet
