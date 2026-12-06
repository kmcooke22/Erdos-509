import FavardActualCut
import CircularModelDidoConvex

namespace Lemniscate22
open Set Complex MeasureTheory Metric
open scoped ENNReal
noncomputable section

def diameterSeam : Set ℂ := verticalChordOpen 0 1

private theorem pureImag_isometry : Isometry (fun y : ℝ => (⟨0,y⟩ : ℂ)) := by
  apply Isometry.of_dist_eq
  intro y z
  rw [dist_eq_norm,Real.dist_eq]
  have E : (⟨0,y⟩:ℂ)-(⟨0,z⟩:ℂ) = ((y-z:ℝ):ℂ)*I := by
    apply Complex.ext <;> simp [Complex.sub_re,Complex.sub_im,Complex.mul_re,Complex.mul_im]
  rw [E,norm_mul,norm_I,mul_one,norm_real,Real.norm_eq_abs]

theorem diameterSeam_length :
    Measure.hausdorffMeasure 1 diameterSeam = ENNReal.ofReal 2 := by
  have H : (fun y : ℝ => (⟨0,y⟩:ℂ)) '' Ioo (-1) 1 = diameterSeam := by
    ext z
    constructor
    · rintro ⟨y,hy,rfl⟩
      exact ⟨rfl,hy⟩
    · rintro ⟨hz,hy⟩
      exact ⟨z.im,hy,Complex.ext hz.symm rfl⟩
  rw [← H,pureImag_isometry.hausdorffMeasure_image (Or.inl (by norm_num)),
    hausdorffMeasure_real,Real.volume_Ioo]
  norm_num

theorem convex_contains_diameterSeam {K : Set ℂ} (hK : Convex ℝ K)
    (h0 : (⟨0,-1⟩:ℂ) ∈ K) (h1 : (⟨0,1⟩:ℂ) ∈ K) : diameterSeam ⊆ K := by
  rintro z ⟨hz,hi⟩
  let t := (z.im+1)/2
  have ht : 0≤t ∧ t≤1 := ⟨by dsimp [t]; linarith [hi.1],by dsimp [t]; linarith [hi.2]⟩
  have H := hK h0 h1 (sub_nonneg.mpr ht.2) ht.1 (sub_add_cancel 1 t)
  have E : (1-t) • (⟨0,-1⟩:ℂ) + t • (⟨0,1⟩:ℂ) = z := by
    apply Complex.ext
    · rw [Complex.add_re,Complex.smul_re,Complex.smul_re]
      change (1-t)*0+t*0=z.re
      rw [hz]; ring
    · rw [Complex.add_im,Complex.smul_im,Complex.smul_im]
      change (1-t)*(-1)+t*1=z.im
      dsimp [t]; ring
  exact E ▸ H

theorem diameterSeam_subset_frontier_one_side {K : Set ℂ} (hK : Convex ℝ K)
    (h0 : (⟨0,-1⟩:ℂ) ∈ K) (h1 : (⟨0,1⟩:ℂ) ∈ K)
    (hside : K ⊆ {z : ℂ | 0≤z.re}) : diameterSeam ⊆ frontier K := by
  intro z hz
  refine ⟨subset_closure (convex_contains_diameterSeam hK h0 h1 hz),?_⟩
  intro hi
  obtain ⟨ε,hε,he⟩ := Metric.isOpen_iff.mp isOpen_interior z hi
  let w := z - ((ε/2:ℝ):ℂ)
  have hw : w ∈ ball z ε := by
    rw [mem_ball,dist_eq_norm]
    change ‖z - ((ε/2:ℝ):ℂ)-z‖<ε
    rw [sub_sub_cancel_left,norm_neg,norm_real,Real.norm_eq_abs,abs_of_pos (half_pos hε)]
    linarith
  have H : 0≤w.re := hside (interior_subset (he hw))
  have E : z.re=0 := hz.1
  change 0 ≤ (z-((ε/2:ℝ):ℂ)).re at H
  rw [Complex.sub_re,Complex.ofReal_re,E] at H
  linarith

