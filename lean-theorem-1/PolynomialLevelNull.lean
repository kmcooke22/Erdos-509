import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.Analysis.Complex.Polynomial.Basic

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory
open scoped Polynomial ComplexConjugate ENNReal
noncomputable section

theorem finite_vertical_polynomial_level (P : ℂ[X]) (hd : 0 < P.natDegree) (x r : ℝ) :
    {y : ℝ | ‖P.eval ⟨x,y⟩‖ = r}.Finite := by
  let L : ℂ[X] := C I * X + C (x : ℂ)
  let Q := P.comp L
  let R := Q * Q.map (starRingEnd ℂ) - C ((r^2 : ℝ) : ℂ)
  have Dl : L.natDegree = 1 := by
    dsimp only [L]
    rw [natDegree_add_C, natDegree_C_mul Complex.I_ne_zero, natDegree_X]
  have Dq : Q.natDegree = P.natDegree := by change (P.comp L).natDegree = _; rw [natDegree_comp,Dl,mul_one]
  have Hq : Q ≠ 0 := by
    intro eq
    rw [eq, natDegree_zero] at Dq
    omega
  have Dr : R.natDegree = P.natDegree + P.natDegree := by
    dsimp only [R]
    rw [natDegree_sub_C,natDegree_mul Hq (Polynomial.map_ne_zero Hq),
      natDegree_map, Dq]
  have Hr : R ≠ 0 := by
    intro eq; rw [eq,natDegree_zero] at Dr; omega
  have Fin := (rootSet_finite R ℂ).preimage (f := fun y : ℝ => (y : ℂ)) Complex.ofReal_injective.injOn
  apply Fin.subset
  intro y hy
  have Eq : Q.eval (y : ℂ) = P.eval ⟨x,y⟩ := by
    unfold Q L
    rw [eval_comp]
    congr 1
    simp only [eval_add,eval_mul,eval_C,eval_X]
    apply Complex.ext <;> simp [Complex.mul_re,Complex.mul_im]
  have Cj : (Q.map (starRingEnd ℂ)).eval (y : ℂ) = conj (Q.eval (y : ℂ)) := by
    have E := Q.eval_map_apply (starRingEnd ℂ) (y : ℂ)
    simpa using E
  change (y : ℂ) ∈ R.rootSet ℂ
  rw [mem_rootSet_of_ne Hr]
  change R.eval (y : ℂ) = 0
  dsimp only [R]
  rw [eval_sub,eval_mul,eval_C,Cj,Eq,Complex.mul_conj,← Complex.sq_norm,show ‖P.eval ⟨x,y⟩‖ = r from hy,sub_self]

/-- Every polynomial norm level has planar measure zero, including
critical levels. There is no regularity hypothesis. -/
theorem polynomial_norm_level_volume_zero (P : ℂ[X]) (hd : 0 < P.natDegree) (r : ℝ) :
    volume {z : ℂ | ‖P.eval z‖ = r} = 0 := by
  let A : Set (ℝ × ℝ) := {w | ‖P.eval ⟨w.1,w.2⟩‖ = r}
  have hA : MeasurableSet A := by
    apply isClosed_eq _ continuous_const |>.measurableSet
    change Continuous (fun w : ℝ × ℝ => ‖P.eval (Complex.equivRealProdCLM.symm w)‖)
    exact (P.continuous.comp Complex.equivRealProdCLM.symm.continuous).norm
  change volume (Complex.measurableEquivRealProd ⁻¹' A) = 0
  rw [Complex.volume_preserving_equiv_real_prod.measure_preimage hA.nullMeasurableSet]
  change ((volume : Measure ℝ).prod volume) A = 0
  rw [Measure.prod_apply hA]
  have H (x : ℝ) : (volume : Measure ℝ) (Prod.mk x ⁻¹' A) = 0 :=
    (finite_vertical_polynomial_level P hd x r).measure_zero volume
  simp only [H, lintegral_zero]

end
end Lemniscate22
#print axioms Lemniscate22.finite_vertical_polynomial_level
#print axioms Lemniscate22.polynomial_norm_level_volume_zero
