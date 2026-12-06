import CircleFieldIntegrable
open scoped ComplexConjugate BigOperators
namespace Lemniscate22
open Complex Real Set MeasureTheory Metric
noncomputable section

theorem circle_charge_pairing_integrable {ι : Type*} (s : Finset ι) (a : ι → ℂ)
    (q : ι → ℝ) (b : ℂ) {r : ℝ} (hr : 0<r) (hq : ∑ i ∈ s, q i = 0) :
    Integrable (fun z : ℂ => chargeDot (signedCircleField s a q r z) (circleChargeField b r z)) := by
  let A : ℝ := ∑ i ∈ s, ‖a i‖
  let S : ℝ := 2*(A+‖b‖+r)
  let E : ℝ := ∑ i ∈ s, 2*|q i| * ‖a i‖
  have hA : 0 ≤ A := Finset.sum_nonneg fun _ _ => norm_nonneg _
  have hE : 0 ≤ E := Finset.sum_nonneg fun _ _ => by positivity
  have hS : 0 < S := by dsimp [S]; positivity
  have hmeas : Measurable (fun z : ℂ =>
      chargeDot (signedCircleField s a q r z) (circleChargeField b r z)) := by
    have h₁ := measurable_signedCircleField s a q r
    have h₂ := measurable_circleChargeField b r
    unfold chargeDot
    exact ((continuous_re.measurable.comp h₁).mul (continuous_re.measurable.comp h₂)).add
      ((continuous_im.measurable.comp h₁).mul (continuous_im.measurable.comp h₂))
  refine complex_integrable_of_inverse_cube hmeas hS
    (D := (∑ i ∈ s, |q i| * r⁻¹)*r⁻¹) (E := 2*E) ?_ ?_
  · intro z
    refine (chargeDot_abs_le _ _).trans ?_
    exact mul_le_mul (norm_signedCircleField_bound s a q hr z) (norm_circleChargeField_le _ _ hr)
      (norm_nonneg _) (Finset.sum_nonneg fun i hi => by positivity)
  · intro z hz
    have hzpos : 0<‖z‖ := hS.trans hz
    have hdist (c : ℂ) : ‖z‖ ≤ ‖z-c‖+‖c‖ := by
      simpa only [sub_add_cancel] using norm_add_le (z-c) c
    have hb₁ : ‖z‖/2 ≤ ‖z-b‖ := by
      dsimp [S] at hz
      linarith only [hz, hA, hr, hdist b]
    have hb₂ : r < ‖z-b‖ := by
      dsimp [S] at hz
      linarith only [hz, hA, hr, norm_nonneg b, hdist b]
    have ha (i : ι) (hi : i∈s) : ‖a i‖ ≤ A :=
      Finset.single_le_sum (fun _ _ => norm_nonneg _) hi
    have ht := signedCircleField_tail s a q (norm_pos_iff.mp hzpos) hq
      (fun i hi => by dsimp [S] at hz; linarith only [hz, ha i hi, norm_nonneg b, hr])
      (r := r)
      (fun i hi => by
        dsimp [S] at hz
        linarith only [hz, ha i hi, hA, norm_nonneg b, hr, hdist (a i)])
    have hb : ‖circleChargeField b r z‖ ≤ 2/‖z‖ := by
      rw [circleChargeField,if_pos hb₂,norm_inv,norm_conj]
      calc
        _ ≤ (‖z‖/2)⁻¹ := inv_anti₀ (by positivity) hb₁
        _ = _ := by field_simp [hzpos.ne']
    calc
      _ ≤ ‖signedCircleField s a q r z‖ * ‖circleChargeField b r z‖ := chargeDot_abs_le _ _
      _ ≤ (E/‖z‖^2)*(2/‖z‖) := mul_le_mul ht hb (norm_nonneg _) (by positivity)
      _ = _ := by field_simp [hzpos.ne']
end
end Lemniscate22
#print axioms Lemniscate22.circle_charge_pairing_integrable
