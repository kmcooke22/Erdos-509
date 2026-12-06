import GreenSheetOrbitFiber
import GreenSheetInsideFiber
import Mathlib.Algebra.Polynomial.FieldDivision
open scoped Polynomial
namespace Lemniscate22
open Set Complex Polynomial Function
noncomputable section

theorem green_lower_target_roots_inside_card {P : ℂ[X]} (hd : 0<P.natDegree)
    {a b n : ℝ} (hn : 0<n) {ι : Type*} [Finite ι]
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hi : ∀ s,Injective (fun i => F i s))
    (hf : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z)
    (σ : Equiv.Perm ι)
    (hσ : ∀ i (u : Ioo a b) θ, F i (u,θ+2*Real.pi)=F (σ i) (u,θ))
    (s t : Ioo a b) (hst : s.val<t.val)
    (hs : Real.exp (n*s.val) ∉ criticalNormValues P)
    (ht : Real.exp (n*t.val) ∉ criticalNormValues P)
    {x : ℂ} (hx : ‖P.eval x‖ < Real.exp (n*t.val))
    (i : ι) (hU : frontier (connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} x)
      = range (fun θ => F i (t,θ))) :
    let U := connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} x
    ∀ [DecidablePred (· ∈ U)],
      ((P-C (greenLevelTarget n s.val 0)).roots.filter (· ∈ U)).card = minimalPeriod σ i := by
  intro U _
  let ζ := greenLevelTarget n s.val 0
  let Q := P-C ζ
  have hQ : Q ≠ 0 := by
    have hQd : Q.natDegree = P.natDegree := natDegree_sub_C
    intro hh
    rw [hh,natDegree_zero] at hQd
    exact hd.ne' hQd.symm
  have hζ : ‖ζ‖ = Real.exp (n*s.val) := by
    simp [ζ,greenLevelTarget,Complex.norm_exp,Complex.mul_re]
  classical
  let M := Q.roots.filter (· ∈ U)
  have hnod : Q.roots.Nodup := by
    apply Multiset.nodup_iff_count_le_one.mpr
    intro z
    rw [count_roots]
    by_contra! hz
    obtain ⟨h₁,h₂⟩ := (one_lt_rootMultiplicity_iff_isRoot hQ).mp hz
    have hzEq : P.eval z = ζ := by
      simpa only [IsRoot.def,Q,eval_sub,eval_C,sub_eq_zero] using h₁
    have h₂' : P.derivative.eval z = 0 := by
      simpa only [IsRoot.def,Q,derivative_sub,derivative_C,sub_zero] using h₂
    exact hs ⟨z,h₂',(congrArg norm hzEq).trans hζ⟩
  let A := M.toFinset
  have hmem (z : ℂ) : z ∈ A ↔
      z ∈ range (fun θ => F i (s,θ)) ∧ P.eval z = ζ := by
    change z ∈ M.toFinset ↔ _
    rw [Multiset.mem_toFinset,Multiset.mem_filter,mem_roots hQ]
    have hroot : Q.IsRoot z ↔ P.eval z = ζ := by
      simp only [Q,IsRoot.def,eval_sub,eval_C,sub_eq_zero]
    rw [hroot]
    constructor
    · rintro ⟨hz,hzU⟩
      exact ⟨(green_lower_orbit_inside_upper_iff hd hn F he hi hf σ hσ s t hst ht hx i hU
        (by rw [hz,hζ])).mp hzU,hz⟩
    · rintro ⟨hzR,hz⟩
      exact ⟨hz,(green_lower_orbit_inside_upper_iff hd hn F he hi hf σ hσ s t hst ht hx i hU
        (by rw [hz,hζ])).mpr hzR⟩
  obtain ⟨e⟩ := green_sheet_positive_fiber_equiv F he hi σ hσ i s
  let e' : (↥A) ≃ {z : ℂ // z ∈ range (fun θ => F i (s,θ)) ∧ P.eval z = ζ} :=
    Equiv.subtypeEquivRight hmem
  have hc := Fintype.card_congr (e.trans e'.symm)
  rw [Fintype.card_fin,Fintype.card_coe] at hc
  rw [show M.card = A.card from (Multiset.toFinset_card_of_nodup
    (hnod.filter (· ∈ U))).symm]
  exact hc.symm

end
end Lemniscate22
#print axioms Lemniscate22.green_lower_target_roots_inside_card
