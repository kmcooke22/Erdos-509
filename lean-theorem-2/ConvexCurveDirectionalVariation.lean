import ConvexProjectionNoThree
import PeriodicProjectionVariation
import Mathlib.Algebra.Field.Periodic
import Mathlib.Algebra.Order.ToIntervalMod

namespace Lemniscate22
open Set MeasureTheory Function
open scoped NNReal

theorem periodic_injOn_shifted_Ioc {α : Type*} {f : ℝ → α} {T a₀ : ℝ}
    (hT : 0<T) (hp : Periodic f T)
    (hi : InjOn f (Ioc a₀ (a₀+T))) (a : ℝ) :
    InjOn f (Ioc a (a+T)) := by
  intro x hx y hy hxy
  have E (t : ℝ) : f (toIocMod hT a₀ t) = f t := by
    have h := (hp.zsmul (toIocDiv hT a₀ t)) (toIocMod hT a₀ t)
    rw [toIocMod_add_toIocDiv_zsmul] at h
    exact h.symm
  have hM := hi (toIocMod_mem_Ioc hT a₀ x) (toIocMod_mem_Ioc hT a₀ y)
    ((E x).trans (hxy.trans (E y).symm))
  calc
    x = toIocMod hT a x := ((toIocMod_eq_self hT).mpr hx).symm
    _ = toIocMod hT a (toIocMod hT a₀ x) := (toIocMod_toIocMod hT a a₀ x).symm
    _ = toIocMod hT a (toIocMod hT a₀ y) := congrArg _ hM
    _ = y := (toIocMod_toIocMod hT a a₀ y).trans ((toIocMod_eq_self hT).mpr hy)

