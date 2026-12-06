import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic

namespace Lemniscate22
open Set Complex

private theorem complex_mem_openSegment_of_real_eq_of_im_between
    {x y z : ℂ} (hxy : x.re = y.re) (hyz : y.re = z.re)
    (h₁ : x.im < y.im) (h₂ : y.im < z.im) : y ∈ openSegment ℝ x z := by
  let b := (y.im-x.im)/(z.im-x.im)
  have hden : 0 < z.im-x.im := by linarith
  have hb : 0<b := div_pos (by linarith) hden
  have hb1 : b < 1 := by rw [show b = _ from rfl,div_lt_iff₀ hden,one_mul]; linarith
  refine ⟨1-b,b,by linarith,hb,by ring,?_⟩
  apply Complex.ext
  · rw [Complex.add_re,Complex.smul_re,Complex.smul_re,hxy,← hyz]
    ring
  · rw [Complex.add_im,Complex.smul_im,Complex.smul_im]
    have H : b*(z.im-x.im)=y.im-x.im := div_mul_cancel₀ _ hden.ne'
    linear_combination H

/-- If a vertical slice contains an interior point, three distinct
boundary hits are impossible. The middle hit would lie on an open segment
from the interior point to one of the extreme hits. -/
theorem no_three_convex_frontier_hits_of_interior_on_slice
    {K : Set ℂ} (hc : Convex ℝ K) {p x y z : ℂ}
    (hp : p ∈ interior K) (hx : x ∈ frontier K) (hy : y ∈ frontier K)
    (hz : z ∈ frontier K)
    (hxre : x.re = y.re) (hzre : y.re = z.re) (hpre : p.re = y.re)
    (hxy : x.im < y.im) (hyz : y.im < z.im) : False := by
  have hyout := (show y ∈ closure K \ interior K from hy).2
  apply hyout
  rcases lt_trichotomy p.im y.im with h|h|h
  · exact hc.openSegment_interior_closure_subset_interior hp (frontier_subset_closure hz)
      (complex_mem_openSegment_of_real_eq_of_im_between hpre hzre h hyz)
  · have H : p = y := Complex.ext hpre h
    exact H ▸ hp
  · exact hc.openSegment_closure_interior_subset_interior (frontier_subset_closure hx) hp
      (complex_mem_openSegment_of_real_eq_of_im_between hxre hpre.symm hxy h)

/-- Every projection strictly between two points of a convex body is
attained by an interior point, provided the body has interior. -/
theorem exists_interior_on_strict_real_slice {K : Set ℂ} (hc : Convex ℝ K)
    {p x z : ℂ} (hp : p ∈ interior K) (hx : x ∈ K) (hz : z ∈ K)
    {u : ℝ} (hxu : x.re < u) (huz : u < z.re) :
    ∃ q ∈ interior K, q.re = u := by
  rcases lt_trichotomy p.re u with h|h|h
  · let b := (u-p.re)/(z.re-p.re)
    have hden : 0 < z.re-p.re := by linarith
    have hb : 0 < b := div_pos (by linarith) hden
    have hb1 : b < 1 := by
      dsimp [b]
      rw [div_lt_iff₀ hden,one_mul]
      linarith
    let q : ℂ := (1-b) • p + b • z
    have hq : q ∈ openSegment ℝ p z := ⟨1-b,b,by linarith,hb,by ring,rfl⟩
    refine ⟨q,hc.openSegment_interior_self_subset_interior hp hz hq,?_⟩
    dsimp only [q]
    rw [Complex.add_re,Complex.smul_re,Complex.smul_re]
    have H : b*(z.re-p.re)=u-p.re := div_mul_cancel₀ _ hden.ne'
    linear_combination H
  · exact ⟨p,hp,h⟩
  · let b := (u-x.re)/(p.re-x.re)
    have hden : 0 < p.re-x.re := by linarith
    have hb : 0 < b := div_pos (by linarith) hden
    have hb1 : b < 1 := by
      dsimp [b]
      rw [div_lt_iff₀ hden,one_mul]
      linarith
    let q : ℂ := (1-b) • x + b • p
    have hq : q ∈ openSegment ℝ x p := ⟨1-b,b,by linarith,hb,by ring,rfl⟩
    refine ⟨q,hc.openSegment_self_interior_subset_interior hx hp hq,?_⟩
    dsimp only [q]
    rw [Complex.add_re,Complex.smul_re,Complex.smul_re]
    have H : b*(p.re-x.re)=u-x.re := div_mul_cancel₀ _ hden.ne'
    linear_combination H

end Lemniscate22
#print axioms Lemniscate22.no_three_convex_frontier_hits_of_interior_on_slice

#print axioms Lemniscate22.exists_interior_on_strict_real_slice
