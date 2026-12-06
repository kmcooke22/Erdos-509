import ContourIndexExterior
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Splits
open scoped Polynomial
namespace Lemniscate22
open Set Complex MeasureTheory Polynomial
noncomputable section

private theorem intervalIntegral_map_multiset {α : Type*} (m : Multiset α)
    (f : α → ℝ → ℂ) (L R : ℝ) (hi : ∀ x ∈ m, IntervalIntegrable (f x) volume L R) :
    (∫ t in L..R, (m.map fun x => f x t).sum) =
      (m.map fun x => ∫ t in L..R, f x t).sum := by
  induction m using Multiset.induction_on with
  | empty => simp
  | cons x m ih =>
    simp only [Multiset.map_cons,Multiset.sum_cons]
    have ha : IntervalIntegrable (f x) volume L R := hi x (Multiset.mem_cons_self _ _)
    have hb : ∀ y ∈ m, IntervalIntegrable (f y) volume L R :=
      fun y hy => hi y (Multiset.mem_cons_of_mem hy)
    have hs : IntervalIntegrable (fun t => (m.map fun y => f y t).sum) volume L R := by
      clear ha ih hi
      induction m using Multiset.induction_on with
      | empty => simpa using (intervalIntegrable_const (c := (0 : ℂ)) (a := L) (b := R))
      | cons y n ih' =>
        simp only [Multiset.map_cons,Multiset.sum_cons]
        exact (hb y (Multiset.mem_cons_self _ _)).add
          (ih' (fun z hz => hb z (Multiset.mem_cons_of_mem hz)))
    rw [intervalIntegral.integral_add ha hs,ih hb]

theorem polynomial_contour_root_index_sum (P : ℂ[X]) (hsP : P.Splits)
    {γ D : ℝ → ℂ} {L R : ℝ} (hLR : L ≤ R)
    (hc : ContinuousOn γ (Icc L R)) (hD : ContinuousOn D (Icc L R))
    (hne : ∀ t ∈ Icc L R, P.eval (γ t) ≠ 0) :
    (∫ t in L..R, D t * (P.derivative.eval (γ t)/P.eval (γ t))) =
      (P.roots.map (contourKernelIntegral γ D L R)).sum := by
  have hEval (t : ℝ) (ht : t ∈ Icc L R) :
      D t * (P.derivative.eval (γ t)/P.eval (γ t)) =
        (P.roots.map (fun z => D t/(γ t-z))).sum := by
    rw [hsP.eval_derivative_div_eval_of_ne_zero (hne t ht), ← Multiset.sum_map_mul_left]
    refine congrArg Multiset.sum (Multiset.map_congr rfl fun z hz => ?_)
    ring
  rw [intervalIntegral.integral_congr (show EqOn _ _ (uIcc L R) from fun t ht =>
    hEval t (by simpa only [uIcc_of_le hLR] using ht))]
  apply intervalIntegral_map_multiset
  intro x hx
  exact (hD.div (hc.sub continuous_const.continuousOn) (fun t ht hz =>
    hne t ht ((sub_eq_zero.mp hz).symm ▸ (isRoot_of_mem_roots hx)))).intervalIntegrable_of_Icc hLR

/-- If a contour has a constant index on the inside and zero index on the
outside, its polynomial logarithmic derivative counts the inside roots
with multiplicities, scaled by the inside index. -/
theorem polynomial_contour_root_index_count (P : ℂ[X]) (hsP : P.Splits)
    {γ D : ℝ → ℂ} {L R : ℝ} (hLR : L ≤ R)
    (hc : ContinuousOn γ (Icc L R)) (hD : ContinuousOn D (Icc L R))
    (hne : ∀ t ∈ Icc L R, P.eval (γ t) ≠ 0)
    (U : Set ℂ) [DecidablePred (· ∈ U)] (c : ℂ)
    (hinside : ∀ z ∈ U, contourKernelIntegral γ D L R z = c)
    (houtside : ∀ z ∈ P.roots, z ∉ U → contourKernelIntegral γ D L R z = 0) :
    (∫ t in L..R, D t * (P.derivative.eval (γ t)/P.eval (γ t))) =
      ((P.roots.filter (· ∈ U)).card : ℂ)*c := by
  rw [polynomial_contour_root_index_sum P hsP hLR hc hD hne]
  let A := P.roots.filter (· ∈ U)
  let B := P.roots.filter (· ∉ U)
  have hAB : A+B = P.roots := Multiset.filter_add_not _ _
  rw [← hAB,Multiset.map_add,Multiset.sum_add]
  have hA : A.map (contourKernelIntegral γ D L R) = A.map (fun _ => c) :=
    Multiset.map_congr rfl fun z hz => hinside z (Multiset.mem_filter.mp hz).2
  have hB : B.map (contourKernelIntegral γ D L R) = B.map (fun _ => (0 : ℂ)) :=
    Multiset.map_congr rfl fun z hz => houtside z (Multiset.mem_filter.mp hz).1
      (Multiset.mem_filter.mp hz).2
  rw [hA,hB]
  simp [nsmul_eq_mul,A,hAB]

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_contour_root_index_sum

#print axioms Lemniscate22.polynomial_contour_root_index_count
