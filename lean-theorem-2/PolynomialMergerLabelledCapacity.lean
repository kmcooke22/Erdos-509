import GreenMergerSideMassPositive
import PolynomialMergerInductiveSides
import PolynomialMergerOpenSide
open scoped Polynomial
namespace Lemniscate22
open Set Complex Real Polynomial
noncomputable section

/-- Exact capacity decay at the last merger: both actual sides have the
exponential capacity bounds required for the induction. -/
theorem polynomial_merger_capacity_decay_with_labelled_open_sides {P : ℂ[X]} (hm : P.Monic)
    (hd : 0<P.natDegree) (hreg : ∀ z, ‖P.eval z‖=1 → P.derivative.eval z ≠ 0)
    {T : ℝ} (hT : 0<T)
    (hcut : polynomialMergerConnectedHeights P P.natDegree = Ici T) :
    ∃ (K₁ K₂ : Set ℂ) (M : ℝ),
      IsCompact K₁ ∧ IsCompact K₂ ∧ K₁.Nonempty ∧ K₂.Nonempty ∧
      Disjoint K₁ K₂ ∧ K₁∪K₂ = polynomialClosedLogSublevel P P.natDegree 0 ∧
      0<M ∧ M≤1/2 ∧ 0<Complex.logCapacity K₁ ∧ 0<Complex.logCapacity K₂ ∧
      Complex.logCapacity K₁ ≤ Real.exp (-T*(1-M)/M) ∧
      Complex.logCapacity K₂ ≤ Real.exp (-T*M/(1-M)) ∧
      M = (rootCountIn P K₁ 0:ℝ)/P.natDegree ∧
      1-M = (rootCountIn P K₂ 0:ℝ)/P.natDegree ∧
      (∀ z ∈ polynomialOpenLogSublevel P P.natDegree T,
        Disjoint (connectedComponentIn (polynomialOpenLogSublevel P P.natDegree T) z) K₁ ∨
        Disjoint (connectedComponentIn (polynomialOpenLogSublevel P P.natDegree T) z) K₂) := by
  have hn : (0:ℝ)<P.natDegree := by exact_mod_cast hd
  obtain ⟨s,K₁,K₂,hs,hsT,hsreg,hk₁,hk₂,hne₁,hne₂,hdis,hcover,hsep⟩ :=
    polynomial_last_merger_has_separated_sides hd hn hT hcut
  have cover : K₁∪K₂ = {z : ℂ | ‖P.eval z‖≤1} := by
    simpa [polynomialClosedLogSublevel] using hcover
  have hρ : 1<Real.exp ((P.natDegree:ℝ)*s) := Real.one_lt_exp_iff.mpr (mul_pos hn hs)
  have H₁ := green_side_has_positive_root_mass_and_capacity hd hρ K₁ K₂ hk₁ hne₁ cover
    (hsep s hsT)
  have H₂ := green_side_has_positive_root_mass_and_capacity hd hρ K₂ K₁ hk₂ hne₂
    ((union_comm _ _).trans cover) (fun x hx => (hsep s hsT x hx).symm)
  let M : ℝ := (rootCountIn P K₁ 0:ℝ)/P.natDegree
  let N : ℝ := (rootCountIn P K₂ 0:ℝ)/P.natDegree
  have posM : 0<M := div_pos (by exact_mod_cast H₁.1) hn
  have posN : 0<N := div_pos (by exact_mod_cast H₂.1) hn
  have Hsum : M+N=1 := by
    dsimp [M,N]
    rw [← add_div,← Nat.cast_add,green_side_root_counts_sum hd K₁ K₂ hdis cover,
      div_self hn.ne']
  have CM : Complex.logCapacity K₁ ≤ Real.exp (-T*(1-M)/M) :=
    green_merger_side_capacity hm hd hreg hn rfl hT posM (by linarith) K₁ K₂ hk₁
      hdis cover H₁.2 (fun t ht => hsep t ht.2) rfl (by change N=1-M; linarith)
  have CN : Complex.logCapacity K₂ ≤ Real.exp (-T*(1-N)/N) :=
    green_merger_side_capacity hm hd hreg hn rfl hT posN (by linarith) K₂ K₁ hk₂
      hdis.symm ((union_comm _ _).trans cover) H₂.2
      (fun t ht x hx => (hsep t ht.2 x hx).symm) rfl (by change M=1-N; linarith)
  have hOpen := polynomial_open_merger_still_separated hn hsep
  by_cases h : M≤1/2
  · refine ⟨K₁,K₂,M,hk₁,hk₂,hne₁,hne₂,hdis,hcover,posM,h,H₁.2,H₂.2,CM,?_,rfl,by change 1-M=N; linarith,hOpen⟩
    rwa [show N=1-M by linarith,show 1-(1-M)=M by ring] at CN
  · refine ⟨K₂,K₁,N,hk₂,hk₁,hne₂,hne₁,hdis.symm,(union_comm _ _).trans hcover,
      posN,by linarith,H₂.2,H₁.2,CN,?_,rfl,by change 1-N=M; linarith,fun z hz => (hOpen z hz).symm⟩
    rwa [show M=1-N by linarith,show 1-(1-N)=N by ring] at CM

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_merger_capacity_decay_with_labelled_open_sides
