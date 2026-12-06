import DidoCapGluing

namespace Lemniscate22
open Set MeasureTheory
open scoped ENNReal
noncomputable section

def chordTriangleNeighborhood (a : ℂ) : Set ℂ :=
  {x | let u := x.im/a.im
       u < 1 ∧ 0 < x.re-u*a.re ∧ x.re-u*a.re < 1-u}

theorem isOpen_chordTriangleNeighborhood (a : ℂ) :
    IsOpen (chordTriangleNeighborhood a) := by
  change IsOpen ({x : ℂ | x.im/a.im < 1} ∩
    ({x : ℂ | 0 < x.re-(x.im/a.im)*a.re} ∩
      {x : ℂ | x.re-(x.im/a.im)*a.re < 1-x.im/a.im}))
  exact (isOpen_lt (by fun_prop) continuous_const).inter
    ((isOpen_lt continuous_const (by fun_prop)).inter (isOpen_lt (by fun_prop) (by fun_prop)))

theorem real_mem_chordTriangleNeighborhood (a : ℂ) {t : ℝ} (ht : t ∈ Ioo 0 1) :
    (t:ℂ) ∈ chordTriangleNeighborhood a := by
  simpa [chordTriangleNeighborhood] using ht

theorem mem_convex_of_chordTriangleNeighborhood {A : Set ℂ} (hA : Convex ℝ A)
    (h0 : 0 ∈ A) (h1 : 1 ∈ A) {a x : ℂ} (ha : a ∈ A) (hai : a.im ≠ 0)
    (hx : x ∈ chordTriangleNeighborhood a) (hu : 0 ≤ x.im/a.im) : x ∈ A := by
  let u := x.im/a.im
  let w := x.re-u*a.re
  change u < 1 ∧ 0 < w ∧ w < 1-u at hx
  have hnu : 0 < 1-u := sub_pos.mpr hx.1
  let t := w/(1-u)
  have ht0 : 0 ≤ t := div_nonneg hx.2.1.le hnu.le
  have ht1 : t ≤ 1 := (div_le_one hnu).mpr hx.2.2.le
  have htA : (t:ℂ) ∈ A := by
    have B := hA h0 h1 (sub_nonneg.mpr ht1) ht0 (sub_add_cancel 1 t)
    simpa using B
  have H := hA htA ha hnu.le hu (sub_add_cancel 1 u)
  have hE : (1-u) • (t:ℂ) + u • a = x := by
    apply Complex.ext
    · rw [Complex.add_re,Complex.smul_re,Complex.smul_re,Complex.ofReal_re,smul_eq_mul,smul_eq_mul]
      unfold t
      rw [mul_comm (1-u),div_mul_cancel₀ _ hnu.ne']
      dsimp [w]
      ring
    · simp [Complex.smul_im,Complex.add_im, u,hai]
  rwa [hE] at H

/-- The open chord from 0 to 1 is an interior seam when two convex caps
share it and have points on opposite sides. -/
theorem open_real_chord_interior_union {A B : Set ℂ} (hA : Convex ℝ A) (hB : Convex ℝ B)
    (h0A : 0 ∈ A) (h1A : 1 ∈ A) (h0B : 0 ∈ B) (h1B : 1 ∈ B)
    {a b : ℂ} (ha : a ∈ A) (hb : b ∈ B) (hai : 0 < a.im) (hbi : b.im < 0) :
    Complex.ofReal '' Ioo 0 1 ⊆ interior (A ∪ B) := by
  let N := chordTriangleNeighborhood a ∩ chordTriangleNeighborhood b
  have ho : IsOpen N := (isOpen_chordTriangleNeighborhood a).inter (isOpen_chordTriangleNeighborhood b)
  have hn : N ⊆ A ∪ B := by
    rintro x ⟨hx,hy⟩
    rcases le_total 0 x.im with h | h
    · exact Or.inl (mem_convex_of_chordTriangleNeighborhood hA h0A h1A ha hai.ne' hx
        (div_nonneg h hai.le))
    · exact Or.inr (mem_convex_of_chordTriangleNeighborhood hB h0B h1B hb hbi.ne hy
        (div_nonneg_of_nonpos h hbi.le))
  rintro _ ⟨t,ht,rfl⟩
  exact interior_maximal hn ho ⟨real_mem_chordTriangleNeighborhood a ht,
    real_mem_chordTriangleNeighborhood b ht⟩

/-- Once an open seam lies inside the glued region, it costs no boundary
length. This estimate retains the two chord endpoints. -/
theorem glued_frontier_length_le {A B S : Set ℂ} (hS : S ⊆ interior (A ∪ B)) :
    Measure.hausdorffMeasure 1 (frontier (A ∪ B)) ≤
      Measure.hausdorffMeasure 1 (frontier A \ S) +
        Measure.hausdorffMeasure 1 (frontier B \ S) := by
  have H : frontier (A ∪ B) ⊆ (frontier A \ S) ∪ (frontier B \ S) := by
    intro x hx
    have h : x ∉ S := fun h => hx.2 (hS h)
    rcases frontier_union_subset A B hx with hA | hB
    · exact Or.inl ⟨hA.1,h⟩
    · exact Or.inr ⟨hB.2,h⟩
  exact (measure_mono H).trans (measure_union_le _ _)

end
end Lemniscate22
#print axioms Lemniscate22.open_real_chord_interior_union
#print axioms Lemniscate22.glued_frontier_length_le
