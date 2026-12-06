import PolynomialGreenMonodromy
import PolynomialGreenFluxInequality
import Mathlib.Topology.Instances.AddCircle.Defs

namespace Lemniscate22
open Set Complex Polynomial Function
open scoped Polynomial
noncomputable section

theorem green_target_eq_angle_diff_turn {n t θ φ : ℝ}
    (he : greenLevelTarget n t θ = greenLevelTarget n t φ) :
    ∃ k : ℤ, θ = φ + (k:ℝ)*(2*Real.pi) := by
  obtain ⟨k,hk⟩ := Complex.exp_eq_exp_iff_exists_int.mp he
  refine ⟨k,?_⟩
  have H := congrArg Complex.im hk
  simp [Complex.add_im, Complex.mul_im, Complex.mul_re] at H
  linarith

theorem green_sheet_injOn_one_cycle {P : ℂ[X]} {a b n : ℝ} {ι : Type*}
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hsep : ∀ s,Injective (fun i => F i s)) (σ : Equiv.Perm ι)
    (hσ : ∀ i (r : Ioo a b) θ, F i (r,θ+2*Real.pi)=F (σ i) (r,θ))
    (i : ι) (t : Ioo a b) :
    InjOn (fun θ => F i (t,θ)) (Ioc 0 ((minimalPeriod σ i:ℝ)*(2*Real.pi))) := by
  let m := minimalPeriod σ i
  have H (x y : ℝ) (hx : x ∈ Ioc 0 ((m:ℝ)*(2*Real.pi)))
      (hy : y ∈ Ioc 0 ((m:ℝ)*(2*Real.pi))) (hxy : x≤y)
      (e : F i (t,y) = F i (t,x)) : x=y := by
    have E : greenLevelTarget n t.val y = greenLevelTarget n t.val x := by
      have V := congrArg P.eval e
      rw [he,he] at V
      exact V
    obtain ⟨k,hk⟩ := green_target_eq_angle_diff_turn E
    have K0 : (0:ℝ)≤(k:ℝ) := by
      by_contra! h
      have M := mul_neg_of_neg_of_pos h (by positivity : 0<2*Real.pi)
      linarith
    have k0 : 0≤k := by exact_mod_cast K0
    have K : y=x+(k.toNat:ℝ)*(2*Real.pi) := by
      rw [← Int.cast_natCast, Int.toNat_of_nonneg k0]
      exact hk
    have Kl : k.toNat<m := by
      by_contra! h
      have B : (m:ℝ)≤(k.toNat:ℝ) := by exact_mod_cast h
      have B' := mul_le_mul_of_nonneg_right B (by positivity : 0≤2*Real.pi)
      linarith [hx.1,hy.2]
    rw [K,green_sheet_shift_nat F σ hσ] at e
    have period : IsPeriodicPt σ k.toNat i := by
      have Q := hsep (t,x) e
      change (⇑σ)^[k.toNat] i = i
      rw [← Equiv.Perm.coe_pow]
      exact Q
    have kzero := period.eq_zero_of_lt_minimalPeriod Kl
    exact (by simpa [kzero] using K : y=x).symm
  intro x hx y hy e
  rcases le_total x y with h | h
  · exact H x y hx hy h e.symm
  · exact (H y x hy hx h e).symm

/-- Following one sheet until its least return gives an embedded circle,
not merely a closed walk. -/
theorem green_sheet_closed_boundary_circle {P : ℂ[X]} {a b n : ℝ} {ι : Type*} [Finite ι]
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hsep : ∀ s,Injective (fun i => F i s)) (σ : Equiv.Perm ι)
    (hσ : ∀ i (r : Ioo a b) θ, F i (r,θ+2*Real.pi)=F (σ i) (r,θ))
    (i : ι) (t : Ioo a b) :
    let p := (minimalPeriod σ i:ℝ)*(2*Real.pi)
    ∃ γ : C(AddCircle p,ℂ), Injective γ ∧
      range γ = (fun θ => F i (t,θ)) '' Ioc 0 p := by
  let m := minimalPeriod σ i
  let p := (m:ℝ)*(2*Real.pi)
  have hm : 0<m := minimalPeriod_pos_of_mem_periodicPts (σ.injective.mem_periodicPts i)
  have hp : 0<p := by
    unfold p
    exact mul_pos (by exact_mod_cast hm) (by positivity)
  letI : Fact (0<p) := ⟨hp⟩
  let f (θ : ℝ) := F i (t,θ)
  have hf : Continuous f := (F i).continuous.comp (continuous_const.prodMk continuous_id)
  have base : (σ^m) i=i := by
    rw [Equiv.Perm.coe_pow]
    exact isPeriodicPt_minimalPeriod σ i
  have ep : f 0=f p := by
    change F i (t,0)= F i (t,(m:ℝ)*(2*Real.pi))
    rw [← zero_add ((m:ℝ)*(2*Real.pi)), green_sheet_shift_nat F σ hσ,base]
  let γ : C(AddCircle p,ℂ) := ⟨AddCircle.liftIoc p 0 f,
    AddCircle.liftIoc_zero_continuous ep hf.continuousOn⟩
  let e := AddCircle.equivIoc p 0
  have Ei (x : Ioc 0 (0+p)) : γ (e.symm x) = f x := by
    change f ((e (e.symm x)).val) = f x
    rw [Equiv.apply_symm_apply]
  have Ej (x : AddCircle p) : γ x = f (e x) := by
    simpa only [Equiv.symm_apply_apply] using Ei (e x)
  have inj : Injective γ := by
    intro x y h
    rw [Ej,Ej] at h
    apply e.injective
    exact Subtype.ext (green_sheet_injOn_one_cycle F he hsep σ hσ i t
      (by simpa only [zero_add] using (e x).2) (by simpa only [zero_add] using (e y).2) h)
  refine ⟨γ,inj,?_⟩
  ext z
  constructor
  · rintro ⟨x,rfl⟩
    exact ⟨e x,by simpa only [zero_add] using (e x).2,(Ej x).symm⟩
  · rintro ⟨x,hx,rfl⟩
    let u : Ioc 0 (0+p) := ⟨x,by simpa only [zero_add] using hx⟩
    exact ⟨e.symm u,Ei u⟩

end
end Lemniscate22
#print axioms Lemniscate22.green_sheet_closed_boundary_circle
