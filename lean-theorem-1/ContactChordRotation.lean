import FavardActualCut
import ContactTriangleMeasures
import Mathlib.Analysis.Complex.Isometry

namespace Lemniscate22
open Set Complex MeasureTheory
open scoped ENNReal
noncomputable section

/-- A circular chord can be rotated to have equal real coordinates
and opposite imaginary endpoints. -/
theorem unit_chord_rotation {u v : ℂ} (hu : ‖u‖=1) (hv : ‖v‖=1) (hne : u≠v) :
    ∃ (e : ℂ ≃ₗᵢ[ℝ] ℂ) (d c : ℝ), 0<c ∧ d^2+c^2=1 ∧
      e u = (⟨d,-c⟩:ℂ) ∧ e v = (⟨d,c⟩:ℂ) := by
  let q := (v-u)/2
  have hq : q≠0 := div_ne_zero (sub_ne_zero.mpr hne.symm) (by norm_num)
  let c := ‖q‖
  have hc : 0<c := norm_pos_iff.mpr hq
  let m : ℂ := I*(c:ℂ)/q
  have hm : ‖m‖=1 := by
    unfold m
    rw [norm_div,norm_mul,norm_I, one_mul,norm_real,Real.norm_eq_abs,abs_of_pos hc]
    exact div_self (norm_ne_zero_iff.mpr hq)
  let e := rotation (⟨m,mem_sphere_zero_iff_norm.mpr hm⟩ : Circle)
  have hdiff : e v-e u = I*((2*c:ℝ):ℂ) := by
    change m*v-m*u=_
    rw [← mul_sub]
    have HQ : v-u = q*2 := by unfold q; ring
    rw [HQ]
    unfold m
    push_cast
    field_simp [hq]
    <;> ring
  have hre : (e v).re = (e u).re := by
    have H := congrArg Complex.re hdiff
    simp [Complex.sub_re,Complex.mul_re] at H
    linarith
  have him : (e v).im - (e u).im = 2*c := by
    simpa [Complex.sub_im,Complex.mul_im] using congrArg Complex.im hdiff
  have hvE : (e v).re^2+(e v).im^2=1 := by
    have N := congrArg (fun a : ℝ => a^2) ((e.norm_map v).trans hv)
    rw [← Complex.normSq_eq_norm_sq,Complex.normSq_apply] at N
    simpa [pow_two] using N
  have huE : (e u).re^2+(e u).im^2=1 := by
    have N := congrArg (fun a : ℝ => a^2) ((e.norm_map u).trans hu)
    rw [← Complex.normSq_eq_norm_sq,Complex.normSq_apply] at N
    simpa [pow_two] using N
  have himsum : (e v).im+(e u).im=0 := by
    have D : ((e v).im+(e u).im)*((e v).im-(e u).im) = 0 := by
      rw [hre] at hvE
      nlinarith [hvE,huE]
    exact (mul_eq_zero.mp D).resolve_right (by rw [him]; positivity)
  have hmu : (e u).im = -c := by linarith
  have hmv : (e v).im = c := by linarith
  refine ⟨e,(e u).re,c,hc,?_,?_,?_⟩
  · nlinarith [huE]
  · exact Complex.ext rfl hmu
  · exact Complex.ext hre hmv

