import CircumdiskContact
import Mathlib.Analysis.Convex.Radon
import Mathlib.Topology.Sequences

namespace Lemniscate22
open Set Metric Filter
open scoped Topology
noncomputable section

/-- The failure of a disk of prescribed radius is detectable on three
points. Repetitions allow the one- and two-point cases without exceptions. -/
theorem no_cover_radius_has_triple {K : Set ℂ} (hN : K.Nonempty) {s : ℝ}
    (hn : ¬ ∃ c : ℂ, K ⊆ closedBall c s) :
    ∃ z : Fin 3 → ℂ, (∀ i, z i ∈ K) ∧ ¬ ∃ c : ℂ, ∀ i, z i ∈ closedBall c s := by
  classical
  by_contra! H
  let F (x : K) := closedBall (x : ℂ) s
  have hI : ∀ I : Finset K, I.card ≤ Module.finrank ℝ ℂ + 1 →
      (⋂ i ∈ I, F i).Nonempty := by
    intro I hI
    have h3 : Fintype.card I ≤ Fintype.card (Fin 3) := by
      simpa [Complex.finrank_real_complex] using hI
    let e := (Fintype.equivFin I).toEmbedding.trans (Fin.castLEEmb (by simpa using h3))
    obtain ⟨p,hp⟩ := hN
    let g : I → ℂ := fun i => (i.val : ℂ)
    let z : Fin 3 → ℂ := Function.extend e g (fun _ => p)
    have ext (i : I) : z (e i) = g i := e.injective.extend_apply g _ i
    have hz (i : Fin 3) : z i ∈ K := by
      by_cases hi : i ∈ range e
      · obtain ⟨j,rfl⟩ := hi
        rw [ext]
        exact j.val.property
      · rw [show z i = p from Function.extend_apply' g _ i hi]
        exact hp
    obtain ⟨c,hc⟩ := H z hz
    refine ⟨c,mem_iInter.mpr fun i => mem_iInter.mpr fun hi => ?_⟩
    have ht := hc (e ⟨i,hi⟩)
    rw [ext] at ht
    exact mem_closedBall.mpr (by rw [dist_comm]; exact mem_closedBall.mp ht)
  obtain ⟨c,hc⟩ := Convex.helly_theorem_compact' (𝕜 := ℝ) (F := F)
    (fun _ => convex_closedBall _ _) (fun _ => isCompact_closedBall _ _) hI
  apply hn
  refine ⟨c,?_⟩
  intro x hx
  have Hc := mem_iInter.mp hc ⟨x,hx⟩
  exact mem_closedBall.mpr (by rw [dist_comm]; exact mem_closedBall.mp Hc)

private theorem radiiApproach (R : ℝ) :
    Tendsto (fun n : ℕ => R - 1 / ((n:ℝ)+1)) atTop (𝓝 R) := by
  have H : Tendsto (fun n : ℕ => 1 / ((n:ℝ)+1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  simpa only [sub_zero] using (tendsto_const_nhds (x := R)).sub H

/-- For compact planar K, some triple realizes its exact minimum disk
radius. Apply compact Helly below the optimum, then take a limit. -/
theorem optimal_radius_has_triple {K : Set ℂ} (hK : IsCompact K) (hN : K.Nonempty)
    {R : ℝ} (hmin : ∀ (c : ℂ) (r : ℝ), K ⊆ closedBall c r → R ≤ r) :
    ∃ z : Fin 3 → ℂ, (∀ i,z i ∈ K) ∧
      ∀ (c : ℂ) (r : ℝ), (∀ i, z i ∈ closedBall c r) → R ≤ r := by
  let s (n : ℕ) : ℝ := R - 1 / ((n:ℝ)+1)
  have hs (n : ℕ) : s n < R := sub_lt_self R (by positivity)
  have H (n : ℕ) := no_cover_radius_has_triple hN (s := s n)
    (fun h => by obtain ⟨c,hc⟩ := h; exact (hs n).not_ge (hmin c _ hc))
  choose Z hZ hno using H
  let D := Set.pi (univ : Set (Fin 3)) (fun _ => K)
  have hD : IsCompact D := isCompact_univ_pi fun _ => hK
  have hZD (n : ℕ) : Z n ∈ D := fun i _ => hZ n i
  obtain ⟨z,hz,φ,hφ,ht⟩ := hD.tendsto_subseq hZD
  refine ⟨z,fun i => hz i (mem_univ _),?_⟩
  intro c r hr
  by_contra! hR
  let m := (r+R)/2
  have hm₁ : r < m := by dsimp [m]; linarith
  have hm₂ : m < R := by dsimp [m]; linarith
  have Hb : ∀ᶠ n in atTop, m < s (φ n) :=
    ((radiiApproach R).comp hφ.tendsto_atTop).eventually_const_lt hm₂
  have HQ (i : Fin 3) : ∀ᶠ n in atTop, dist (Z (φ n) i) c < m := by
    have hi : Tendsto (fun n => Z (φ n) i) atTop (𝓝 (z i)) := tendsto_pi_nhds.mp ht i
    have hi' : Tendsto (fun n => dist (Z (φ n) i) c) atTop (𝓝 (dist (z i) c)) :=
      (continuous_id.dist continuous_const).continuousAt.tendsto.comp hi
    exact hi'.eventually_lt_const ((mem_closedBall.mp (hr i)).trans_lt hm₁)
  have HH : ∀ᶠ n in atTop, ∀ i, dist (Z (φ n) i) c < m := by simpa using ((finite_univ : (univ : Set (Fin 3)).Finite).eventually_all.mpr (fun i _ => HQ i))
  obtain ⟨n,hn₁,hn₂⟩ := (Hb.and HH).exists
  exact hno (φ n) ⟨c,fun i => mem_closedBall.mpr ((hn₂ i).trans hn₁).le⟩

/-- At most three actual boundary contacts certify the centered smallest disk.
The center belongs to their convex hull, not just its closure. -/
theorem smallest_centered_disk_has_contact_triangle
    {K : Set ℂ} (hK : IsCompact K) (hN : K.Nonempty) {R : ℝ} (hR : 0 < R)
    (hc : K ⊆ closedBall 0 R)
    (hmin : ∀ (c : ℂ) (r : ℝ), K ⊆ closedBall c r → R ≤ r) :
    ∃ F : Finset ℂ, F.card ≤ 3 ∧ (↑F : Set ℂ) ⊆ (K ∩ {z : ℂ | ‖z‖ = R}) ∧
      (0:ℂ) ∈ convexHull ℝ (↑F : Set ℂ) := by
  classical
  obtain ⟨z,hz,hzmin⟩ := optimal_radius_has_triple hK hN hmin
  let A := range z
  have hF : A.Finite := finite_range z
  have hAz : A ⊆ K := by rintro _ ⟨i,rfl⟩; exact hz i
  let T := A ∩ {w : ℂ | ‖w‖ = R}
  have hT : T.Finite := hF.subset inter_subset_left
  have H := smallest_centered_disk_contact_hull_closure hF.isCompact
    (range_nonempty z) hR (hAz.trans hc) (fun c r h => hzmin c r (fun i => h (mem_range_self i)))
  have Hcl : IsClosed (convexHull ℝ T) := hT.isClosed_convexHull ℝ
  have H' : (0:ℂ) ∈ convexHull ℝ T := by rw [← Hcl.closure_eq]; exact H
  refine ⟨hT.toFinset,?_,?_,?_⟩
  · have hcard : hT.toFinset.card ≤ hF.toFinset.card :=
      Finset.card_le_card (fun x hx => hF.mem_toFinset.mpr (hT.mem_toFinset.mp hx).1)
    apply hcard.trans
    have heq : hF.toFinset = Finset.univ.image z := by
      ext x
      simp [A,hF.mem_toFinset]
    rw [heq]
    simpa using (Finset.card_image_le (s := (Finset.univ : Finset (Fin 3))) (f := z))
  · rw [hT.coe_toFinset]
    exact inter_subset_inter_left _ hAz
  · rwa [hT.coe_toFinset]


end
end Lemniscate22
#print axioms Lemniscate22.no_cover_radius_has_triple
#print axioms Lemniscate22.optimal_radius_has_triple
#print axioms Lemniscate22.smallest_centered_disk_has_contact_triangle
