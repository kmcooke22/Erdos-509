import PolynomialRootTuples
import FeketeReplacement

namespace Lemniscate22
open Set Complex Polynomial Finset
open scoped Polynomial

noncomputable section

/-- At a labelled root, the derivative is exactly the product of the
differences to the other labelled roots. -/
theorem norm_derivative_root_eq_fekete_row {ι : Type*} [Fintype ι] [DecidableEq ι]
    (a : ι → ℂ) (i : ι) {Q : ℂ[X]} (hQ : Q = ∏ j, (X-C (a j))) :
    ‖Q.derivative.eval (a i)‖ = feketeRow a i := by
  have hF : Q = (X-C (a i))*(∏ j ∈ Finset.univ.erase i, (X-C (a j))) := by
    simpa only [hQ] using (Finset.mul_prod_erase Finset.univ (fun j => X-C (a j)) (Finset.mem_univ i)).symm
  rw [hF,Polynomial.derivative_mul,eval_add,eval_mul,eval_mul,derivative_sub,derivative_X,
    derivative_C,sub_zero,eval_one,eval_sub,eval_X,eval_C,sub_self,
    one_mul,zero_mul,add_zero,eval_prod,norm_prod]
  simp [feketeRow,eval_sub,eval_X,eval_C]

/-- Ordered pair product of a root tuple equals the product of the
absolute derivatives, including the coincident-root case. -/
theorem fekete_total_eq_prod_norm_derivative_roots {ι : Type*} [Fintype ι] [DecidableEq ι]
    (a : ι → ℂ) {Q : ℂ[X]} (hQ : Q = ∏ j, (X-C (a j))) :
    feketeTotal a = ∏ i, ‖Q.derivative.eval (a i)‖ := by
  unfold feketeTotal
  exact Finset.prod_congr rfl (fun i _ => (norm_derivative_root_eq_fekete_row a i hQ).symm)

def polynomialUnitCharge (P : ℂ[X]) (k : ℕ) : ℂ[X] := P^k - 1

theorem polynomialUnitCharge_root_norm {P : ℂ[X]} {k : ℕ} (hk : k ≠ 0) {z : ℂ}
    (hz : (polynomialUnitCharge P k).IsRoot z) : ‖P.eval z‖ = 1 := by
  have E : (P.eval z)^k = 1 := by
    have H := hz.eq_zero
    rw [polynomialUnitCharge,eval_sub,eval_pow,eval_one,sub_eq_zero] at H
    exact H
  have H := congrArg norm E
  rw [norm_pow,norm_one] at H
  exact (pow_left_inj₀ (norm_nonneg _) zero_le_one hk).mp (H.trans (one_pow k).symm)

theorem polynomialUnitCharge_derivative_norm_at_root {P : ℂ[X]} {k : ℕ} (hk : k ≠ 0) {z : ℂ}
    (hz : (polynomialUnitCharge P k).IsRoot z) :
    ‖(polynomialUnitCharge P k).derivative.eval z‖ = (k:ℝ)*‖P.derivative.eval z‖ := by
  have H := polynomialUnitCharge_root_norm hk hz
  rw [polynomialUnitCharge,derivative_sub,derivative_one,sub_zero,derivative_pow]
  simp [eval_mul,eval_pow,norm_mul,norm_pow,H,mul_assoc,Complex.norm_natCast]

theorem polynomialUnitCharge_simple_roots_of_regular {P : ℂ[X]} {k : ℕ} (hk : k ≠ 0)
    (hreg : ∀ z, ‖P.eval z‖=1 → P.derivative.eval z ≠ 0) {z : ℂ}
    (hz : (polynomialUnitCharge P k).IsRoot z) :
    (polynomialUnitCharge P k).derivative.eval z ≠ 0 := by
  apply norm_pos_iff.mp
  rw [polynomialUnitCharge_derivative_norm_at_root hk hz]
  exact mul_pos (by exact_mod_cast Nat.pos_of_ne_zero hk)
    (norm_pos_iff.mpr (hreg z (polynomialUnitCharge_root_norm hk hz)))

end
end Lemniscate22
#print axioms Lemniscate22.fekete_total_eq_prod_norm_derivative_roots
#print axioms Lemniscate22.polynomialUnitCharge_simple_roots_of_regular
