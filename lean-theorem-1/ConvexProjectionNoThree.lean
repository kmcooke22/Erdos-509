import ConvexSliceTwoHits
import CompactPlanarWidth
import Mathlib.Topology.Algebra.GroupWithZero

namespace Lemniscate22
open Set Complex

private theorem no_three_re_frontier_of_strict_level {K : Set ℂ}
    (hK : IsCompact K) (hc : Convex ℝ K) (hn : (interior K).Nonempty) {u : ℝ}
    (hlo : sInf (Complex.re '' K) < u) (hhi : u < sSup (Complex.re '' K))
    {x y z : ℂ} (hx : x ∈ frontier K) (hy : y ∈ frontier K) (hz : z ∈ frontier K)
    (hxr : x.re = u) (hyr : y.re = u) (hzr : z.re = u)
    (hne₁ : x ≠ y) (hne₂ : y ≠ z) (hne₃ : x ≠ z) : False := by
  have hKn : K.Nonempty := Set.Nonempty.mono interior_subset hn
  obtain ⟨p,hp⟩ := hn
  obtain ⟨v,hv,hv',_⟩ := hK.exists_sInf_image_eq_and_le hKn
    Complex.continuous_re.continuousOn
  obtain ⟨w,hw,hw',_⟩ := hK.exists_sSup_image_eq_and_ge hKn
    Complex.continuous_re.continuousOn
  obtain ⟨q,hq,hqr⟩ := exists_interior_on_strict_real_slice hc hp hv hw
    (hv' ▸ hlo) (hw' ▸ hhi)
  have H {a b c : ℂ} (ha : a ∈ frontier K) (hb : b ∈ frontier K)
      (hcr : c ∈ frontier K) (ha' : a.re=u) (hb' : b.re=u) (hc' : c.re=u)
      (hab : a.im < b.im) (hbc : b.im < c.im) : False :=
    no_three_convex_frontier_hits_of_interior_on_slice hc hq ha hb hcr
      (ha'.trans hb'.symm) (hb'.trans hc'.symm) (hqr.trans hb'.symm) hab hbc
  have hI₁ : x.im ≠ y.im := fun h => hne₁ (Complex.ext (hxr.trans hyr.symm) h)
  have hI₂ : y.im ≠ z.im := fun h => hne₂ (Complex.ext (hyr.trans hzr.symm) h)
  have hI₃ : x.im ≠ z.im := fun h => hne₃ (Complex.ext (hxr.trans hzr.symm) h)
  rcases lt_or_gt_of_ne hI₁ with hxy|hyx
  · rcases lt_or_gt_of_ne hI₂ with hyz|hzy
    · exact H hx hy hz hxr hyr hzr hxy hyz
    · rcases lt_or_gt_of_ne hI₃ with hxz|hzx
      · exact H hx hz hy hxr hzr hyr hxz hzy
      · exact H hz hx hy hzr hxr hyr hzx hxy
  · rcases lt_or_gt_of_ne hI₃ with hxz|hzx
    · exact H hy hx hz hyr hxr hzr hyx hxz
    · rcases lt_or_gt_of_ne hI₂ with hyz|hzy
      · exact H hy hz hx hyr hzr hxr hyz hzx
      · exact H hz hy hx hzr hyr hxr hzy hyx

theorem no_three_projection_frontier_of_strict_level {K : Set ℂ}
    (hK : IsCompact K) (hc : Convex ℝ K) (hn : (interior K).Nonempty) (θ : ℝ) {u : ℝ}
    (hlo : sInf (planeProjection θ '' K) < u) (hhi : u < sSup (planeProjection θ '' K))
    {x y z : ℂ} (hx : x ∈ frontier K) (hy : y ∈ frontier K) (hz : z ∈ frontier K)
    (hxr : planeProjection θ x = u) (hyr : planeProjection θ y = u)
    (hzr : planeProjection θ z = u) (hne₁ : x ≠ y) (hne₂ : y ≠ z) (hne₃ : x ≠ z) :
    False := by
  let e := Homeomorph.mulLeft₀ (Complex.exp ((θ:ℂ)*I)) (Complex.exp_ne_zero _)
  let T := e '' K
  let l : ℂ →ₗ[ℝ] ℂ :=
    { toFun := e
      map_add' := fun a b => by change _ * (a+b) = _; exact mul_add _ _ _
      map_smul' := fun r a => by
        change Complex.exp ((θ:ℂ)*I)*(r • a) = r • (Complex.exp ((θ:ℂ)*I)*a)
        simp only [Complex.real_smul]
        ring }
  have ht : Convex ℝ T := hc.linear_image l
  have hti : (interior T).Nonempty := by
    change (interior (e '' K)).Nonempty
    rw [← e.image_interior]
    exact hn.image _
  have hp (w : ℂ) : Complex.re (e w) = planeProjection θ w := by
    change (Complex.exp ((θ:ℂ)*I) * w).re = (w * Complex.exp ((θ:ℂ)*I)).re
    rw [mul_comm]
  have hi : Complex.re '' T = planeProjection θ '' K := by
    rw [show T = e '' K from rfl,image_image]
    congr 1
    exact funext hp
  have hfr {w : ℂ} (hw : w ∈ frontier K) : e w ∈ frontier T := by
    change e w ∈ frontier (e '' K)
    rw [← e.image_frontier]
    exact mem_image_of_mem _ hw
  exact no_three_re_frontier_of_strict_level (hK.image e.continuous) ht hti
    (by rw [hi]; exact hlo) (by rw [hi]; exact hhi)
    (hfr hx) (hfr hy) (hfr hz) ((hp x).trans hxr) ((hp y).trans hyr) ((hp z).trans hzr)
    (e.injective.ne hne₁) (e.injective.ne hne₂) (e.injective.ne hne₃)

end Lemniscate22
#print axioms Lemniscate22.no_three_projection_frontier_of_strict_level
