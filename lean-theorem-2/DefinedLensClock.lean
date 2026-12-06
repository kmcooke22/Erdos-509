import LensAreaMonotone
namespace Lemniscate22
noncomputable section
open Set

def saturationTime : ℝ := angularClock (Real.pi/2)

def lensByTime (u : ℝ) : Set ℝ :=
  insert 0 {v | ∃ θ, 0≤θ ∧ θ≤Real.pi/2 ∧ angularClock θ≤u ∧ v=lensAreaRatio θ}

theorem lensByTime_nonempty (u : ℝ) : (lensByTime u).Nonempty :=
  ⟨0, mem_insert _ _⟩

theorem lensByTime_upper (u : ℝ) : ∀ v ∈ lensByTime u, v≤1 := by
  intro v hv
  rcases hv with hv | ⟨θ,h0,hπ,_,rfl⟩
  · subst v
    norm_num
  · exact lens_area_ratio_le_one h0 hπ

theorem lensByTime_bdd (u : ℝ) : BddAbove (lensByTime u) := ⟨1,lensByTime_upper u⟩

theorem lensByTime_mono {x y : ℝ} (h : x≤y) : lensByTime x ⊆ lensByTime y := by
  rintro v (hv|⟨θ,h0,hπ,ht,rfl⟩)
  · exact Or.inl hv
  · exact Or.inr ⟨θ,h0,hπ,ht.trans h,rfl⟩

def definedY (u : ℝ) : ℝ :=
  if saturationTime≤u then Real.exp (2*(u-saturationTime)) else sSup (lensByTime u)

private theorem one_le_exp_tail {u : ℝ} (h : saturationTime≤u) :
    1 ≤ Real.exp (2*(u-saturationTime)) := by
  rw [←Real.exp_zero]
  apply Real.exp_le_exp.mpr
  linarith

theorem definedY_mono : Monotone definedY := by
  intro u v huv
  unfold definedY
  split_ifs with hu hv
  · apply Real.exp_le_exp.mpr
    linarith
  · exact False.elim (hv (hu.trans huv))
  · have H : sSup (lensByTime u)≤1 := csSup_le (lensByTime_nonempty _) (lensByTime_upper _)
    exact H.trans (one_le_exp_tail (by assumption))
  · exact csSup_le (lensByTime_nonempty _) (fun z hz => le_csSup (lensByTime_bdd _) (lensByTime_mono huv hz))

theorem definedY_has_lens_clock_bounds : LensClockBounds definedY saturationTime := by
  refine ⟨definedY_mono, ?_, ?_, ?_⟩
  · intro u _
    unfold definedY
    split_ifs
    · positivity
    · exact le_csSup (lensByTime_bdd _) (mem_insert _ _)
  · intro θ h0 hπ
    unfold definedY
    split_ifs with hC
    · exact (lens_area_ratio_le_one h0.le hπ.le).trans
        (one_le_exp_tail hC)
    · exact le_csSup (lensByTime_bdd _) (Or.inr ⟨θ,h0.le,hπ.le,le_rfl,rfl⟩)
  · intro u hu
    simp [definedY,hu]

end
end Lemniscate22
#print axioms Lemniscate22.definedY_has_lens_clock_bounds
