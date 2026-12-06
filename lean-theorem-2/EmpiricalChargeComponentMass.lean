import SignedCircleActualEnergy
import PolynomialUnitChargeMass
open scoped BigOperators Polynomial
namespace Lemniscate22
open Set Complex Real Polynomial Finset
noncomputable section

def empiricalCenterCount {ι : Type*} [Fintype ι] (a : ι → ℂ) (U : Set ℂ) : ℕ :=
  by classical exact (Finset.univ.filter fun i => a i ∈ U).card

theorem empiricalCenterCount_of_factor {Q : ℂ[X]} {ι : Type*} [Fintype ι]
    (a : ι → ℂ) (hQ : Q=∏ i,(X-C (a i))) (U : Set ℂ) :
    letI : DecidablePred (· ∈ U) := Classical.decPred _
    empiricalCenterCount a U = (Q.roots.filter (· ∈ U)).card := by
  classical
  have hne : (∏ i,(X-C (a i))) ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr fun i hi => X_sub_C_ne_zero _
  rw [hQ,roots_prod _ _ hne]
  simp only [roots_X_sub_C,Multiset.bind_singleton,Multiset.filter_map,Multiset.card_map,
    empiricalCenterCount,Finset.filter_val,Finset.card]
  congr 1

private theorem empirical_sum_ite_const {τ : Type*} [Fintype τ]
    (f : τ → ℂ) (U : Set ℂ) (c : ℝ) :
    letI : DecidablePred (· ∈ U) := Classical.decPred _
    (∑ i, if f i ∈ U then c else 0) = (empiricalCenterCount f U : ℝ)*c := by
  classical
  have h : (∑ i, if f i ∈ U then c else 0) =
      ∑ i ∈ (Finset.univ.filter fun i => f i ∈ U), c := by
    exact (Finset.sum_filter (s := Finset.univ) (p := fun i => f i ∈ U) (f := fun _ => c)).symm
  rw [h]
  simp only [empiricalCenterCount,Finset.sum_const,nsmul_eq_mul]

theorem empirical_mass_fin {ι κ : Type*} [Fintype ι] [Fintype κ]
    (a : ι → ℂ) (b : κ → ℂ) (U : Set ℂ) :
    letI : DecidablePred (· ∈ U) := Classical.decPred _
    (∑ i, if Sum.elim a b i ∈ U then empiricalChargeWeights ι κ i else 0) =
      (empiricalCenterCount a U : ℝ)/(Fintype.card ι:ℝ) -
      (empiricalCenterCount b U : ℝ)/(Fintype.card κ:ℝ) := by
  classical
  rw [Fintype.sum_sum_type]
  change (∑ i, if a i ∈ U then (Fintype.card ι : ℝ)⁻¹ else 0) +
    (∑ j, if b j ∈ U then -(Fintype.card κ : ℝ)⁻¹ else 0) = _
  rw [empirical_sum_ite_const a U _,empirical_sum_ite_const b U _]
  simp only [div_eq_mul_inv]
  ring

/-- The reference population places mass equal to the root proportion of P
in each sublevel component above level one. -/
theorem empirical_reference_mass {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {ρ : ℝ} (hρ : 1<ρ) {k : ℕ} (hk : 0<k) (x : ℂ)
    (b : Fin (P.natDegree*k) → ℂ)
    (hb : polynomialUnitCharge P k = ∏ j, (X-C (b j))) :
    let U := connectedComponentIn {z : ℂ | ‖P.eval z‖<ρ} x
    (empiricalCenterCount b U:ℝ)/(P.natDegree*k:ℕ) =
      (rootCountIn P U 0:ℝ)/P.natDegree := by
  classical
  intro U
  rw [empiricalCenterCount_of_factor b hb U,
    polynomialUnitCharge_component_root_count hm hd hρ hk x]
  push_cast
  have hk' : (k:ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  have hD' : (P.natDegree:ℝ) ≠ 0 := by exact_mod_cast hd.ne'
  field_simp
  <;> ring

end
end Lemniscate22
#print axioms Lemniscate22.empirical_reference_mass
#print axioms Lemniscate22.empirical_mass_fin
