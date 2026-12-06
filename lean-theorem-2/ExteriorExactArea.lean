import Uniformization.Complex.AreaEval

namespace Lemniscate22
open Set Metric MeasureTheory Complex Filter
open scoped Topology
open Uniformization

/-- Exact regular-collar area, rather than just the nonnegative-energy
inequality in Grönwall's theorem. The winding integral is the indicator of
the bounded side, by the univalent exterior map's winding dichotomy. -/
theorem exterior_exact_collar_area {h : ℂ → ℂ} {b : ℕ → ℂ}
    (hh : AnalyticOnNhd ℂ h (ball 0 1))
    (hb : ∀ z ∈ ball (0 : ℂ) 1, HasSum (fun n => b n * z ^ n) (h z))
    (hinj : Set.InjOn (fun z => z⁻¹ + h z) (ball 0 1 \ {0}))
    {t : ℝ} (ht : 1 < t) {E : Set ℂ} (hE : IsCompact E)
    (hcomp : ∀ p : ℂ, p ∉ E ↔ ∃ w, t < ‖w‖ ∧ extMap h w = p) :
    (volume E).toReal =
      Real.pi * (t^2 - ∑' n : ℕ, (n:ℝ) * ‖b n‖^2 * ((t^2)⁻¹)^n) := by
  classical
  have htpos : 0 < t := zero_lt_one.trans ht
  have hgrow := extMap_grow_bound hb ht
  have hnum := extMap_num_bound hb ht
  have hGA : AnalyticOnNhd ℂ (extMap h) exteriorUnit := extMap_analyticOnNhd h hh
  have hsub : sphere (0 : ℂ) t ⊆ exteriorUnit := by
    intro w hw
    change 1 < ‖w‖
    rwa [mem_sphere_zero_iff_norm.mp hw]
  have hGcont : ContinuousOn (extMap h) (sphere (0:ℂ) t) := hGA.continuousOn.mono hsub
  obtain ⟨M,hM⟩ := (isCompact_sphere (0:ℂ) t).exists_bound_of_continuousOn hGcont
  obtain ⟨B,hB⟩ := hE.exists_bound_of_continuousOn (continuous_id.continuousOn : ContinuousOn (fun z : ℂ => z) E)
  let A := max M B + 1
  have hcover : E ⊆ ball 0 A := by
    intro z hz
    rw [mem_ball_zero_iff]
    exact (hB z hz).trans_lt (by dsimp [A]; linarith [le_max_right M B])
  have hcurve (θ : ℝ) : ‖extMap h (circleMap 0 t θ)‖ < A :=
    (hM _ (circleMap_mem_sphere 0 htpos.le θ)).trans_lt
      (by dsimp [A]; linarith [le_max_left M B])
  have H := integral_winding_eq_shoelace h hh ht hcurve
  have hs := shoelace_eval hh hb ht
  have hΓnull : volume (extMap h '' sphere (0 : ℂ) t) = 0 := by
    have hdiffC : DifferentiableOn ℂ (extMap h) (sphere (0 : ℂ) t) :=
      fun w hw => ((hGA w (hsub hw)).differentiableAt).differentiableWithinAt
    exact addHaar_image_eq_zero_of_differentiableOn_of_addHaar_eq_zero volume
      (hdiffC.restrictScalars ℝ) (Measure.addHaar_sphere volume 0 t)
  have hΓae : ∀ᵐ p : ℂ, p ∉ extMap h '' sphere (0 : ℂ) t := by
    rw [ae_iff]
    simpa only [not_not, ofPred_mem_eq] using hΓnull
  have hInd : (fun p => winding h t p) =ᵐ[volume.restrict (ball 0 A)] E.indicator (fun _ => (1:ℂ)) := by
    filter_upwards [ae_restrict_of_ae hΓae] with p hp
    by_cases hpE : p ∈ E
    · rw [indicator_of_mem hpE]
      apply winding_eq_one_of_no_preimage h hh ht hgrow hnum ht
      intro w hw he
      rcases hw.lt_or_eq with hlt | heq
      · exact ((hcomp p).mpr ⟨w,hlt,he⟩) hpE
      · exact hp ⟨w,mem_sphere_zero_iff_norm.mpr heq.symm,he⟩
    · rw [indicator_of_notMem hpE]
      obtain ⟨w,hwt,he⟩ := (hcomp p).mp hpE
      exact winding_eq_zero_of_preimage h hh hinj ht hgrow hnum ht he hwt
  rw [integral_congr_ae hInd,integral_indicator hE.measurableSet,
    Measure.restrict_restrict hE.measurableSet,inter_eq_left.mpr hcover,
    integral_const] at H
  rw [hs] at H
  simpa [MeasureTheory.measureReal_def, ← Complex.ofReal_pow] using congrArg Complex.re H

end Lemniscate22
#print axioms Lemniscate22.exterior_exact_collar_area
