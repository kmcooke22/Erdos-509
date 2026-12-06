import ExteriorConnectedChain
import Mathlib.Topology.Bornology.BoundedOperation
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.Normed.Field.Lemmas
open scoped Topology
namespace Lemniscate22
open Set Complex Metric Filter Bornology Relation
noncomputable section

/-- A normalized exterior logarithm of a ratio of linear root factors,
constructed by telescoping principal logs along a connected short chain. -/
theorem exists_exterior_relative_log {K Ω : Set ℂ} (hK : IsPreconnected K)
    {δ : ℝ} (hδ : 0<δ) (hΩ : ∀ z∈Ω, ∀ c∈K, δ ≤ ‖z-c‖) (a b : K) :
    ∃ L : ℂ → ℂ, (∀ z∈Ω, DifferentiableAt ℂ L z) ∧
      (∀ z∈Ω, Complex.exp (L z) = (z-(b:ℂ))/(z-(a:ℂ))) ∧
      Tendsto L (cobounded ℂ) (𝓝 0) := by
  have hchain := connected_short_chain hK hδ a b
  induction hchain with
  | refl =>
    refine ⟨fun _ => 0,fun z hz => differentiableAt_const _,?_,tendsto_const_nhds⟩
    intro z hz
    rw [Complex.exp_zero,div_self]
    exact norm_pos_iff.mp (hδ.trans_le (hΩ z hz a a.property))
  | @tail c b hch hstep ih =>
    obtain ⟨L,hLd,hLe,hLt⟩ := ih
    let G (z : ℂ) := 1+((c:ℂ)-(b:ℂ))*(z-(c:ℂ))⁻¹
    have hn (z : ℂ) (hz : z∈Ω) (p : K) : z-(p:ℂ) ≠ 0 :=
      norm_pos_iff.mp (hδ.trans_le (hΩ z hz p p.property))
    have hGn (z : ℂ) (hz : z∈Ω) : G z ∈ slitPlane := by
      apply mem_slitPlane_of_norm_lt_one
      rw [norm_mul,norm_inv,← div_eq_mul_inv,div_lt_one (norm_pos_iff.mpr (hn z hz c))]
      apply lt_of_lt_of_le _ (hΩ z hz c c.property)
      simpa only [Subtype.dist_eq,dist_eq_norm] using hstep
    have hGd (z : ℂ) (hz : z∈Ω) : DifferentiableAt ℂ G z := by
      exact (differentiableAt_const (1:ℂ)).add
        ((differentiableAt_const _).mul ((differentiableAt_id.sub_const (c:ℂ)).inv (hn z hz c)))
    have hGt : Tendsto G (cobounded ℂ) (𝓝 1) := by
      have H := ((tendsto_inv₀_cobounded (α := ℂ)).comp
        (tendsto_sub_const_cobounded (c:ℂ))).const_mul ((c:ℂ)-(b:ℂ))
      simpa [G] using H.const_add (1:ℂ)
    have hGtLog : Tendsto (fun z => Complex.log (G z)) (cobounded ℂ) (𝓝 0) := by
      have H := ((Complex.differentiableAt_log (show (1:ℂ) ∈ slitPlane by simp)).continuousAt).tendsto.comp hGt
      change Tendsto (fun z => Complex.log (G z)) (cobounded ℂ) (𝓝 (Complex.log 1)) at H
      rwa [Complex.log_one] at H
    refine ⟨fun z => L z + Complex.log (G z), ?_,?_,?_⟩
    · intro z hz
      exact (hLd z hz).add ((Complex.differentiableAt_log (hGn z hz)).comp z (hGd z hz))
    · intro z hz
      rw [Complex.exp_add,hLe z hz,Complex.exp_log (slitPlane_ne_zero (hGn z hz))]
      dsimp [G]
      field_simp [hn z hz a,hn z hz c]
      ring
    · simpa only [add_zero] using hLt.add hGtLog

end
end Lemniscate22
#print axioms Lemniscate22.exists_exterior_relative_log
