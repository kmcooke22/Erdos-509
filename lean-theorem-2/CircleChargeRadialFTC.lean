import CircleChargeRadialDerivative
import Mathlib.MeasureTheory.Integral.DivergenceTheorem
open scoped ComplexConjugate BigOperators
namespace Lemniscate22
open Complex Set MeasureTheory
noncomputable section

/-- Any nonconstant line meets a charge rim in at most two parameters. -/
theorem finite_line_charge_rim (a b u : ℂ) (hu : u ≠ 0) (r : ℝ) :
    {t : ℝ | ‖b + (t : ℂ)*u-a‖ = r}.Finite := by
  let c : ℂ := b-a
  let A : ℝ := normSq u
  let B : ℝ := 2 * (u.re*c.re + u.im*c.im)
  have hA : A ≠ 0 := (normSq_pos.mpr hu).ne'
  have qeq (t : ℝ) (h : ‖b + (t : ℂ)*u-a‖ = r) :
      A*t^2+B*t+normSq c = r^2 := by
    have H : normSq (b + (t : ℂ)*u-a) = r^2 := by rw [normSq_eq_norm_sq,h]
    have H' : normSq (c + (t : ℂ)*u) = r^2 := by
      rw [show c + (t : ℂ)*u = b + (t : ℂ)*u-a by dsimp [c]; ring]
      exact H
    rw [← H']
    dsimp [A,B]
    simp only [normSq_apply,add_re,add_im,mul_re,mul_im,ofReal_re,ofReal_im]
    ring
  by_cases h : ∃ t : ℝ, ‖b + (t : ℂ)*u-a‖ = r
  · obtain ⟨t₀, ht₀⟩ := h
    refine ((finite_singleton (- B/A-t₀)).insert t₀).subset ?_
    intro t ht
    have hdiff : (t-t₀)*(A*(t+t₀)+B) = 0 := by
      calc
        _ = (A*t^2+B*t+normSq c) - (A*t₀^2+B*t₀+normSq c) := by ring
        _ = 0 := by rw [qeq t ht,qeq t₀ ht₀,sub_self]
    rcases mul_eq_zero.mp hdiff with h₁ | h₂
    · exact Or.inl (sub_eq_zero.mp h₁)
    · right
      change t = -B/A-t₀
      apply (eq_sub_iff_add_eq).mpr
      apply (eq_div_iff hA).mpr
      linarith only [h₂]
  · have he : {t : ℝ | ‖b + (t : ℂ)*u-a‖ = r} = ∅ := by
      ext t
      exact iff_false_intro (fun ht => h ⟨t,ht⟩)
    rw [he]
    exact finite_empty

theorem circleCharge_line_ftc (a b u : ℂ) (hu : u ≠ 0) {r : ℝ} (hr : 0<r)
    (L R : ℝ) :
    (∫ t in L..R, (circleChargeField a r (b + (t : ℂ)*u)).re * u.re +
      (circleChargeField a r (b + (t : ℂ)*u)).im * u.im) =
      circleChargeLogPotential a r (b + (R : ℂ)*u) -
      circleChargeLogPotential a r (b + (L : ℂ)*u) := by
  refine MeasureTheory.integral_eq_of_hasDerivAt_off_countable
    (fun t : ℝ => circleChargeLogPotential a r (b + (t : ℂ)*u)) _
    (s := {t : ℝ | ‖b + (t : ℂ)*u-a‖ = r}) (finite_line_charge_rim a b u hu r).countable ?_ ?_ ?_
  · exact ((continuous_circleChargeLogPotential a hr).comp (by fun_prop)).continuousOn
  · intro t ht
    exact hasDerivAt_circleCharge_along_line a b u hr ht.2
  · have hmeas : Measurable (fun t : ℝ => circleChargeField a r (b + (t : ℂ)*u)) :=
      (measurable_circleChargeField a r).comp (by fun_prop)
    have hm := ((continuous_re.measurable.comp hmeas).mul_const u.re).add
      ((continuous_im.measurable.comp hmeas).mul_const u.im)
    refine IntervalIntegrable.mono_fun'
      (g := fun _ : ℝ => r⁻¹*(|u.re|+|u.im|)) (intervalIntegrable_const) hm.aestronglyMeasurable ?_
    filter_upwards with t
    rw [Real.norm_eq_abs]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul,abs_mul,mul_add]
    gcongr
    · exact (abs_re_le_norm _).trans (norm_circleChargeField_le _ _ hr)
    · exact (abs_im_le_norm _).trans (norm_circleChargeField_le _ _ hr)

end
end Lemniscate22
#print axioms Lemniscate22.finite_line_charge_rim
#print axioms Lemniscate22.circleCharge_line_ftc
