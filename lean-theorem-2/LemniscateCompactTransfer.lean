import LemniscateTheoremOne
import PaperLib.Analysis.Complex.LogarithmicCapacity.Basic

namespace Lemniscate22
open Set Complex Polynomial Metric Filter
open scoped Polynomial Topology

noncomputable section

def diskCoverContent (K : Set ℂ) : ℝ :=
  sInf {r : ℝ | CoveredAtCost K r}

theorem diskCoverContent_le_of_covered {K : Set ℂ} {r : ℝ}
    (h : CoveredAtCost K r) : diskCoverContent K ≤ r := by
  change sInf {x : ℝ | CoveredAtCost K x} ≤ r
  apply csInf_le (s := {x : ℝ | CoveredAtCost K x}) _ (show r ∈ {x : ℝ | CoveredAtCost K x} from h)
  refine ⟨0,?_⟩
  rintro t ⟨n,c,ρ,hn,hcov,hsum⟩
  exact (Finset.sum_nonneg (fun i _ => hn i)).trans hsum

theorem exists_monic_uniform_lt_of_capacity_lt {K : Set ℂ}
    (hK : IsCompact K) (hne : K.Nonempty) {b : ℝ}
    (hb : Complex.logCapacity K < b) :
    ∃ P : ℂ[X], P.Monic ∧ 0 < P.natDegree ∧
      ∀ z ∈ K, ‖P.eval z‖ < b^P.natDegree := by
  have ht := Complex.tendsto_chebyshevNumber_rpow_inv hK.isBounded
  obtain ⟨j,hj⟩ := (ht.eventually (gt_mem_nhds hb)).exists
  let n := j+1
  obtain ⟨P,hm,hP,hB⟩ := Complex.exists_monic_chebyshevPolynomial hK hne n
  refine ⟨P,hm,by omega,fun z hz => (hB z hz).trans_lt ?_⟩
  rw [hP]
  have H := pow_lt_pow_left₀ hj
    (Real.rpow_nonneg (Complex.chebyshevNumber_nonneg n K) _) (show n ≠ 0 by omega)
  rw [Real.rpow_inv_natCast_pow (Complex.chebyshevNumber_nonneg n K) (show n ≠ 0 by omega)] at H
  exact H

