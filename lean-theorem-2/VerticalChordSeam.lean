import CircularModelDido
import Mathlib.Topology.Algebra.GroupWithZero

namespace Lemniscate22
open Set Complex
noncomputable section

/-- Any vertical chord is an interior seam of two convex caps containing
its two endpoints and reaching to opposite sides. -/
theorem vertical_chord_interior_union {A B : Set ℂ} (hA : Convex ℝ A) (hB : Convex ℝ B)
    {d c : ℝ} (hc : 0 < c)
    (h0A : (⟨d,-c⟩ : ℂ) ∈ A) (h1A : (⟨d,c⟩ : ℂ) ∈ A)
    (h0B : (⟨d,-c⟩ : ℂ) ∈ B) (h1B : (⟨d,c⟩ : ℂ) ∈ B)
    {a b : ℂ} (ha : a ∈ A) (hb : b ∈ B) (har : d < a.re) (hbr : b.re < d) :
    verticalChordOpen d c ⊆ interior (A ∪ B) := by
  let v : ℂ := ⟨d,-c⟩
  let k : ℂ := ⟨0,2*c⟩
  have hk : k ≠ 0 := by
    intro H
    have F := congrArg Complex.im H
    change 2*c = 0 at F
    linarith
  let e : ℂ ≃ₜ ℂ := (Homeomorph.mulLeft₀ k hk).trans (Homeomorph.addLeft v)
  have app : ∀ z : ℂ, e z = v + k*z := fun z => rfl
  have hre (z : ℂ) : (e z).re = d-2*c*z.im := by
    rw [app]
    simp [v,k,Complex.add_re,Complex.mul_re,sub_eq_add_neg]
  have e0 : e 0 = ⟨d,-c⟩ := by simp [app,v]
  have e1 : e 1 = ⟨d,c⟩ := by
    rw [app]
    apply Complex.ext
    · simp [v,k]
    · simp [v,k,Complex.add_im]
      ring
  have convex_pre (K : Set ℂ) (hK : Convex ℝ K) : Convex ℝ (e ⁻¹' K) := by
    intro x hx y hy α β hα hβ hs
    change e (α • x + β • y) ∈ K
    have H := hK (show e x ∈ K from hx) (show e y ∈ K from hy) hα hβ hs
    have E : e (α • x + β • y) = α • e x + β • e y := by
      simp only [app,Complex.real_smul]
      have hh : (α:ℂ)+(β:ℂ)=1 := by exact_mod_cast hs
      linear_combination -v*hh
    rwa [E]
  have HAp : e.symm a ∈ e ⁻¹' A := by simpa using ha
  have HBp : e.symm b ∈ e ⁻¹' B := by simpa using hb
  have Hae : (e.symm a).im < 0 := by
    have HE := hre (e.symm a)
    rw [e.apply_symm_apply] at HE
    by_contra! hn
    nlinarith [mul_nonneg hc.le hn]
  have Hbe : 0 < (e.symm b).im := by
    have HE := hre (e.symm b)
    rw [e.apply_symm_apply] at HE
    by_contra! hn
    nlinarith [mul_nonpos_of_nonneg_of_nonpos hc.le hn]
  have J := open_real_chord_interior_union (convex_pre B hB) (convex_pre A hA)
    (show e 0 ∈ B from e0 ▸ h0B) (show e 1 ∈ B from e1 ▸ h1B)
    (show e 0 ∈ A from e0 ▸ h0A) (show e 1 ∈ A from e1 ▸ h1A)
    HBp HAp Hbe Hae
  rw [← preimage_union,← e.preimage_interior,union_comm B A] at J
  intro z hz
  let t := (z.im+c)/(2*c)
  have htp : t ∈ Ioo 0 1 :=
    ⟨div_pos (by linarith [hz.2.1]) (by positivity),
      (div_lt_one (by positivity)).mpr (by linarith [hz.2.2])⟩
  have ht : e (t:ℂ) = z := by
    apply Complex.ext
    · rw [hre]
      simpa using hz.1.symm
    · rw [app,Complex.add_im,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im]
      change -c + (0*0 + (2*c)*t) = z.im
      dsimp [t]
      field_simp [hc.ne']
      <;> ring
  exact ht ▸ (J ⟨t,htp,rfl⟩)

end
end Lemniscate22
#print axioms Lemniscate22.vertical_chord_interior_union
