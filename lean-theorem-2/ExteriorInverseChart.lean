import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Analytic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Normed.Field.Lemmas
import Mathlib.Analysis.Calculus.Deriv.Slope
open scoped Topology
namespace Lemniscate22
open Set Complex Filter Bornology Metric
noncomputable section

def inverseInfinityChart (G : ℂ → ℂ) (w : ℂ) : ℂ :=
  by classical exact if w=0 then 0 else (G w⁻¹)⁻¹

/-- A normalized exterior map has reciprocal-coordinate derivative one
at infinity, without requiring a Laurent expansion first. -/
theorem inverseInfinityChart_hasDerivAt {G : ℂ → ℂ}
    (hG : Tendsto (fun z => G z/z) (cobounded ℂ) (𝓝 1)) :
    HasDerivAt (inverseInfinityChart G) 1 0 := by
  apply hasDerivAt_iff_tendsto_slope_zero.mpr
  have H := hG.comp (tendsto_inv₀_nhdsNE_zero (α := ℂ))
  have H' := H.inv₀ (one_ne_zero : (1:ℂ)≠0)
  have H₁ : Tendsto (fun z : ℂ => (G z⁻¹/z⁻¹)⁻¹) (𝓝[≠] 0) (𝓝 1) := by
    simpa only [Function.comp_apply,inv_one] using H'
  apply H₁.congr'
  filter_upwards [self_mem_nhdsWithin] with z hz
  have hz' : z ≠ 0 := hz
  simp [inverseInfinityChart,hz',div_eq_mul_inv,mul_comm]

theorem inverseInfinityChart_analyticAt {G : ℂ → ℂ} {Ω : Set ℂ}
    (hΩ : Ω ∈ cobounded ℂ) (hG : Tendsto (fun z => G z/z) (cobounded ℂ) (𝓝 1))
    (hd : ∀ z∈Ω, DifferentiableAt ℂ G z) (hne : ∀ z∈Ω, G z≠0) :
    AnalyticAt ℂ (inverseInfinityChart G) 0 := by
  have he : ∀ᶠ w : ℂ in 𝓝[≠] 0, w⁻¹ ∈ Ω :=
    (tendsto_inv₀_nhdsNE_zero (α := ℂ)).eventually hΩ
  have hAll : ∀ᶠ w : ℂ in 𝓝[≠] 0, DifferentiableAt ℂ (inverseInfinityChart G) w := by
    filter_upwards [he,self_mem_nhdsWithin] with w hw hw₀
    have hwne : w≠0 := hw₀
    have H : inverseInfinityChart G =ᶠ[𝓝 w] fun w => (G w⁻¹)⁻¹ := by
      filter_upwards [isOpen_ne.mem_nhds hwne] with z hz
      exact if_neg hz
    have di := ((hd _ hw).comp w (differentiableAt_id.inv hwne)).inv (hne _ hw)
    exact di.congr_of_eventuallyEq H
  have h0 := (inverseInfinityChart_hasDerivAt hG).differentiableAt
  have H : ∀ᶠ w : ℂ in 𝓝 0, DifferentiableAt ℂ (inverseInfinityChart G) w := by
    rw [← nhdsNE_sup_pure]
    exact eventually_sup.mpr ⟨hAll, by simpa using h0⟩
  exact analyticAt_iff_eventually_differentiableAt.mpr H

end
end Lemniscate22
#print axioms Lemniscate22.inverseInfinityChart_analyticAt