/-- Every ordinate along the open diameter has a boundary point strictly
on the right if the body has at least one point on that side. -/
theorem diameter_ordinates_hit_strict_right_boundary {K : Set ℂ}
    (hK : IsCompact K) (hcK : Convex ℝ K)
    (h0 : (⟨0,-1⟩:ℂ) ∈ K) (h1 : (⟨0,1⟩:ℂ) ∈ K)
    {a : ℂ} (ha : a∈K) (har : 0<a.re) :
    Ioo (-1) 1 ⊆ Complex.im '' (frontier K ∩ {z : ℂ | 0<z.re}) := by
  intro y hy
  let w : ℂ := ⟨0,y⟩
  let B := leftDiskCap 1 0
  have hBcv : Convex ℝ B := (convex_closedBall _ _).inter
    (convex_halfSpace_le reCLM.toLinearMap.isLinear _)
  have h0B : (⟨0,-1⟩:ℂ) ∈ B := by
    constructor
    · apply mem_closedBall_zero_iff.mpr
      rw [show (⟨0,-1⟩:ℂ) = -I from Complex.ext (by simp) (by simp)]
      simp
    · change (0:ℝ)≤0; norm_num
  have h1B : (⟨0,1⟩:ℂ) ∈ B := by
    constructor
    · apply mem_closedBall_zero_iff.mpr
      change ‖I‖≤1
      simp
    · change (0:ℝ)≤0; norm_num
  have hbB : (-1:ℂ) ∈ B := by
    constructor
    · exact mem_closedBall_zero_iff.mpr (by simp)
    · change (-1:ℝ) ≤ 0; norm_num
  have hW : w ∈ interior (K∪ B) :=
    vertical_chord_interior_union hcK hBcv (d := 0) (c := 1) (by norm_num)
      h0 h1 h0B h1B ha hbB har (by change (-1:ℝ)<0; norm_num) ⟨rfl,hy⟩
  obtain ⟨ε,hε,hU⟩ := Metric.isOpen_iff.mp isOpen_interior w hW
  let q := w+((ε/2:ℝ):ℂ)
  have hqB : q ∈ ball w ε := by
    rw [mem_ball,dist_eq_norm]
    change ‖w+((ε/2:ℝ):ℂ)-w‖<ε
    rw [add_sub_cancel_left,norm_real,Real.norm_eq_abs,abs_of_pos (half_pos hε)]
    linarith
  have hqp : 0<q.re := by rw [show q.re=ε/2 by simp [q,w,Complex.add_re]]; positivity
  have hqK : q ∈ K := by
    rcases interior_subset (hU hqB) with h|h
    · exact h
    · exact False.elim ((not_le_of_gt hqp) h.2)
  let S := K ∩ {z : ℂ | z.im=y}
  have hS : IsCompact S := hK.inter_right (isClosed_eq continuous_im continuous_const)
  have hqy : q.im=y := by simp [q,w,Complex.add_im]
  obtain ⟨z,hz,hmax⟩ := hS.exists_isMaxOn ⟨q,hqK,hqy⟩ continuous_re.continuousOn
  have hzp : 0<z.re := hqp.trans_le (hmax (show q ∈ S from ⟨hqK,hqy⟩))
  have hzb : z ∈ frontier K := by
    refine ⟨subset_closure hz.1,?_⟩
    intro hzInt
    obtain ⟨ε',hε',hεsub⟩ := Metric.isOpen_iff.mp isOpen_interior z hzInt
    let z' := z+((ε'/2:ℝ):ℂ)
    have em : z' ∈ ball z ε' := by
      rw [mem_ball,dist_eq_norm]
      change ‖z+((ε'/2:ℝ):ℂ)-z‖<ε'
      rw [add_sub_cancel_left,norm_real,Real.norm_eq_abs,abs_of_pos (half_pos hε')]
      linarith
    have hz' : z' ∈ S := ⟨interior_subset (hεsub em),
      by simpa [z',Complex.add_im] using (show z.im=y from hz.2)⟩
    have J : z'.re≤z.re := hmax hz'
    change (z+((ε'/2:ℝ):ℂ)).re≤z.re at J
    rw [Complex.add_re,Complex.ofReal_re] at J
    linarith
  exact ⟨z,⟨hzb,hzp⟩,hz.2⟩

theorem diameter_length_le_exterior_one_side {K : Set ℂ}
    (hK : IsCompact K) (hcK : Convex ℝ K)
    (h0 : (⟨0,-1⟩:ℂ) ∈ K) (h1 : (⟨0,1⟩:ℂ) ∈ K)
    {a : ℂ} (ha : a∈K) (har : 0<a.re) :
    ENNReal.ofReal 2 ≤ Measure.hausdorffMeasure 1 (frontier K \ diameterSeam) := by
  have hLip : LipschitzWith 1 Complex.im := by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    rw [Real.dist_eq,← Complex.sub_im, NNReal.coe_one,one_mul,dist_eq_norm]
    exact Complex.abs_im_le_norm (x-y)
  have Hsub : Ioo (-1) 1 ⊆ im '' (frontier K \ diameterSeam) :=
    (diameter_ordinates_hit_strict_right_boundary hK hcK h0 h1 ha har).trans
      (image_mono (fun z hz => ⟨hz.1,fun h => hz.2.ne' h.1⟩))
  have H := (measure_mono (μ := (Measure.hausdorffMeasure 1 : Measure ℝ)) Hsub).trans
    (hLip.hausdorffMeasure_image_le (by norm_num : (0:ℝ) ≤ 1) (frontier K \ diameterSeam))
  rw [hausdorffMeasure_real,Real.volume_Ioo] at H
  norm_num at H ⊢
  exact H

end
end Lemniscate22
#print axioms Lemniscate22.diameterSeam_length
#print axioms Lemniscate22.convex_contains_diameterSeam
#print axioms Lemniscate22.diameter_length_le_exterior_one_side
