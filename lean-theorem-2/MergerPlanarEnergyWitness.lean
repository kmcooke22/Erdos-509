import SignedCircleActualEnergy
open scoped Polynomial
namespace Lemniscate22
open Set Complex Polynomial MeasureTheory
noncomputable section

/-- The approximating charges satisfy the actual normalized plane energy
bound, with centers in the side and the reference unit lemniscate. -/
theorem exists_merger_planar_energy_witness {P : ℂ[X]} (hm : P.Monic)
    (hd : 0<P.natDegree) (hreg : ∀ z, ‖P.eval z‖=1 → P.derivative.eval z ≠ 0)
    {K : Set ℂ} (hK : IsCompact K) (hKD : K ⊆ {z : ℂ | ‖P.eval z‖ ≤ 1})
    (hcap : 0<Complex.logCapacity K) {ε R : ℝ} (hε : 0<ε) (hR : 0<R) :
    ∃ (n k : ℕ) (a : Fin (n+1) → ℂ) (b : Fin (P.natDegree*k) → ℂ) (r : ℝ),
      0<n ∧ 0<k ∧ 0<r ∧ r≤R ∧ Function.Injective a ∧ Function.Injective b ∧
      (∀ i, a i ∈ K) ∧ (∀ j, ‖P.eval (b j)‖=1) ∧
      polynomialUnitCharge P k = ∏ j, (X-C (b j)) ∧
      (∫ z : ℂ, ‖empiricalSignedCircleField a b r z‖^2)/(2*Real.pi)
        ≤ -Real.log (Complex.logCapacity K)+ε := by
  obtain ⟨n,k,a,b,r,hn,hk,hr,hrR,ha,hb,haK,hbP,hfac,hE⟩ :=
    exists_signed_circle_charge_energy_near_cap hm hd hreg hK hKD hcap hε hR
  refine ⟨n,k,a,b,r,hn,hk,hr,hrR,ha,hb,haK,hbP,hfac,?_⟩
  letI : Nonempty (Fin (P.natDegree*k)) := ⟨⟨0,Nat.mul_pos hd hk⟩⟩
  rw [empirical_signed_circle_planar_energy a b hr]
  exact hE

end
end Lemniscate22
#print axioms Lemniscate22.exists_merger_planar_energy_witness