/-- The oriented chord facing away from the omitted contact puts the
omitted vertex strictly to its left. The origin being in the contact
triangle forces the chord coordinate to be nonnegative. -/
theorem triangle_chord_rotation (b : AffineBasis (Fin 3) ℝ ℂ)
    (hv : ∀ i, ‖b i‖=1) (h0 : (0:ℂ) ∈ convexHull ℝ (range b))
    {i j k : Fin 3} (hij : i≠j) (hik : i≠k) (hjk : j≠k) :
    ∃ (e : ℂ ≃ₗᵢ[ℝ] ℂ) (d c : ℝ), 0≤d ∧ 0<c ∧ d^2+c^2=1 ∧ (e (b i)).re<d ∧
      ((e (b j) = (⟨d,-c⟩:ℂ) ∧ e (b k) = (⟨d,c⟩:ℂ)) ∨
       (e (b j) = (⟨d,c⟩:ℂ) ∧ e (b k) = (⟨d,-c⟩:ℂ))) := by
  obtain ⟨e,d,c,hc,hdc,hj,hk⟩ := unit_chord_rotation (hv j) (hv k)
    (fun H => hjk (b.ind.injective H))
  have hre (e : ℂ ≃ₗᵢ[ℝ] ℂ) (d : ℝ) (hi : (e (b i)).re<d)
      (hj : (e (b j)).re=d) (hk : (e (b k)).re=d) : 0≤d := by
    let f : ℂ →ₗ[ℝ] ℝ := reCLM.toLinearMap ∘ₗ e.toLinearEquiv.toLinearMap
    have HF : convexHull ℝ (range b) ⊆ {z | f z ≤ d} := by
      apply convexHull_min _ (convex_halfSpace_le f.isLinear d)
      rintro _ ⟨l,rfl⟩
      have H : l=i ∨ l=j ∨ l=k := by
        have hij' : i.val≠j.val := fun e => hij (Fin.ext e)
        have hik' : i.val≠k.val := fun e => hik (Fin.ext e)
        have hjk' : j.val≠k.val := fun e => hjk (Fin.ext e)
        by_contra! h
        have a : l.val≠i.val := fun e => h.1 (Fin.ext e)
        have b : l.val≠j.val := fun e => h.2.1 (Fin.ext e)
        have c : l.val≠k.val := fun e => h.2.2 (Fin.ext e)
        omega
      change (e (b l)).re≤d
      rcases H with rfl|rfl|rfl
      · exact hi.le
      · exact hj.le
      · exact hk.le
    have Q : f 0≤d := HF h0
    simpa only [map_zero] using Q
  have hNe : (e (b i)).re≠d := by
    intro h
    have H : (e (b i)).re^2+(e (b i)).im^2=1 := by
      have N := congrArg (fun a : ℝ => a^2) ((e.norm_map (b i)).trans (hv i))
      rw [← Complex.normSq_eq_norm_sq,Complex.normSq_apply] at N
      simpa [pow_two] using N
    rw [h] at H
    have Hmul : ((e (b i)).im-c)*((e (b i)).im+c)=0 := by nlinarith
    rcases mul_eq_zero.mp Hmul with hp|hp
    · apply hik
      apply b.ind.injective
      apply e.injective
      apply Complex.ext
      · simpa only [hk] using h
      · simp only [hk]; linarith
    · apply hij
      apply b.ind.injective
      apply e.injective
      apply Complex.ext
      · simpa only [hj] using h
      · simp only [hj]; linarith
  rcases lt_or_gt_of_ne hNe with hlt|hgt
  · exact ⟨e,d,c,hre e d hlt (congrArg Complex.re hj) (congrArg Complex.re hk),hc,hdc,hlt,Or.inl ⟨hj,hk⟩⟩
  · let E := e.trans (LinearIsometryEquiv.neg ℝ (E := ℂ))
    have HE (z : ℂ) : E z = -e z := rfl
    have Hi : (E (b i)).re < -d := by rw [HE,Complex.neg_re]; linarith
    have Hj : E (b j) = (⟨-d,c⟩:ℂ) := by rw [HE,hj]; apply Complex.ext <;> simp
    have Hk : E (b k) = (⟨-d,-c⟩:ℂ) := by rw [HE,hk]; apply Complex.ext <;> simp
    exact ⟨E,-d,c,hre E (-d) Hi (congrArg Complex.re Hj) (congrArg Complex.re Hk),
      hc,by nlinarith,Hi,Or.inr ⟨Hj,Hk⟩⟩

end
end Lemniscate22
#print axioms Lemniscate22.unit_chord_rotation
#print axioms Lemniscate22.triangle_chord_rotation