theorem coveredAtCost_scale_of_monic_cover {M b : ℝ}
    (hB : 0 < b) (hCov : ∀ P : ℂ[X], P.Monic → 0 < P.natDegree →
      CoveredAtCost (unitLemniscate P) M)
    {P : ℂ[X]} (hP : P.Monic) (hn : 0<P.natDegree) :
    CoveredAtCost {z : ℂ | ‖P.eval z‖ ≤ b^P.natDegree} (M*b) := by
  let n := P.natDegree
  let v : ℂ := (b:ℂ)
  have hv : v ≠ 0 := Complex.ofReal_ne_zero.mpr hB.ne'
  let A : ℂ[X] := C v * X
  let Q : ℂ[X] := C (v^n)⁻¹ * P.comp A
  have hA : A.natDegree = 1 := natDegree_C_mul_X v hv
  have hQ : Q.Monic := by
    change (C (v^n)⁻¹ * P.comp A).leadingCoeff = 1
    rw [leadingCoeff_C_mul_of_isUnit (isUnit_iff_ne_zero.mpr (inv_ne_zero (pow_ne_zero _ hv))),
      leadingCoeff_comp (by rw [hA]; decide),hP.leadingCoeff,show A.leadingCoeff=v from
        leadingCoeff_C_mul_X v,one_mul,inv_mul_cancel₀ (pow_ne_zero _ hv)]
  have hQd : 0<Q.natDegree := by
    change 0<(C (v^n)⁻¹ * P.comp A).natDegree
    rw [natDegree_C_mul (inv_ne_zero (pow_ne_zero _ hv)),natDegree_comp,hA,mul_one]
    exact hn
  obtain ⟨k,c,r,hr,hSub,hSum⟩ := hCov Q hQ hQd
  refine ⟨k,(fun i => v*c i),(fun i => b*r i),(fun i => mul_nonneg hB.le (hr i)),?_,?_⟩
  · intro z hz
    have hz' : ‖P.eval z‖ ≤ b^n := hz
    have HW : (z/v) ∈ unitLemniscate Q := by
      change ‖Q.eval (z/v)‖ ≤ 1
      have E : Q.eval (z/v) = (v^n)⁻¹*P.eval z := by
        change (C (v^n)⁻¹ * P.comp (C v * X)).eval (z/v) = _
        rw [eval_mul,eval_C,eval_comp,eval_mul,eval_C,eval_X,
          ← mul_div_assoc, mul_div_cancel_left₀ z hv]
      have hvb : ‖v‖=b := Complex.norm_real _ ▸ Real.norm_of_nonneg hB.le
      rw [E,norm_mul,norm_inv,norm_pow,hvb]
      exact (mul_le_mul_of_nonneg_left hz' (inv_nonneg.mpr (pow_nonneg hB.le n))).trans_eq
        (inv_mul_cancel₀ (pow_ne_zero _ hB.ne'))
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hSub HW)
    refine mem_iUnion.mpr ⟨i,?_⟩
    have E : z-v*c i = v*(z/v-c i) := by rw [mul_sub,← mul_div_assoc,mul_div_cancel_left₀ z hv]
    rw [mem_closedBall,dist_eq_norm,E,norm_mul,show ‖v‖=b by simpa [v,Complex.norm_real] using abs_of_pos hB]
    exact mul_le_mul_of_nonneg_left (by simpa [mem_closedBall,dist_eq_norm] using hi) hB.le
  · rw [← Finset.mul_sum,mul_comm M b]
    exact mul_le_mul_of_nonneg_left hSum hB.le

theorem compact_diskCoverContent_le_capacity_of_monic_cover {M : ℝ}
    (hM : 0<M) (hCov : ∀ P : ℂ[X], P.Monic → 0 < P.natDegree →
      CoveredAtCost (unitLemniscate P) M) {K : Set ℂ} (hK : IsCompact K) :
    diskCoverContent K ≤ M*Complex.logCapacity K := by
  rcases eq_empty_or_nonempty K with rfl|hne
  · rw [Complex.logCapacity_empty,mul_zero]
    exact diskCoverContent_le_of_covered ⟨0,(fun i => i.elim0),(fun i => i.elim0),
      (fun i => i.elim0),empty_subset _,by simp⟩
  apply le_of_forall_gt
  intro R hR
  let S := (M*Complex.logCapacity K+R)/2
  have hS₀ : M*Complex.logCapacity K < S := by dsimp [S]; linarith
  have hS₁ : S < R := by dsimp [S]; linarith
  let b := S/M
  have hb : Complex.logCapacity K < b := (lt_div_iff₀ hM).mpr (by simpa [mul_comm] using hS₀)
  have hbp : 0 < b := (Complex.logCapacity_nonneg _).trans_lt hb
  obtain ⟨P,hm,hn,hP⟩ := exists_monic_uniform_lt_of_capacity_lt hK hne hb
  obtain ⟨k,c,r,hr,hcov,hsum⟩ := coveredAtCost_scale_of_monic_cover hbp hCov hm hn
  have hSub : K ⊆ ⋃ i, closedBall (c i) (r i) := fun z hz =>
    hcov (show ‖P.eval z‖ ≤ b^P.natDegree from (hP z hz).le)
  have hc := diskCoverContent_le_of_covered ⟨k,c,r,hr,hSub,hsum⟩
  have E : M*b=S := by dsimp [b]; field_simp
  exact (E ▸ hc).trans_lt hS₁

/-- Theorem 1(b): all compact planar sets, with the exact product. -/
theorem theorem1b_exact_product {K : Set ℂ} (hK : IsCompact K) :
    diskCoverContent K ≤ (∏' m : ℕ, statedLensConstantFactor m)*Complex.logCapacity K := by
  apply compact_diskCoverContent_le_capacity_of_monic_cover _ theorem1a_exact_product hK
  rw [← lens_exact_stated_product]
  exact Real.exp_pos _

end
end Lemniscate22
#print axioms Lemniscate22.theorem1b_exact_product
