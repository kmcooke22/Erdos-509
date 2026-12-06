import CircleChargePolarBand
import CircleFieldPairingIntegrable
open scoped ComplexConjugate BigOperators
namespace Lemniscate22
open Complex Real Set MeasureTheory Metric Filter
noncomputable section

theorem circleMap_eq_chargeUnit (b : ℂ) (R θ : ℝ) :
    circleMap b R θ = b + (R : ℂ)*chargeUnit θ := by
  simp [circleMap,chargeUnit,Complex.exp_mul_I]

theorem angle_integral_chargeUnit (U : ℂ → ℝ) (b : ℂ) (R : ℝ) :
    (∫ θ in Ioo (-π) π, U (b + (R : ℂ)*chargeUnit θ)) =
      (2*π)*circleAverage U b R := by
  simp_rw [← circleMap_eq_chargeUnit]
  rw [setIntegral_congr_set Ioo_ae_eq_Ioc]
  have hp : -(π : ℝ) ≤ π := by linarith [Real.pi_pos]
  rw [← intervalIntegral.integral_of_le hp, circleAverage_eq_integral_add (-(π : ℝ))]
  rw [intervalIntegral.integral_comp_add_right (fun θ => U (circleMap b R θ))]
  rw [zero_add, show 2*π + -π = π by ring, smul_eq_mul, ← mul_assoc]
  rw [mul_inv_cancel₀ (by positivity),one_mul]

theorem signedCircle_polarBand_integrable {ι : Type*} (s : Finset ι) (a : ι → ℂ)
    (q : ι → ℝ) (b : ℂ) {r R : ℝ} (hr : 0<r) :
    IntegrableOn (fun p : ℝ × ℝ => p.1 *
      chargeDot (signedCircleField s a q r (b + (p.1 : ℂ)*chargeUnit p.2))
        (circleChargeField b r (b + (p.1 : ℂ)*chargeUnit p.2)))
      (Ioc r R ×ˢ Ioo (-π) π) := by
  let B : Set (ℝ × ℝ) := Ioc r R ×ˢ Ioo (-π) π
  have hB : MeasurableSet B := measurableSet_Ioc.prod measurableSet_Ioo
  letI : IsFiniteMeasure ((volume : Measure (ℝ × ℝ)).restrict B) := by
    constructor
    rw [Measure.restrict_apply_univ]
    have hcompact : IsCompact (Icc r R ×ˢ Icc (-π) π) := isCompact_Icc.prod isCompact_Icc
    refine lt_of_le_of_lt (measure_mono ?_) (hcompact.measure_lt_top)
    exact Set.prod_mono Ioc_subset_Icc_self Ioo_subset_Icc_self
  have hc : Continuous (fun p : ℝ × ℝ => b + (p.1 : ℂ)*chargeUnit p.2) := by
    unfold chargeUnit
    fun_prop
  have h₁ := (measurable_signedCircleField s a q r).comp hc.measurable
  have h₂ := (measurable_circleChargeField b r).comp hc.measurable
  have hm := measurable_fst.mul (((continuous_re.measurable.comp h₁).mul
    (continuous_re.measurable.comp h₂)).add
    ((continuous_im.measurable.comp h₁).mul (continuous_im.measurable.comp h₂)))
  refine ⟨hm.aestronglyMeasurable,HasFiniteIntegral.of_bounded
    (C := R * ((∑ i ∈ s, |q i| * r⁻¹)*r⁻¹)) ?_⟩
  rw [ae_restrict_iff' hB]
  filter_upwards with p hp
  have hp₀ : 0 < p.1 := hr.trans hp.1.1
  have hD : 0 ≤ (∑ i ∈ s, |q i| * r⁻¹)*r⁻¹ := by positivity
  change ‖p.1 * chargeDot _ _‖ ≤ _
  rw [norm_mul,Real.norm_eq_abs,abs_of_pos hp₀,Real.norm_eq_abs]
  refine mul_le_mul hp.1.2 ((chargeDot_abs_le _ _).trans ?_) (abs_nonneg _) (hp₀.le.trans hp.1.2)
  exact mul_le_mul (norm_signedCircleField_bound s a q hr _) (norm_circleChargeField_le _ _ hr)
    (norm_nonneg _) (Finset.sum_nonneg fun i hi => by positivity)

theorem signedCircle_polar_annulus {ι : Type*} (s : Finset ι) (a : ι → ℂ)
    (q : ι → ℝ) (b : ℂ) {r R : ℝ} (hr : 0<r) (hR : r ≤ R) :
    (∫ z in chargeBand r R,
      chargeDot (signedCircleField s a q r (b+z)) (circleChargeField b r (b+z))) =
       (2*π)*(circleAverage (signedCirclePotential s a q r) b R -
        circleAverage (signedCirclePotential s a q r) b r) := by
  rw [chargeBand_polar_integral _ hr (signedCircle_polarBand_integrable s a q b hr)]
  have he (θ : ℝ) :
      (∫ t in Ioc r R, t * chargeDot (signedCircleField s a q r (b + (t : ℂ)*chargeUnit θ))
        (circleChargeField b r (b + (t : ℂ)*chargeUnit θ))) =
        signedCirclePotential s a q r (b + (R : ℂ)*chargeUnit θ) -
        signedCirclePotential s a q r (b + (r : ℂ)*chargeUnit θ) := by
    let u := chargeUnit θ
    have hu := norm_chargeUnit θ
    have hu₀ : u ≠ 0 := norm_ne_zero_iff.mp (by change ‖chargeUnit θ‖ ≠ 0; rw [hu]; norm_num)
    rw [← signedCircle_line_ftc s a q b u hu₀ hr r R, intervalIntegral.integral_of_le hR]
    apply setIntegral_congr_fun measurableSet_Ioc
    intro t ht
    exact circleCharge_center_jacobian b u _ hu hr ht.1
  simp_rw [he]
  have H (ρ : ℝ) : Continuous (fun θ : ℝ =>
      signedCirclePotential s a q r (b + (ρ : ℂ)*chargeUnit θ)) := by
    apply (continuous_signedCirclePotential s a q hr).comp
    unfold chargeUnit
    fun_prop
  have HI (ρ : ℝ) : IntegrableOn (fun θ : ℝ =>
      signedCirclePotential s a q r (b + (ρ : ℂ)*chargeUnit θ)) (Ioo (-π) π) :=
    ((H ρ).continuousOn.integrableOn_compact isCompact_Icc).mono_set Ioo_subset_Icc_self
  rw [integral_sub (HI R) (HI r)]
  rw [angle_integral_chargeUnit, angle_integral_chargeUnit, mul_sub]
end
end Lemniscate22
#print axioms Lemniscate22.signedCircle_polar_annulus
