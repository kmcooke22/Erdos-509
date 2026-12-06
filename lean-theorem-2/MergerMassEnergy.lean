import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

namespace Lemniscate22
open Set MeasureTheory
open scoped BigOperators

/-- The exact algebraic flux bound after aggregating the two sides. -/
theorem merger_two_side_mass_energy {ι : Type*} [DecidableEq ι] (A B : Finset ι) (m σ : ι → ℝ)
    {M : ℝ} (hM : 0<M) (hpos : ∀ i ∈ A ∪ B, 0<m i)
    (hA : ∑ i ∈ A, m i = M) (hB : ∑ i ∈ B, m i = 1-M)
    (hσA : ∑ i ∈ A, σ i = 1) (hσB : ∀ i ∈ B, σ i = 0) :
    (1-M)/M ≤ (∑ i ∈ A, (σ i-m i)^2/m i) + ∑ i ∈ B, (σ i-m i)^2/m i := by
  classical
  have HA := Finset.sq_sum_div_le_sum_sq_div A (fun i => σ i - m i)
    (g := m) (fun i hi => hpos i (Finset.mem_union_left _ hi))
  rw [Finset.sum_sub_distrib,hA,hσA] at HA
  have HB : (∑ i ∈ B, (σ i-m i)^2/m i) = 1-M := by
    rw [← hB]
    apply Finset.sum_congr rfl
    intro i hi
    rw [hσB i hi,zero_sub,neg_sq,pow_two,mul_div_cancel_right₀ _
      (hpos i (Finset.mem_union_right _ hi)).ne']
  rw [HB]
  have E : (1-M)/M = (1-M)^2/M + (1-M) := by field_simp <;> ring
  linarith only [HA,E]

/-- Conveyor from a per-height bound to the desired capacity estimate.
The geometric inputs are isolated as an integrated signed-energy bound. -/
theorem side_capacity_of_energy_band {M t cap : ℝ}
    (ht : 0 ≤ t) (hc : 0 < cap) {E : ℝ → ℝ}
    (hi : IntervalIntegrable E volume 0 t)
    (hband : ∀ s ∈ Icc (0:ℝ) t, (1-M)/M ≤ E s)
    (henergy : (∫ s in (0:ℝ)..t, E s) ≤ -Real.log cap) :
    cap ≤ Real.exp (-t*(1-M)/M) := by
  have H := intervalIntegral.integral_mono_on ht
    (intervalIntegrable_const (c := (1-M)/M)) hi hband
  rw [intervalIntegral.integral_const,sub_zero,smul_eq_mul] at H
  have Z : Real.log cap ≤ -t*(1-M)/M := by
    calc
      _ ≤ -(t*((1-M)/M)) := by linarith only [H,henergy]
      _ = _ := by ring
  exact (Real.log_le_iff_le_exp hc).mp Z

end Lemniscate22
#print axioms Lemniscate22.merger_two_side_mass_energy
#print axioms Lemniscate22.side_capacity_of_energy_band