/-- Directional variation of a convex boundary is twice its width. -/
theorem convex_curve_integral_abs_deriv_eq_two_width {K : Set ℂ}
    (hK : IsCompact K) (hc : Convex ℝ K) (hn : (interior K).Nonempty)
    {γ : ℝ → ℂ} {T c : ℝ} (hT : 0<T) (hp : Periodic γ T)
    (hI : InjOn γ (Ioc c (c+T))) (hγ : range γ = frontier K)
    (θ : ℝ) {L : ℝ≥0} (hL : LipschitzWith L (fun t => planeProjection θ (γ t)))
    (s : ℝ) : (∫ t in s..s+T, |deriv (fun u => planeProjection θ (γ u)) t|) =
      2*planarWidth K θ := by
  let f := planeProjection θ
  let g (t : ℝ) := f (γ t)
  have hfp : Continuous f := continuous_planeProjection.comp (continuous_const.prodMk continuous_id)
  have hgp : Periodic g T := fun t => congrArg f (hp t)
  have hKn : K.Nonempty := Set.Nonempty.mono interior_subset hn
  obtain ⟨x,hx,hxs,hxm⟩ := hK.exists_sInf_image_eq_and_le hKn hfp.continuousOn
  obtain ⟨y,hy,hys,hym⟩ := hK.exists_sSup_image_eq_and_ge hKn hfp.continuousOn
  obtain ⟨z,hz,w,hw,he⟩ := planarWidth_attained_on_frontier hK hKn θ
  -- The maximum and minimum also occur on the frontier.
  have hzK : z ∈ K := hK.isClosed.closure_eq ▸ frontier_subset_closure hz
  have hwK : w ∈ K := hK.isClosed.closure_eq ▸ frontier_subset_closure hw
  have hwidth : planarWidth K θ = f y-f x := by
    change sSup (f '' K)-sInf (f '' K) = _
    rw [hys,hxs]
  have hZ (u : ℂ) (hu : u ∈ K) : f x ≤ f u ∧ f u ≤ f y := ⟨hxm u hu,hym u hu⟩
  have hEnds : (f z=f y ∧ f w=f x) ∨ (f z=f x ∧ f w=f y) := by
    rw [hwidth] at he
    change f y-f x = |f z-f w| at he
    rcases le_total (f w) (f z) with h|h
    · left
      rw [abs_of_nonneg (sub_nonneg.mpr h)] at he
      exact ⟨by linarith [(hZ z hzK).2,(hZ w hwK).1],
        by linarith [(hZ z hzK).2,(hZ w hwK).1]⟩
    · right
      rw [abs_of_nonpos (sub_nonpos.mpr h)] at he
      exact ⟨by linarith [(hZ z hzK).1,(hZ w hwK).2],
        by linarith [(hZ z hzK).1,(hZ w hwK).2]⟩
  have hminmax : (∃ a, g a = f x) ∧ (∃ b, g b = f y) := by
    rw [← hγ] at hz hw
    obtain ⟨u,hu⟩ := hz
    obtain ⟨v,hv⟩ := hw
    rcases hEnds with h|h
    · exact ⟨⟨v,(congrArg f hv).trans h.2⟩,⟨u,(congrArg f hu).trans h.1⟩⟩
    · exact ⟨⟨u,(congrArg f hu).trans h.1⟩,⟨v,(congrArg f hv).trans h.2⟩⟩
  obtain ⟨⟨a,ha⟩,⟨b₀,hb₀⟩⟩ := hminmax
  obtain ⟨b,hb,hbb⟩ := hgp.exists_mem_Ioc hT b₀ a
  have hgb : g b = f y := hbb.symm.trans hb₀
  have hRange (t : ℝ) : γ t ∈ frontier K := hγ ▸ mem_range_self t
  have hRangeK (t : ℝ) : γ t ∈ K := hK.isClosed.closure_eq ▸ frontier_subset_closure (hRange t)
  have A (t : ℝ) : g a ≤ g t := ha ▸ hxm _ (hRangeK t)
  have B (t : ℝ) : g t ≤ g b := hgb ▸ hym _ (hRangeK t)
  have C : g (a+T) = g a := hgp a
  have hinj := periodic_injOn_shifted_Ioc hT hp hI a
  have H2 {v : ℝ} (hlo : f x < v) (hhi : v < f y) {t₁ t₂ t₃ : ℝ}
      (ht₁ : t₁ ∈ Ioo a (a+T)) (ht₂ : t₂ ∈ Ioo a (a+T)) (ht₃ : t₃ ∈ Ioo a (a+T))
      (h12 : t₁<t₂) (h23 : t₂<t₃)
      (hg₁ : g t₁=v) (hg₂ : g t₂=v) (hg₃ : g t₃=v) : False := by
    have hn' {p q : ℝ} (hp' : p ∈ Ioo a (a+T)) (hq' : q ∈ Ioo a (a+T)) (hl : p<q) :
        γ p ≠ γ q := fun h => hl.ne
          (hinj (Ioo_subset_Ioc_self hp') (Ioo_subset_Ioc_self hq') h)
    exact no_three_projection_frontier_of_strict_level hK hc hn θ (hxs ▸ hlo) (hys ▸ hhi)
      (hRange t₁) (hRange t₂) (hRange t₃) hg₁ hg₂ hg₃
      (hn' ht₁ ht₂ h12) (hn' ht₂ ht₃ h23) (hn' ht₁ ht₃ (h12.trans h23))
  have hm : MonotoneOn g (Icc a b) := by
    apply monotoneOn_of_no_three_interior_hits hL.continuous.continuousOn
      (fun t _ => A t) (fun t _ => B t)
    intro v hv t₁ t₂ t₃ h₁ h₂ h₃ h₁₂ h₂₃ e₁ e₂ e₃
    exact H2 (ha ▸ hv.1) (hgb ▸ hv.2)
      ⟨h₁.1,h₁.2.trans_le hb.2⟩ ⟨h₂.1,h₂.2.trans_le hb.2⟩ ⟨h₃.1,h₃.2.trans_le hb.2⟩
      h₁₂ h₂₃ e₁ e₂ e₃
  have ha' : MonotoneOn (fun t => -g t) (Icc b (a+T)) := by
    apply monotoneOn_of_no_three_interior_hits (f := fun t => -g t)
      (hL.continuous.neg.continuousOn)
      (fun t _ => neg_le_neg (B t))
    · intro t _
      change -g t ≤ -g (a+T)
      rw [C]
      exact neg_le_neg (A t)
    · intro v hv t₁ t₂ t₃ h₁ h₂ h₃ h₁₂ h₂₃ e₁ e₂ e₃
      change -g b < v ∧ v < -g (a+T) at hv
      exact H2 (v := -v) (by linarith [hv.2,C,ha]) (by linarith [hv.1,hgb])
        ⟨hb.1.trans h₁.1,h₁.2⟩ ⟨hb.1.trans h₂.1,h₂.2⟩ ⟨hb.1.trans h₃.1,h₃.2⟩
        h₁₂ h₂₃ (by linarith) (by linarith) (by linarith)
  change (∫ t in s..s+T, |deriv g t|) = _
  rw [integral_abs_deriv_eq_two_width_of_monotone_arcs (g := g) hL hgp hb.1.le hb.2 hm
    (fun x hx y hy hxy => neg_le_neg_iff.mp (ha' hx hy hxy)), hwidth,hgb,ha]

end Lemniscate22
#print axioms Lemniscate22.convex_curve_integral_abs_deriv_eq_two_width
