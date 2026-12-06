import PolynomialGreenAreaDerivative
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

namespace Lemniscate22
open Set Filter Complex Polynomial MeasureTheory
open scoped Topology Polynomial
noncomputable section

theorem green_angular_integral_sq_le_on {R : ℝ} (hR : 0<R) {f : ℝ→ℝ}
    (hf : ContinuousOn f (Icc 0 R)) :
    (∫ x in Ioc (0:ℝ) R, f x)^2 ≤ R * (∫ x in Ioc (0:ℝ) R, f x ^ 2) := by
  let s := Ioc (0:ℝ) R
  let L := R
  let i := ∫ x in s, f x
  let j := ∫ x in s, f x ^ 2
  have Lp : 0<L := hR
  have cV : volume.real s = L := by
    change (volume s).toReal = L
    rw [Real.volume_Ioc,sub_zero,ENNReal.toReal_ofReal hR.le]
  have intF : IntegrableOn f s :=
    (hf.integrableOn_compact isCompact_Icc).mono_set Ioc_subset_Icc_self
  have intQ : IntegrableOn (fun x => f x^2) s :=
    ((hf.pow 2).integrableOn_compact isCompact_Icc).mono_set Ioc_subset_Icc_self
  have Int (c : ℝ) : IntegrableOn (fun _ : ℝ => c) s :=
    integrableOn_const (by simp [s,Real.volume_Ioc])
  have Eq : (fun x => (L*f x - i)^2) = fun x => (L^2 * f x^2 - (2*L*i)*f x) + i^2 := by
    funext x
    ring
  have H : 0≤∫ x in s, (L*f x-i)^2 := integral_nonneg (fun _ => sq_nonneg _)
  let f₁ : ℝ → ℝ := fun x => L^2*f x^2
  let f₂ : ℝ → ℝ := fun x => (2*L*i)*f x
  let f₃ : ℝ → ℝ := fun _ => i^2
  have hf₁ : IntegrableOn f₁ s := intQ.const_mul _
  have hf₂ : IntegrableOn f₂ s := intF.const_mul _
  have hf₃ : IntegrableOn f₃ s := Int _
  rw [Eq] at H
  change (0 : ℝ)≤∫ x in s, ((f₁ - f₂) x + f₃ x) at H
  rw [integral_add (hf₁.sub hf₂) hf₃] at H
  change (0 : ℝ) ≤ (∫ x in s, f₁ x - f₂ x) + ∫ x in s, f₃ x at H
  rw [integral_sub hf₁ hf₂] at H
  dsimp only [f₁,f₂,f₃] at H
  rw [integral_const_mul, integral_const_mul, setIntegral_const, cV, smul_eq_mul] at H
  change 0≤L^2*j - (2*L*i)*i + L*i^2 at H
  have E : L^2*j - (2*L*i)*i + L*i^2 = L*(L*j-i^2) := by ring
  rw [E] at H
  change i^2≤L*j
  exact sub_nonneg.mp ((mul_nonneg_iff_of_pos_left Lp).mp H)


end
end Lemniscate22
#print axioms Lemniscate22.green_angular_integral_sq_le_on
