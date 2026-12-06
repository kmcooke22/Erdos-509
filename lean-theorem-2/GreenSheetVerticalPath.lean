import GreenSheetComponentCorrespondence

namespace Lemniscate22
open Set Complex Polynomial Function Metric
open scoped Polynomial

/-- The vertical sheet starting on a lower contour reaches the boundary
of the unique upper open sublevel component that contains its start. -/
theorem green_sheet_vertical_path_hits_upper_frontier {P : ℂ[X]} {a b n : ℝ} {ι : Type*}
    (hn : 0<n) (F : ι → C(GreenStrip a b,ℂ))
    (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (s t : Ioo a b) (hst : s.val < t.val) (i : ι) (θ : ℝ) :
    F i (t,θ) ∈ frontier (connectedComponentIn
      {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} (F i (s,θ))) := by
  let S := {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)}
  let U := connectedComponentIn S (F i (s,θ))
  let clamp (q : ℝ) := min t.val (max s.val q)
  have hclamp (q : ℝ) : clamp q ∈ Ioo a b := by
    change a < min t.val (max s.val q) ∧ min t.val (max s.val q) < b
    exact ⟨lt_min t.property.1 (s.property.1.trans_le (le_max_left _ _)),
      (min_le_left _ _).trans_lt t.property.2⟩
  let f (q : ℝ) := F i (⟨clamp q,hclamp q⟩,θ)
  have hF : Continuous f := by
    apply (F i).continuous.comp
    exact ((continuous_const.min (continuous_const.max continuous_id)).subtype_mk _).prodMk
      continuous_const
  have ha (q : ℝ) (hq : q ∈ Icc s.val t.val) : clamp q=q := by
    simp only [clamp,max_eq_right hq.1,min_eq_right hq.2]
  have hs : f s.val = F i (s,θ) := by
    exact congrArg (fun u : Ioo a b => F i (u,θ)) (Subtype.ext (ha _ ⟨le_rfl,hst.le⟩))
  have ht : f t.val = F i (t,θ) := by
    exact congrArg (fun u : Ioo a b => F i (u,θ)) (Subtype.ext (ha _ ⟨hst.le,le_rfl⟩))
  have hbelow : f '' Ico s.val t.val ⊆ S := by
    rintro _ ⟨q,hq,rfl⟩
    change ‖P.eval (F i (⟨clamp q,hclamp q⟩,θ))‖ < Real.exp (n*t.val)
    rw [green_sheet_point_norm F he]
    change Real.exp (n*clamp q) < Real.exp (n*t.val)
    rw [ha q ⟨hq.1,hq.2.le⟩]
    exact Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left hq.2 hn)
  have hu : f '' Ico s.val t.val ⊆ U := by
    apply (isPreconnected_Ico.image f hF.continuousOn).subset_connectedComponentIn _ hbelow
    exact ⟨s.val,⟨le_rfl,hst⟩,hs⟩
  have hT : F i (t,θ) ∈ closure U := by
    apply closure_mono hu
    rw [← ht]
    exact image_closure_subset_closure_image hF
      (mem_image_of_mem f (by rw [closure_Ico hst.ne]; exact ⟨hst.le,le_rfl⟩))
  change F i (t,θ) ∈ frontier U
  refine ⟨hT,?_⟩
  intro hz
  have hlt : ‖P.eval (F i (t,θ))‖ < Real.exp (n*t.val) :=
    connectedComponentIn_subset S _ (interior_subset hz)
  rw [green_sheet_point_norm F he] at hlt
  exact (lt_irrefl _ hlt)

end Lemniscate22
#print axioms Lemniscate22.green_sheet_vertical_path_hits_upper_frontier
