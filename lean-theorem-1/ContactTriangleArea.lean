import ContactTriangleMeasures
import MovingSofa.ForMathlib.MeasureTheory.Measure.PlanarTriangle
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex

namespace Lemniscate22
open Set Complex MeasureTheory
open scoped ENNReal BigOperators
noncomputable section

def complexDet (z w : ℂ) : ℝ := z.re*w.im-w.re*z.im

theorem volume_complex_triangle (u v w : ℂ) :
    volume (convexHull ℝ ({u,v,w} : Set ℂ)) =
      ENNReal.ofReal (|complexDet (v-u) (w-u)|/2) := by
  let e := Complex.orthonormalBasisOneI.repr
  have hP := Complex.orthonormalBasisOneI.measurePreserving_repr
  let S : Set (EuclideanSpace ℝ (Fin 2)) := convexHull ℝ {e u,e v,e w}
  have hm : MeasurableSet S := (((finite_singleton _).insert _).insert _).isCompact_convexHull ℝ |>.measurableSet
  have hE : e '' convexHull ℝ ({u,v,w} : Set ℂ) = S := by
    change e.toLinearEquiv.toLinearMap '' convexHull ℝ ({u,v,w} : Set ℂ) = _
    rw [LinearMap.image_convexHull]
    change convexHull ℝ (e '' ({u,v,w}:Set ℂ)) = convexHull ℝ {e u,e v,e w}
    congr 1
    ext z
    constructor
    · rintro ⟨x,hx,rfl⟩
      rcases (show x=u ∨ x=v ∨ x=w by simpa using hx) with rfl|rfl|rfl <;> simp
    · intro hz
      rcases (show z=e u ∨ z=e v ∨ z=e w by simpa using hz) with rfl|rfl|rfl
      · exact ⟨u,by simp,rfl⟩
      · exact ⟨v,by simp,rfl⟩
      · exact ⟨w,by simp,rfl⟩
  have hv : volume (convexHull ℝ ({u,v,w} : Set ℂ)) = volume S := by
    rw [← hP.measure_preimage hm.nullMeasurableSet,← hE,Set.preimage_image_eq _ e.injective]
  rw [hv,show S = convexHull ℝ {e u,e v,e w} by rfl,EuclideanSpace.volume_convexHull_triple,
    ← e.map_sub,← e.map_sub]
  simp [complexDet,e,Complex.orthonormalBasisOneI_repr_apply]

theorem complex_triangle_area (u v w : ℂ) :
    (volume (convexHull ℝ ({u,v,w} : Set ℂ))).toReal = |complexDet (v-u) (w-u)|/2 := by
  rw [volume_complex_triangle,ENNReal.toReal_ofReal (by positivity)]

private theorem det_weighted_corner {u v w : ℂ} {α β γ : ℝ}
    (hs : α+β+γ=1) (hw : α • u+β • v+γ • w=0) :
    complexDet v w = α * complexDet (v-u) (w-u) := by
  have Hx := congrArg Complex.re hw
  have Hy := congrArg Complex.im hw
  simp only [Complex.add_re,Complex.add_im,Complex.smul_re,Complex.smul_im,
    smul_eq_mul,Complex.zero_re,Complex.zero_im] at Hx Hy
  unfold complexDet
  simp only [Complex.sub_re,Complex.sub_im]
  linear_combination (w.im-v.im)*Hx + (v.re-w.re)*Hy - (v.re*w.im-w.re*v.im)*hs

private theorem det_cyclic (u v w : ℂ) :
    complexDet (v-u) (w-u)=complexDet (w-v) (u-v) := by
  simp [complexDet,Complex.sub_re,Complex.sub_im]
  ring

/-- Exact area fan identity at an arbitrary point in a contact triangle,
translated here so the point is the origin. The proof is algebraic and
handles the case of a vanishing barycentric coordinate. -/
theorem contactTriangle_center_fan_area (b : AffineBasis (Fin 3) ℝ ℂ)
    (h0 : (0:ℂ) ∈ convexHull ℝ (range b)) :
    (volume (convexHull ℝ (range b))).toReal =
      (volume (convexHull ℝ ({0,b 1,b 2} : Set ℂ))).toReal +
      (volume (convexHull ℝ ({0,b 2,b 0} : Set ℂ))).toReal +
      (volume (convexHull ℝ ({0,b 0,b 1} : Set ℂ))).toReal := by
  let α := b.coord 0 0
  let β := b.coord 1 0
  let γ := b.coord 2 0
  have hs : α+β+γ=1 := by simpa only [Fin.sum_univ_three] using b.sum_coord_apply_eq_one 0
  have H : α • b 0 + β • b 1 + γ • b 2=0 := by
    simpa only [Fin.sum_univ_three] using b.linear_combination_coord_eq_self (0:ℂ)
  have H' : β • b 1 + γ • b 2 + α • b 0=0 := by
    calc
      _ = α • b 0 + β • b 1 + γ • b 2 := by abel
      _ = 0 := H
  have H'' : γ • b 2 + α • b 0 + β • b 1=0 := by
    calc
      _ = α • b 0 + β • b 1 + γ • b 2 := by abel
      _ = 0 := H
  have hpos : ∀ i, 0 ≤ b.coord i 0 := by
    rw [b.convexHull_eq_nonneg_coord] at h0
    exact h0
  have hE : range b = ({b 0,b 1,b 2}:Set ℂ) := by
    ext z
    simp only [mem_range,mem_insert_iff,mem_singleton_iff]
    constructor
    · rintro ⟨i,rfl⟩
      fin_cases i <;> simp
    · rintro (rfl|rfl|rfl)
      · exact ⟨0,rfl⟩
      · exact ⟨1,rfl⟩
      · exact ⟨2,rfl⟩
  have E₀ := det_weighted_corner hs H
  have E₁ := det_weighted_corner (show β+γ+α=1 by linarith) H'
  have E₂ := det_weighted_corner (show γ+α+β=1 by linarith) H''
  rw [hE,complex_triangle_area,complex_triangle_area,complex_triangle_area,complex_triangle_area]
  simp only [sub_zero]
  rw [E₀,E₁,E₂,← det_cyclic (b 0) (b 1) (b 2),det_cyclic (b 2) (b 0) (b 1)]
  rw [abs_mul,abs_mul,abs_mul,abs_of_nonneg (hpos 0),abs_of_nonneg (hpos 1),abs_of_nonneg (hpos 2)]
  linear_combination -(|complexDet (b 1-b 0) (b 2-b 0)|/2) * hs

end
end Lemniscate22
#print axioms Lemniscate22.volume_complex_triangle
#print axioms Lemniscate22.contactTriangle_center_fan_area
