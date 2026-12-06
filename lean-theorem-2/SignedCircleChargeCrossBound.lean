import PolynomialCircleChargeCross
import PolynomialLevelAreaContinuity
import Mathlib.Topology.MetricSpace.Thickening

namespace Lemniscate22
open Set Complex Polynomial Finset Metric Real MeasureTheory
open scoped Polynomial

/-- Fixed small circles around the unit sublevel and circles around
their points uniformly stay below an arbitrarily small higher level. -/
theorem exists_circle_charge_cross_radius (P : ℂ[X]) (hd : 0<P.natDegree)
    {δ : ℝ} (hδ : 0<δ) :
    ∃ r : ℝ, 0<r ∧ ∀ d, 0<d → d≤r →
      ∀ a, ‖P.eval a‖ ≤ 1 → ∀ w ∈ sphere a |d|, ∀ z ∈ sphere w |d|,
        ‖P.eval z‖ ≤ Real.exp δ := by
  let K := {z : ℂ | ‖P.eval z‖ ≤ 1}
  let U := {z : ℂ | ‖P.eval z‖ < Real.exp δ}
  have hK : IsCompact K := isCompact_polynomial_norm_sublevel P hd 1
  have hU : IsOpen U := isOpen_lt P.continuous.norm continuous_const
  have hdK : K ⊆ U := fun _ h => (show ‖P.eval _‖ ≤ 1 from h).trans_lt (Real.one_lt_exp_iff.mpr hδ)
  obtain ⟨ε,hε,H⟩ := hK.exists_cthickening_subset_open hU hdK
  refine ⟨ε/2,by positivity,?_⟩
  intro d hd' hdR a ha w hw z hz
  have hw' := mem_sphere.mp hw
  have hz' := mem_sphere.mp hz
  rw [abs_of_pos hd'] at hw' hz'
  have ht : dist z a ≤ ε := by linarith [dist_triangle z w a]
  exact (show ‖P.eval z‖ < Real.exp δ from H
    (mem_cthickening_of_dist_le z a ε K ha ht)).le

/-- The cross interaction of the two regularized empirical measures,
with no separation requirement among the individual root centers. -/
theorem average_circleCharge_cross_le {ι κ : Type*} [Fintype ι] [Fintype κ]
    [Nonempty ι] [Nonempty κ] (a : ι → ℂ) (b : κ → ℂ)
    {P : ℂ[X]} {k : ℕ}
    (hQ : polynomialUnitCharge P k = ∏ j, (X-C (b j))) {r δ : ℝ}
    (hr : 0<r) (hδ : 0≤δ)
    (h : ∀ i, ∀ w ∈ sphere (a i) |r|, ∀ z ∈ sphere w |r|, ‖P.eval z‖ ≤ Real.exp δ) :
    (∑ i, ∑ j, circleChargeInteraction (a i) (b j) r) / ((Fintype.card ι:ℝ)*(Fintype.card κ:ℝ))
      ≤ (Real.log 2+(k:ℝ)*δ)/(Fintype.card κ:ℝ) := by
  have H i : (∑ j, circleChargeInteraction (a i) (b j) r) ≤ Real.log 2+(k:ℝ)*δ := by
    have hI : ∀ j ∈ (Finset.univ : Finset κ),
        CircleIntegrable (circleChargeLogPotential (b j) r) (a i) r := fun j _ =>
      (continuous_circleChargeLogPotential (b j) hr).continuousOn.circleIntegrable hr.le
    unfold circleChargeInteraction
    rw [← circleAverage_fun_sum hI]
    apply circleAverage_mono_on_of_le_circle
    · exact (continuous_finsetSum _ (fun j _ => continuous_circleChargeLogPotential (b j) hr)).continuousOn.circleIntegrable hr.le
    · intro w hw
      exact sum_unitCharge_circle_potential_le b hQ w hr hδ (h i w hw)
  have Hsum := Finset.sum_le_sum (s := (univ : Finset ι)) (fun i _ => H i)
  rw [Finset.sum_const,Finset.card_univ,nsmul_eq_mul] at Hsum
  have hi : (0:ℝ)<Fintype.card ι := by exact_mod_cast Fintype.card_pos
  have hj : (0:ℝ)<Fintype.card κ := by exact_mod_cast Fintype.card_pos
  calc
    _ ≤ (Fintype.card ι:ℝ)*(Real.log 2+(k:ℝ)*δ)/((Fintype.card ι:ℝ)*(Fintype.card κ:ℝ)) :=
      div_le_div_of_nonneg_right Hsum (mul_nonneg hi.le hj.le)
    _ = _ := by field_simp [hi.ne',hj.ne']

end Lemniscate22
#print axioms Lemniscate22.average_circleCharge_cross_le
