import PolynomialRegularComponentMeasures
import LemniscateStatement

namespace Lemniscate22
open Set Metric Complex Polynomial
open scoped Polynomial BigOperators

/-- Rescaling a regular level to a monic unit lemniscate preserves degree,
regularity and the number of open components. -/
theorem polynomial_cover_normalization (P : ℂ[X]) (hm : P.Monic) (hd : 0<P.natDegree)
    {v : ℝ} (hv : 0<v) (hreg : v ∉ criticalNormValues P) :
    let c := v ^ ((P.natDegree:ℝ)⁻¹)
    ∃ Q : ℂ[X], Q.Monic ∧ Q.natDegree=P.natDegree ∧ (1:ℝ) ∉ criticalNormValues Q ∧
      (polynomialOpenComponents Q 1).ncard=(polynomialOpenComponents P v).ncard ∧
      ∀ B : ℝ, CoveredAtCost (unitLemniscate Q) B →
        CoveredAtCost {z : ℂ | ‖P.eval z‖≤v} (B*c) := by
  intro c
  have hc : 0<c := Real.rpow_pos_of_pos hv _
  have hcC : (c:ℂ)≠0 := Complex.ofReal_ne_zero.mpr hc.ne'
  have hcPow : c^P.natDegree = v := Real.rpow_inv_natCast_pow hv.le hd.ne'
  let A : ℂ[X] := C (c:ℂ)*X
  let Q : ℂ[X] := C (v:ℂ)⁻¹ * P.comp A
  have hAdeg : A.natDegree=1 := natDegree_C_mul_X _ hcC
  have hAc : A.leadingCoeff=(c:ℂ) := leadingCoeff_C_mul_X _
  have hvC : (v:ℂ)≠0 := Complex.ofReal_ne_zero.mpr hv.ne'
  have hcPowC : (c:ℂ)^P.natDegree = (v:ℂ) := by exact_mod_cast hcPow
  have hQm : Q.Monic := by
    change (C (v:ℂ)⁻¹ * P.comp A).leadingCoeff=1
    rw [leadingCoeff_C_mul_of_isUnit (isUnit_iff_ne_zero.mpr (inv_ne_zero hvC)),
      leadingCoeff_comp (by rw [hAdeg]; decide),hm.leadingCoeff,hAc,one_mul,hcPowC,
      inv_mul_cancel₀ hvC]
  have hQd : Q.natDegree = P.natDegree := by
    change (C (v:ℂ)⁻¹*P.comp A).natDegree=P.natDegree
    rw [natDegree_C_mul (inv_ne_zero hvC),natDegree_comp,hAdeg,mul_one]
  let g := Homeomorph.mulLeft₀ (c:ℂ) hcC
  have hg (w : ℂ) : g w = (c:ℂ)*w := rfl
  have hEval (w : ℂ) : Q.eval w = ((v:ℂ)⁻¹)*P.eval (g w) := by
    simp [Q,A,hg]
  have hNorm (w : ℂ) : ‖Q.eval w‖ = ‖P.eval (g w)‖/v := by
    rw [hEval,norm_mul,norm_inv,Complex.norm_of_nonneg hv.le,div_eq_mul_inv,mul_comm]
  have hDer (w : ℂ) : Q.derivative.eval w =
      (v:ℂ)⁻¹*((c:ℂ)*P.derivative.eval (g w)) := by
    simp only [Q, A, derivative_mul, derivative_C, derivative_comp, derivative_X,
      zero_mul, zero_add, mul_one, eval_mul, eval_C, eval_X, eval_comp, hg]
  have hregQ : (1:ℝ) ∉ criticalNormValues Q := by
    rintro ⟨w,hw,hvQ⟩
    apply hreg
    refine ⟨g w,?_,?_⟩
    · change Q.derivative.eval w = 0 at hw
      rw [hDer] at hw
      exact (mul_eq_zero.mp ((mul_eq_zero.mp hw).resolve_left (inv_ne_zero hvC))).resolve_left hcC
    · change ‖Q.eval w‖ = 1 at hvQ
      rw [hNorm, div_eq_iff hv.ne',one_mul] at hvQ
      exact hvQ
  let O := {w : ℂ | ‖Q.eval w‖<1}
  let S := {w : ℂ | ‖P.eval w‖<v}
  have hG (w : ℂ) : w ∈ O ↔ g w ∈ S := by
    change ‖Q.eval w‖<1 ↔ ‖P.eval (g w)‖<v
    rw [hNorm,div_lt_iff₀ hv,one_mul]
  have hGO : g '' O = S := by
    ext w
    constructor
    · rintro ⟨a,ha,rfl⟩
      exact (hG a).mp ha
    · intro hw
      exact ⟨g.symm w,(hG _).mpr (by simpa using hw),g.apply_symm_apply _⟩
  have hRoot (w : ℂ) : Q.IsRoot w ↔ P.IsRoot (g w) := by
    simp only [IsRoot,hEval]
    exact ⟨fun h => (mul_eq_zero.mp h).resolve_left (inv_ne_zero hvC),fun h => by rw [h,mul_zero]⟩
  have hC : (fun S : Set ℂ => g '' S) '' polynomialOpenComponents Q 1 =
      polynomialOpenComponents P v := by
    ext S'
    constructor
    · rintro ⟨U,⟨w,hw,rfl⟩,rfl⟩
      have hwO : w∈O := by change ‖Q.eval w‖<1; rw [hw.eq_zero,norm_zero]; norm_num
      change g '' connectedComponentIn O w ∈ polynomialOpenComponents P v
      rw [g.image_connectedComponentIn hwO,hGO]
      exact ⟨g w,(hRoot w).mp hw,rfl⟩
    · rintro ⟨w,hw,rfl⟩
      have hwR : Q.IsRoot (g.symm w) := (hRoot _).mpr (by simpa using hw)
      have hwO : g.symm w∈O := by
        change ‖Q.eval (g.symm w)‖<1
        rw [hwR.eq_zero,norm_zero]
        norm_num
      refine ⟨connectedComponentIn O (g.symm w),⟨g.symm w,hwR,rfl⟩,?_⟩
      change g '' connectedComponentIn O (g.symm w) = connectedComponentIn S w
      rw [g.image_connectedComponentIn hwO,hGO,g.apply_symm_apply]
  have hGI : Function.Injective (fun S : Set ℂ => g '' S) := by
    intro A B H
    have E : (g.symm : ℂ → ℂ) ∘ (g : ℂ → ℂ) = id := by ext y; exact g.symm_apply_apply y
    simpa only [← Set.image_comp, E, Set.image_id] using congrArg (Set.image (g.symm : ℂ → ℂ)) H
  have hCount := Set.ncard_image_of_injective (polynomialOpenComponents Q 1) hGI
  rw [hC] at hCount
  refine ⟨Q,hQm,hQd,hregQ,hCount.symm,?_⟩
  intro B h
  obtain ⟨n,a,r,hn,hcov,hSum⟩ := h
  refine ⟨n,fun i => g (a i),fun i => c*r i,fun i => mul_nonneg hc.le (hn i),?_,?_⟩
  · intro z hz
    have H : g.symm z ∈ unitLemniscate Q := by
      change ‖Q.eval (g.symm z)‖≤1
      rw [hNorm,div_le_iff₀ hv,one_mul,g.apply_symm_apply]
      exact hz
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hcov H)
    refine mem_iUnion.mpr ⟨i,mem_closedBall.mpr ?_⟩
    have he : z-g (a i) = (c:ℂ)*(g.symm z-a i) := by
      rw [mul_sub,← hg,← hg,g.apply_symm_apply]
    rw [dist_eq_norm,he,norm_mul,Complex.norm_of_nonneg hc.le]
    exact mul_le_mul_of_nonneg_left (by simpa only [mem_closedBall,dist_eq_norm] using hi) hc.le
  · rw [← Finset.mul_sum,mul_comm B c]
    exact mul_le_mul_of_nonneg_left hSum hc.le

end Lemniscate22
#print axioms Lemniscate22.polynomial_cover_normalization
