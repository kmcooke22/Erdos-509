import PolynomialGreenAreaDerivative
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

namespace Lemniscate22
open Set Filter Complex Polynomial MeasureTheory
open scoped Topology Polynomial
noncomputable section

theorem green_angular_integral_sq_le {f : ℝ→ℝ} (hf : Continuous f) :
    (∫ x in Ioc (-Real.pi) Real.pi, f x)^2 ≤
      (2*Real.pi) * (∫ x in Ioc (-Real.pi) Real.pi, f x ^ 2) := by
  let s := Ioc (-Real.pi) Real.pi
  let L := 2*Real.pi
  let i := ∫ x in s, f x
  let j := ∫ x in s, f x ^ 2
  have Lp : 0<L := by positivity
  have cV : volume.real s = L := by
    change (volume s).toReal = L
    rw [Real.volume_Ioc, ENNReal.toReal_ofReal (by linarith [Real.pi_pos])]
    unfold L
    ring
  have intF : IntegrableOn f s :=
    (hf.continuousOn.integrableOn_compact isCompact_Icc).mono_set Ioc_subset_Icc_self
  have intQ : IntegrableOn (fun x => f x^2) s :=
    ((hf.pow 2).continuousOn.integrableOn_compact isCompact_Icc).mono_set Ioc_subset_Icc_self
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

theorem green_angular_finset_integral_sq_le {ι : Type*} (S : Finset ι)
    (f : ι→ℝ→ℝ) (hf : ∀ i, Continuous (f i)) :
    (∑ i ∈ S, ∫ x in Ioc (-Real.pi) Real.pi, f i x)^2 ≤
      ((S.card : ℝ)*(2*Real.pi)) * (∑ i ∈ S, ∫ x in Ioc (-Real.pi) Real.pi, f i x ^ 2) := by
  let v i := ∫ x in Ioc (-Real.pi) Real.pi, f i x
  let w i := ∫ x in Ioc (-Real.pi) Real.pi, f i x ^ 2
  have A := Finset.sum_mul_sq_le_sq_mul_sq S (fun _ => (1 : ℝ)) v
  simp only [one_mul,one_pow, Finset.sum_const, nsmul_eq_mul,mul_one] at A
  have B : (∑ i ∈ S,v i^2) ≤ (2*Real.pi) * ∑ i ∈ S,w i := by
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun i _ => green_angular_integral_sq_le (hf i))
  calc
    _ ≤ (S.card : ℝ) * (∑ i ∈ S,v i^2) := A
    _ ≤ (S.card : ℝ) * ((2*Real.pi) * ∑ i ∈ S,w i) := mul_le_mul_of_nonneg_left B (by positivity)
    _ = _ := by change _ = ((S.card : ℝ)*(2*Real.pi)) * (∑ i ∈ S,w i); ring

end
end Lemniscate22
#print axioms Lemniscate22.green_angular_finset_integral_sq_le
