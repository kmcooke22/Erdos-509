import SignedCircleGlobalEnergy
import SignedCircleChargeApproximation
import CircleChargeSymmetry
open scoped BigOperators
namespace Lemniscate22
open Complex Real MeasureTheory
noncomputable section

def empiricalChargeWeights (ι κ : Type*) [Fintype ι] [Fintype κ] : ι ⊕ κ → ℝ :=
  Sum.elim (fun _ => (Fintype.card ι : ℝ)⁻¹) (fun _ => -(Fintype.card κ : ℝ)⁻¹)

def empiricalSignedCircleField {ι κ : Type*} [Fintype ι] [Fintype κ]
    (a : ι → ℂ) (b : κ → ℂ) (r : ℝ) : ℂ → ℂ :=
  signedCircleField Finset.univ (Sum.elim a b) (empiricalChargeWeights ι κ) r

theorem empirical_charge_weights_zero (ι κ : Type*) [Fintype ι] [Fintype κ]
    [Nonempty ι] [Nonempty κ] :
    (∑ i, empiricalChargeWeights ι κ i) = 0 := by
  have hι : (Fintype.card ι : ℝ) ≠ 0 := by positivity
  have hκ : (Fintype.card κ : ℝ) ≠ 0 := by positivity
  rw [Fintype.sum_sum_type]
  simp [empiricalChargeWeights,Finset.sum_const,nsmul_eq_mul,hι,hκ]

private theorem const_double_sum {ι κ : Type*} [Fintype ι] [Fintype κ]
    (c : ℝ) (f : ι → κ → ℝ) :
    (∑ i, ∑ j, c * f i j) = c * ∑ i, ∑ j, f i j := by
  simp only [Finset.mul_sum]

theorem empirical_signed_circle_planar_energy {ι κ : Type*} [Fintype ι] [Fintype κ]
    [Nonempty ι] [Nonempty κ] (a : ι → ℂ) (b : κ → ℂ) {r : ℝ} (hr : 0<r) :
    (∫ z : ℂ, ‖empiricalSignedCircleField a b r z‖^2)/(2*π) =
      finiteSignedCircleEnergy a b r := by
  unfold empiricalSignedCircleField
  rw [signedCircle_planar_energy _ _ _ hr (empirical_charge_weights_zero ι κ)]
  have hπ : (2*π : ℝ) ≠ 0 := by positivity
  rw [mul_comm (-(2*π)),mul_div_assoc, neg_div,div_self hπ,mul_neg,mul_one]
  simp only [finiteSignedCircleEnergy,finiteCircleChargeEnergy,finiteCircleCross,empiricalChargeWeights]
  rw [Fintype.sum_sum_type]
  simp_rw [Fintype.sum_sum_type (α₁ := ι) (α₂ := κ),Sum.elim_inl,Sum.elim_inr,Finset.sum_add_distrib,
    const_double_sum]
  have hs : (∑ i, ∑ j, circleChargeInteraction (b i) (a j) r) =
      (∑ j, ∑ i, circleChargeInteraction (a j) (b i) r) := by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun j hj => Finset.sum_congr rfl fun i hi =>
      circleChargeInteraction_comm (b i) (a j) r
  rw [hs]
  ring
end
end Lemniscate22
#print axioms Lemniscate22.empirical_signed_circle_planar_energy
