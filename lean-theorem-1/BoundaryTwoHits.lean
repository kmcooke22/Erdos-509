import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

namespace Lemniscate22
open Set

/-- On an arc from the minimum to the maximum, a continuous real trace
is monotone if every intermediate value is visited at most twice by the
whole loop. In fact a decrease already causes three hits on the arc. -/
theorem monotoneOn_of_no_three_interior_hits {f : ℝ → ℝ} {a b : ℝ}
    (hf : ContinuousOn f (Icc a b))
    (hlo : ∀ x ∈ Icc a b, f a ≤ f x)
    (hhi : ∀ x ∈ Icc a b, f x ≤ f b)
    (h2 : ∀ y ∈ Ioo (f a) (f b), ∀ x₁ x₂ x₃ : ℝ,
      x₁ ∈ Ioo a b → x₂ ∈ Ioo a b → x₃ ∈ Ioo a b →
      x₁ < x₂ → x₂ < x₃ → f x₁ = y → f x₂ = y → f x₃ = y → False) :
    MonotoneOn f (Icc a b) := by
  intro s hs t ht hst
  by_contra! h
  have hst' : s < t := lt_of_le_of_ne hst (fun eq => h.ne (congrArg f eq).symm)
  let y := (f s+f t)/2
  have hsY : y < f s := by dsimp [y]; linarith
  have htY : f t < y := by dsimp [y]; linarith
  have haY := (hlo t ht).trans_lt htY
  have hbY := hsY.trans_le (hhi s hs)
  obtain ⟨x₁,hx₁,hfx₁⟩ := intermediate_value_Icc hs.1
    (hf.mono (Icc_subset_Icc le_rfl hs.2)) (show y ∈ Icc (f a) (f s) from ⟨haY.le,hsY.le⟩)
  obtain ⟨x₂,hx₂,hfx₂⟩ := intermediate_value_Icc' hst
    (hf.mono (Icc_subset_Icc hs.1 ht.2)) (show y ∈ Icc (f t) (f s) from ⟨htY.le,hsY.le⟩)
  obtain ⟨x₃,hx₃,hfx₃⟩ := intermediate_value_Icc ht.2
    (hf.mono (Icc_subset_Icc ht.1 le_rfl)) (show y ∈ Icc (f t) (f b) from ⟨htY.le,hbY.le⟩)
  have hstrict₁ : x₁ ∈ Ioo a s := ⟨lt_of_le_of_ne hx₁.1
    (by intro e; subst x₁; exact haY.ne hfx₁),lt_of_le_of_ne hx₁.2
    (by intro e; subst x₁; exact hsY.ne hfx₁.symm)⟩
  have hstrict₂ : x₂ ∈ Ioo s t := ⟨lt_of_le_of_ne hx₂.1
    (by intro e; subst x₂; exact hsY.ne hfx₂.symm),lt_of_le_of_ne hx₂.2
    (by intro e; subst x₂; exact htY.ne hfx₂)⟩
  have hstrict₃ : x₃ ∈ Ioo t b := ⟨lt_of_le_of_ne hx₃.1
    (by intro e; subst x₃; exact htY.ne hfx₃),lt_of_le_of_ne hx₃.2
    (by intro e; subst x₃; exact hbY.ne hfx₃.symm)⟩
  exact h2 y ⟨haY,hbY⟩ x₁ x₂ x₃
    ⟨hstrict₁.1,hstrict₁.2.trans_le hs.2⟩
    ⟨hs.1.trans_lt hstrict₂.1,hstrict₂.2.trans_le ht.2⟩
    ⟨ht.1.trans_lt hstrict₃.1,hstrict₃.2⟩
    (hstrict₁.2.trans hstrict₂.1) (hstrict₂.2.trans hstrict₃.1) hfx₁ hfx₂ hfx₃

end Lemniscate22
#print axioms Lemniscate22.monotoneOn_of_no_three_interior_hits
