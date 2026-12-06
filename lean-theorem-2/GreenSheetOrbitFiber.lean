import GreenSheetComponentCorrespondence
open scoped Polynomial
namespace Lemniscate22
open Set Complex Polynomial Function Real
noncomputable section

/-- Exactly one point per turn on a sheet's least-period contour lies
over the positive real target. -/
theorem green_sheet_positive_fiber_equiv {P : ℂ[X]} {a b n : ℝ} {ι : Type*} [Finite ι]
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hi : ∀ s,Injective (fun i => F i s)) (σ : Equiv.Perm ι)
    (hσ : ∀ i (t : Ioo a b) θ, F i (t,θ+2*Real.pi)=F (σ i) (t,θ))
    (i : ι) (t : Ioo a b) :
    Nonempty (Fin (minimalPeriod σ i) ≃ {z : ℂ //
      z ∈ range (fun θ => F i (t,θ)) ∧ P.eval z = greenLevelTarget n t.val 0}) := by
  let m := minimalPeriod σ i
  let p : ℝ := (m:ℝ)*(2*π)
  let f (k : Fin m) : ℝ := ((k.val+1:ℕ):ℝ)*(2*π)
  have hf (k : Fin m) : f k ∈ Ioc 0 p := by
    refine ⟨by dsimp [f]; positivity,?_⟩
    dsimp [f,p]
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast k.isLt) (by positivity)
  let g (k : Fin m) : {z : ℂ //
      z ∈ range (fun θ => F i (t,θ)) ∧ P.eval z = greenLevelTarget n t.val 0} :=
    ⟨F i (t,f k),mem_range_self _,by
      rw [he]
      change greenLevelTarget n t.val (f k) = greenLevelTarget n t.val 0
      apply Complex.exp_eq_exp_iff_exists_int.mpr
      refine ⟨(k.val+1 : ℕ),?_⟩
      dsimp [f,greenLevelTarget]
      push_cast
      ring⟩
  apply Nonempty.intro
  apply Equiv.ofBijective g
  refine ⟨?_,?_⟩
  · intro k l h
    have E : f k = f l := green_sheet_injOn_one_cycle F he hi σ hσ i t (hf k) (hf l)
      (congrArg Subtype.val h)
    apply Fin.ext
    have h' := (mul_eq_mul_right_iff.mp E).resolve_right (by positivity : (2*π : ℝ) ≠ 0)
    exact_mod_cast (show (k.val:ℝ) = (l.val:ℝ) by push_cast at h'; linarith)
  · intro z
    have hz' : (z : ℂ) ∈ (fun θ => F i (t,θ)) '' Ioc 0 p := by
      rw [← green_sheet_range_eq_period_image F σ hσ i t]
      exact z.property.1
    obtain ⟨θ,hθ,hθz⟩ := hz'
    have Eh := z.property.2
    rw [← hθz,he] at Eh
    have Eh' : greenLevelTarget n t.val θ = greenLevelTarget n t.val 0 := Eh
    obtain ⟨k,hk⟩ := green_target_eq_angle_diff_turn Eh'
    simp only [zero_add] at hk
    have hp0 : 0 < 2*π := by positivity
    have hkpos : 0 < k := by
      have H : (0:ℝ) < (k:ℝ) := pos_of_mul_pos_left (hk ▸ hθ.1) hp0.le
      exact_mod_cast H
    have hkm : k ≤ (m:ℤ) := by
      have H : (k:ℝ) ≤ (m:ℝ) := le_of_mul_le_mul_right (hk ▸ hθ.2) hp0
      exact_mod_cast H
    let j : Fin m := ⟨k.toNat-1,by omega⟩
    refine ⟨j,Subtype.ext ?_⟩
    change F i (t,f j) = (z:ℂ)
    have Hk : ((j.val+1:ℕ):ℤ) = k := by dsimp [j]; omega
    have Hf : f j = θ := by
      dsimp [f]
      rw [hk,← Hk]
      push_cast
      rfl
    rw [Hf]
    exact hθz
end
end Lemniscate22
#print axioms Lemniscate22.green_sheet_positive_fiber_equiv
