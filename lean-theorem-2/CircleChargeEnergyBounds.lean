import CircleChargeKernel
import FeketeEnergyBound
import PolynomialDiscreteCharge

namespace Lemniscate22
open Set Finset Real Complex

noncomputable section

def finiteCircleChargeEnergy {ι : Type*} [Fintype ι] (a : ι → ℂ) (r : ℝ) : ℝ :=
  -(∑ i, ∑ j, circleChargeInteraction (a i) (a j) r) / (Fintype.card ι:ℝ)^2

theorem log_fekete_total_eq_sum_log_differences {ι : Type*} [Fintype ι] [DecidableEq ι]
    (a : ι → ℂ) (hi : Function.Injective a) :
    Real.log (feketeTotal a) = ∑ i, ∑ j ∈ univ.erase i, Real.log ‖a i-a j‖ := by
  have h (i j : ι) (hj : j ∈ univ.erase i) : ‖a i-a j‖ ≠ 0 :=
    norm_ne_zero_iff.mpr (sub_ne_zero.mpr (hi.ne (Finset.mem_erase.mp hj).1.symm))
  rw [feketeTotal,Real.log_prod (fun i _ => by
    unfold feketeRow; exact Finset.prod_ne_zero_iff.mpr (h i))]
  exact Finset.sum_congr rfl (fun i _ => Real.log_prod (h i))

theorem finiteCircleChargeEnergy_le_pair_product {ι : Type*} [Fintype ι] [DecidableEq ι]
    (a : ι → ℂ) (hi : Function.Injective a) {r : ℝ} (hr : 0<r) :
    finiteCircleChargeEnergy a r ≤
      -((Fintype.card ι:ℝ)*Real.log r + Real.log (feketeTotal a)) / (Fintype.card ι:ℝ)^2 := by
  have h (i : ι) : Real.log r + (∑ j ∈ univ.erase i, Real.log ‖a i-a j‖) ≤
      ∑ j, circleChargeInteraction (a i) (a j) r := by
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i),circleChargeInteraction_self _ hr]
    exact add_le_add (le_refl _) (Finset.sum_le_sum (fun j hj =>
      log_norm_sub_le_circleChargeInteraction (hi.ne (Finset.mem_erase.mp hj).1.symm) hr))
  have H := Finset.sum_le_sum (s := (Finset.univ : Finset ι)) (fun i _ => h i)
  rw [Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,
    ← log_fekete_total_eq_sum_log_differences a hi] at H
  exact div_le_div_of_nonneg_right (neg_le_neg H) (sq_nonneg _)

theorem finiteCircleChargeEnergy_fekete_bound {n : ℕ} (hn : 0<n) {K : Set ℂ}
    (hK : IsCompact K) {a : Fin (n+1) → ℂ} (ha : ∀ i, a i ∈ K)
    (hinj : Function.Injective a) (hc : 0<Complex.logCapacity K)
    (hmax : ∀ c : Fin (n+1) → ℂ, (∀ i, c i ∈ K) → feketeTotal c ≤ feketeTotal a)
    {r : ℝ} (hr : 0<r) :
    finiteCircleChargeEnergy a r ≤
      -(Real.log r + n*Real.log (Complex.logCapacity K))/(n+1:ℝ) := by
  have E := capacity_pow_le_fekete_maximum hn hK ha hinj hmax
  have H := Real.log_le_log (pow_pos hc _) E
  rw [Real.log_pow] at H
  have Z := finiteCircleChargeEnergy_le_pair_product a hinj hr
  rw [Fintype.card_fin,Nat.cast_add,Nat.cast_one] at Z
  apply Z.trans
  have hp : (0:ℝ) < n+1 := by positivity
  have hM : (n:ℝ)*(n+1)*Real.log (Complex.logCapacity K) ≤ Real.log (feketeTotal a) := by
    exact_mod_cast H
  calc
    _ ≤ -((n+1:ℝ)*Real.log r+(n:ℝ)*(n+1)*Real.log (Complex.logCapacity K))/(n+1:ℝ)^2 :=
      div_le_div_of_nonneg_right (neg_le_neg (add_le_add (le_refl _) hM)) (sq_nonneg _)
    _ = _ := by field_simp [hp.ne'] <;> ring

end
end Lemniscate22
#print axioms Lemniscate22.finiteCircleChargeEnergy_fekete_bound
