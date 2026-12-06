import CompactCircumdisk
import Mathlib.Analysis.InnerProductSpace.Projection.Minimal

namespace Lemniscate22
open Set Metric
open scoped RealInnerProductSpace
noncomputable section

/-- An optimal centered disk cannot have all its contact points strictly
on one side of a line through the center. -/
theorem smallest_centered_disk_contact_direction
    {K : Set ℂ} (hK : IsCompact K) (hN : K.Nonempty) {R : ℝ} (hR : 0 < R)
    (hc : K ⊆ closedBall 0 R)
    (hmin : ∀ (c : ℂ) (r : ℝ), K ⊆ closedBall c r → R ≤ r) (v : ℂ) :
    ∃ z ∈ K, ‖z‖ = R ∧ ⟪z,v⟫ ≤ 0 := by
  by_contra! hpos
  obtain ⟨z,hz,hze,hupper⟩ := enclosingRadiusAt_attained hK hN (0:ℂ)
  have hRad : enclosingRadiusAt K (0:ℂ) = R :=
    le_antisymm (hze ▸ mem_closedBall.mp (hc hz)) (hmin _ _ (fun y hy => hupper y hy))
  let T := K ∩ {z : ℂ | ‖z‖ = R}
  have hT : IsCompact T := hK.inter_right (isClosed_eq continuous_norm continuous_const)
  have hTN : T.Nonempty := ⟨z,hz,by rwa [dist_zero_right,hRad] at hze⟩
  obtain ⟨a,ha,hη⟩ := hT.exists_isMinOn hTN (continuous_id.inner (𝕜 := ℝ) continuous_const).continuousOn
  let η : ℝ := ⟪a,v⟫
  have hηp : 0 < η := hpos a ha.1 ha.2
  let D := K ∩ {z : ℂ | ⟪z,v⟫ ≤ η/2}
  have hD : IsCompact D := hK.inter_right (isClosed_le (continuous_id.inner (𝕜 := ℝ) continuous_const) continuous_const)
  have hex : ∃ M : ℝ, M < R ∧ ∀ x ∈ D, ‖x‖ ≤ M := by
    by_cases hDN : D.Nonempty
    · obtain ⟨b,hb,hM⟩ := hD.exists_isMaxOn hDN continuous_norm.continuousOn
      have hbR : ‖b‖ ≤ R := mem_closedBall_zero_iff.mp (hc hb.1)
      have hbl : ‖b‖ < R := by
        refine lt_of_le_of_ne hbR ?_
        intro H
        have h := hη (show b ∈ T from ⟨hb.1,H⟩)
        have h' : ⟪b,v⟫ ≤ η/2 := hb.2
        change η ≤ ⟪b,v⟫ at h
        linarith
      exact ⟨‖b‖,hbl,fun x hx => hM hx⟩
    · exact ⟨0,hR,fun x hx => False.elim (hDN ⟨x,hx⟩)⟩
  obtain ⟨M,hMR,hM⟩ := hex
  let ε := min (η/(‖v‖^2+1)) ((R-M)/(‖v‖+1))/2
  have hε : 0 < ε := by dsimp [ε]; exact half_pos (lt_min (by positivity) (by positivity))
  have hε₁ : ε*(‖v‖^2+1) < η := by
    apply (lt_div_iff₀ (by positivity : 0 < ‖v‖^2+1)).mp
    have h := min_le_left (η/(‖v‖^2+1)) ((R-M)/(‖v‖+1))
    dsimp [ε] at hε ⊢
    linarith
  have hε₂ : ε*(‖v‖+1) < R-M := by
    apply (lt_div_iff₀ (by positivity : 0 < ‖v‖+1)).mp
    have h := min_le_right (η/(‖v‖^2+1)) ((R-M)/(‖v‖+1))
    dsimp [ε] at hε ⊢
    linarith
  have Hx (x : ℂ) (hx : x ∈ K) : dist x (ε • v) < R := by
    rw [dist_eq_norm]
    have hn : ‖ε • v‖ = ε*‖v‖ := by rw [norm_smul,Real.norm_eq_abs,abs_of_pos hε]
    by_cases hxD : x ∈ D
    · have h := hM x hxD
      have Q := norm_sub_le x (ε • v)
      rw [hn] at Q
      linarith
    · have hvx : η/2 < ⟪x,v⟫ := lt_of_not_ge (fun H => hxD ⟨hx,H⟩)
      have hxr := mem_closedBall_zero_iff.mp (hc hx)
      apply (sq_lt_sq₀ (norm_nonneg _) hR.le).mp
      rw [norm_sub_sq_real,real_inner_smul_right,hn]
      have H₁ : ‖x‖^2 ≤ R^2 := (sq_le_sq₀ (norm_nonneg _) hR.le).mpr hxr
      have H₂ : ε*‖v‖^2 < η := by linarith
      have H₃ := mul_lt_mul_of_pos_left H₂ hε
      have H₄ := mul_lt_mul_of_pos_left hvx hε
      nlinarith
  obtain ⟨w,hw,hwe,He⟩ := enclosingRadiusAt_attained hK hN (ε • v)
  have H := hmin (ε • v) _ (fun x hx => He x hx)
  exact (not_lt_of_ge H) (hwe ▸ Hx w hw)

/-- The convex hull of the contact points contains the center in its
closure, by nearest-point separation in the real Hilbert plane. -/
theorem smallest_centered_disk_contact_hull_closure
    {K : Set ℂ} (hK : IsCompact K) (hN : K.Nonempty) {R : ℝ} (hR : 0 < R)
    (hc : K ⊆ closedBall 0 R)
    (hmin : ∀ (c : ℂ) (r : ℝ), K ⊆ closedBall c r → R ≤ r) :
    (0:ℂ) ∈ closure (convexHull ℝ (K ∩ {z : ℂ | ‖z‖ = R})) := by
  let T := K ∩ {z : ℂ | ‖z‖ = R}
  let H := closure (convexHull ℝ T)
  have hTH : T ⊆ H := (subset_convexHull ℝ T).trans subset_closure
  obtain ⟨w,hw,hwr,_⟩ := smallest_centered_disk_contact_direction hK hN hR hc hmin 0
  have hHn : H.Nonempty := ⟨w,hTH ⟨hw,hwr⟩⟩
  have hHC : Convex ℝ H := (convex_convexHull ℝ T).closure
  obtain ⟨u,hu,he⟩ := exists_norm_eq_iInf_of_complete_convex hHn isClosed_closure.isComplete hHC (0:ℂ)
  by_contra h0
  have hune : u ≠ 0 := fun h => h0 (h ▸ hu)
  have hup : 0 < ‖u‖ := norm_pos_iff.mpr hune
  obtain ⟨z,hz,hzr,hzu⟩ := smallest_centered_disk_contact_direction hK hN hR hc hmin u
  have sep := (norm_eq_iInf_iff_real_inner_le_zero hHC hu).mp he z (hTH ⟨hz,hzr⟩)
  rw [zero_sub,inner_neg_left,inner_sub_right,real_inner_self_eq_norm_sq,real_inner_comm z u] at sep
  nlinarith [sq_pos_of_pos hup]

end
end Lemniscate22
#print axioms Lemniscate22.smallest_centered_disk_contact_direction
#print axioms Lemniscate22.smallest_centered_disk_contact_hull_closure
