import PolynomialRootMass
import PolynomialDiscreteCharge
open scoped Polynomial
namespace Lemniscate22
open Set Complex Real Polynomial Finset
noncomputable section

/-- A regular band's component contains one copy of its P-root mass for
each of the k targets of the reference population. This statement counts
with multiplicities and does not need simplicity of the reference roots. -/
theorem polynomialUnitCharge_component_root_count {P : ℂ[X]} (hm : P.Monic)
    (hd : 0<P.natDegree) {ρ : ℝ} (hρ : 1<ρ) {k : ℕ} (hk : 0<k) (x : ℂ) :
    let U := connectedComponentIn {z : ℂ | ‖P.eval z‖<ρ} x
    letI : DecidablePred (· ∈ U) := Classical.decPred _
    ((polynomialUnitCharge P k).roots.filter (· ∈ U)).card = k * rootCountIn P U 0 := by
  intro U
  classical
  let Q : ℂ[X] := X^k
  have hQm : Q.Monic := monic_X_pow k
  have hQd : Q.natDegree = k := natDegree_X_pow k
  obtain ⟨f,hf⟩ := polynomial_exists_root_tuple hQm (by rwa [hQd]) (1:ℂ)
  have hfac := polynomial_root_tuple_factor hQm (by rwa [hQd]) hf
  have hnorm (i : Fin Q.natDegree) : ‖f i‖ = 1 := by
    have H : (f i)^k = 1 := by
      have hd := polynomial_root_tuple_eval hfac i
      simpa [Q] using hd
    have H' := congrArg norm H
    rw [norm_pow,norm_one] at H'
    exact (pow_left_inj₀ (norm_nonneg _) zero_le_one hk.ne').mp (H'.trans (one_pow k).symm)
  have hProd : polynomialUnitCharge P k = ∏ i, (P-C (f i)) := by
    have H := congrArg (fun T : ℂ[X] => T.comp P) hfac
    simpa only [Q,polynomialUnitCharge,sub_comp,pow_comp,X_comp,one_comp,
      map_one,Polynomial.prod_comp,C_comp] using H
  have hne : ∏ i, (P-C (f i)) ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr fun i hi => (polynomial_sub_C_monic hm hd (f i)).ne_zero
  have hcount (i : Fin Q.natDegree) : rootCountIn P U (f i) = rootCountIn P U 0 :=
    polynomial_component_root_mass_const P hm hd (zero_lt_one.trans hρ) x
      (by rw [hnorm]; exact hρ)
  rw [hProd,roots_prod _ _ hne,Multiset.filter_bind,Multiset.card_bind]
  change (Finset.univ.val.map (fun i => rootCountIn P U (f i))).sum = _
  rw [Multiset.map_congr rfl (fun i hi => hcount i)]
  simp [Finset.card_univ,hQd,nsmul_eq_mul]

end
end Lemniscate22
#print axioms Lemniscate22.polynomialUnitCharge_component_root_count
