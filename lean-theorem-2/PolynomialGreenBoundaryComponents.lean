import PolynomialGreenBoundaryCircle
import Mathlib.Topology.Connected.Clopen

namespace Lemniscate22
open Set Complex Polynomial Function
open scoped Polynomial
noncomputable section

theorem green_sheet_range_eq_period_image {a b : ℝ} {ι : Type*} [Finite ι]
    (F : ι → C(GreenStrip a b,ℂ)) (σ : Equiv.Perm ι)
    (hσ : ∀ i (r : Ioo a b) θ, F i (r,θ+2*Real.pi)=F (σ i) (r,θ))
    (i : ι) (t : Ioo a b) :
    let p := (minimalPeriod σ i:ℝ)*(2*Real.pi)
    range (fun θ => F i (t,θ)) = (fun θ => F i (t,θ)) '' Ioc 0 p := by
  let m := minimalPeriod σ i
  let p := (m : ℝ)*(2*Real.pi)
  let f (θ : ℝ) := F i (t,θ)
  have hm : 0<m := minimalPeriod_pos_of_mem_periodicPts (σ.injective.mem_periodicPts i)
  have hp : 0<p := mul_pos (by exact_mod_cast hm) (by positivity)
  have base : (σ^m) i=i := by
    rw [Equiv.Perm.coe_pow]
    exact isPeriodicPt_minimalPeriod σ i
  have per : Periodic f p := fun θ => (green_sheet_shift_nat F σ hσ i t θ m).trans (by rw [base])
  change range f = f '' Ioc 0 p
  refine antisymm ?_ (image_subset_range _ _)
  rintro z ⟨θ,rfl⟩
  let q := toIocMod hp 0 θ
  have hq : q ∈ Ioc 0 p := by simpa only [zero_add] using toIocMod_mem_Ioc hp 0 θ
  refine ⟨q,hq,?_⟩
  have eq := toIocMod_add_toIocDiv_zsmul hp 0 θ
  exact ((per.zsmul (toIocDiv hp 0 θ)) q).symm.trans (congrArg f eq)

theorem green_sheet_ranges_eq_of_intersection {P : ℂ[X]} {a b n : ℝ} {ι : Type*}
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hsep : ∀ s,Injective (fun i => F i s)) (σ : Equiv.Perm ι)
    (hσ : ∀ i (r : Ioo a b) θ, F i (r,θ+2*Real.pi)=F (σ i) (r,θ)) (t : Ioo a b)
    (i j : ι) {θ φ : ℝ} (eq : F i (t,θ)=F j (t,φ)) :
    range (fun θ => F i (t,θ)) = range (fun θ => F j (t,θ)) := by
  have H (u v : ι) {x y : ℝ} (hyx : y≤x) (e : F u (t,x) = F v (t,y)) :
      range (fun θ => F u (t,θ)) = range (fun θ => F v (t,θ)) := by
    have E : greenLevelTarget n t.val x = greenLevelTarget n t.val y := by
      have V := congrArg P.eval e
      rw [he,he] at V
      exact V
    obtain ⟨k,hk⟩ := green_target_eq_angle_diff_turn E
    have K0 : (0:ℝ)≤(k:ℝ) := by
      by_contra! h
      have M := mul_neg_of_neg_of_pos h (by positivity : 0<2*Real.pi)
      linarith
    have k0 : 0≤k := by exact_mod_cast K0
    have K : x=y+(k.toNat:ℝ)*(2*Real.pi) := by
      rw [← Int.cast_natCast,Int.toNat_of_nonneg k0]
      exact hk
    rw [K, green_sheet_shift_nat F σ hσ] at e
    have jEq := hsep (t,y) e
    have S (θ : ℝ) : F u (t,θ+(k.toNat:ℝ)*(2*Real.pi)) = F v (t,θ) := by
      rw [green_sheet_shift_nat F σ hσ,jEq]
    ext z
    constructor
    · rintro ⟨θ,rfl⟩
      refine ⟨θ-(k.toNat:ℝ)*(2*Real.pi),?_⟩
      simpa only [sub_add_cancel] using (S (θ-(k.toNat:ℝ)*(2*Real.pi))).symm
    · rintro ⟨θ,rfl⟩
      exact ⟨_,S θ⟩
  rcases le_total φ θ with h | h
  · exact H i j h eq
  · exact (H j i h eq.symm).symm

theorem finite_closed_disjoint_cover_component {X ι : Type*} [TopologicalSpace X] [Finite ι]
    (U : ι → Set X) (hcl : ∀ i,IsClosed (U i)) (hconn : ∀ i,IsPreconnected (U i))
    (hd : ∀ i j, U i=U j ∨ Disjoint (U i) (U j))
    (i : ι) {x : X} (hx : x ∈ U i) :
    connectedComponentIn (⋃ j,U j) x = U i := by
  let S := ⋃ j,U j
  have hsub : U i ⊆ S := subset_iUnion U i
  refine antisymm ?_ ((hconn i).subset_connectedComponentIn hx hsub)
  let V := ⋃ j : {j // U j≠U i}, U j.val
  have hV : IsClosed V := isClosed_iUnion_of_finite fun j => hcl j.val
  have hD : Disjoint (U i) V := by
    apply Set.disjoint_left.mpr
    intro z hz hz'
    obtain ⟨j,hj⟩ := mem_iUnion.mp hz'
    exact ((hd i j.val).resolve_left (fun h => j.2 h.symm)).le_bot ⟨hz,hj⟩
  have hcov : S ⊆ U i ∪ V := by
    intro z hz
    obtain ⟨j,hj⟩ := mem_iUnion.mp hz
    by_cases ee : U j = U i
    · exact Or.inl (ee ▸ hj)
    · exact Or.inr (mem_iUnion.mpr ⟨⟨j,ee⟩,hj⟩)
  have hc : IsPreconnected (connectedComponentIn S x) := isPreconnected_connectedComponentIn
  have hchoice := isPreconnected_iff_subset_of_disjoint_closed.mp hc (U i) V (hcl i) hV
    ((connectedComponentIn_subset _ _).trans hcov) (by rw [hD.inter_eq,inter_empty])
  exact hchoice.resolve_right (fun g => (Set.disjoint_left.mp hD hx)
    (g (mem_connectedComponentIn (hsub hx))))

theorem green_sheet_ranges_cover_level {P : ℂ[X]} {a b n : ℝ} {ι : Type*}
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hfull : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z) (t : Ioo a b) :
    (⋃ i, range (fun θ => F i (t,θ))) = {z : ℂ | ‖P.eval z‖ = Real.exp (n*t.val)} := by
  ext z
  constructor
  · rintro hz
    obtain ⟨i,θ,rfl⟩ := mem_iUnion.mp hz
    change ‖P.eval (F i (t,θ))‖ = Real.exp (n*t.val)
    rw [he i (t,θ)]
    change ‖cexp (((n*t.val:ℝ):ℂ)+(θ:ℂ)*I)‖ = _
    simp [Complex.norm_exp, Complex.mul_re]
  · intro hz
    have h : ‖P.eval z‖ = Real.exp (n*t.val) := hz
    have hnz : P.eval z ≠ 0 := norm_ne_zero_iff.mp (h ▸ (Real.exp_pos _).ne')
    let θ := (P.eval z).log.im
    have E : (P.eval z).log = ((n*t.val:ℝ):ℂ)+(θ:ℂ)*I := by
      apply Complex.ext
      · simp [Complex.log_re,Complex.mul_re,h,Real.log_exp]
      · simp [θ,Complex.mul_im]
    have B : P.eval z = greenStripTarget n a b (t,θ) := by
      change P.eval z = greenLevelTarget n t.val θ
      unfold greenLevelTarget
      rw [← E,Complex.exp_log hnz]
    obtain ⟨i,hi⟩ := hfull (t,θ) z B
    exact mem_iUnion.mpr ⟨i,θ,hi⟩

/-- Every connected component of an actual regular norm level is a
Jordan curve obtained from precisely one least-return branch. -/
theorem polynomial_regular_level_components_are_circles (P : ℂ[X]) (hd : 0<P.natDegree)
    {a b n : ℝ} (s₀ : GreenStrip a b)
    (hreg : ∀ s : GreenStrip a b, ∀ z : ℂ,
      P.eval z=greenStripTarget n a b s → P.derivative.eval z≠0)
    (t : Ioo a b) {z : ℂ} (hz : ‖P.eval z‖ = Real.exp (n*t.val)) :
    ∃ p : ℝ, 0 < p ∧ ∃ γ : C(AddCircle p,ℂ), Injective γ ∧
      range γ = connectedComponentIn {w : ℂ | ‖P.eval w‖ = Real.exp (n*t.val)} z := by
  classical
  obtain ⟨F,_,he,hi,hf⟩ := polynomial_green_strip_sheets P s₀ hreg
  obtain ⟨σ,hσ⟩ := polynomial_green_strip_monodromy P s₀ hreg F he hi hf
  let ι := {w : ℂ // P.eval w=greenStripTarget n a b s₀}
  letI : Finite ι := polynomial_green_fiber_finite P hd _
  let U (i : ι) := range (fun θ => F i (t,θ))
  have cov : (⋃ j,U j) = {w : ℂ | ‖P.eval w‖ = Real.exp (n*t.val)} :=
    green_sheet_ranges_cover_level F he hf t
  have hγ (i : ι) : ∃ p : ℝ, 0<p ∧ ∃ γ : C(AddCircle p,ℂ), Injective γ ∧ range γ=U i := by
    let p := (minimalPeriod σ i:ℝ)*(2*Real.pi)
    have hm : 0 < minimalPeriod σ i :=
      minimalPeriod_pos_of_mem_periodicPts (σ.injective.mem_periodicPts i)
    have hp : 0<p := mul_pos (by exact_mod_cast hm) (by positivity)
    obtain ⟨γ,hinj,hr⟩ := green_sheet_closed_boundary_circle F he hi σ hσ i t
    exact ⟨p,hp,γ,hinj,hr.trans (green_sheet_range_eq_period_image F σ hσ i t).symm⟩
  have hcl (i : ι) : IsClosed (U i) := by
    obtain ⟨p,hp,γ,_,r⟩ := hγ i
    letI : Fact (0<p) := ⟨hp⟩
    rw [← r]
    exact (isCompact_range γ.continuous).isClosed
  have hc (i : ι) : IsPreconnected (U i) :=
    isPreconnected_range ((F i).continuous.comp (continuous_const.prodMk continuous_id))
  have hD (i j : ι) : U i=U j ∨ Disjoint (U i) (U j) := by
    by_cases h : Disjoint (U i) (U j)
    · exact Or.inr h
    · left
      rcases not_disjoint_iff_nonempty_inter.mp h with ⟨w,⟨θ,hθ⟩,⟨φ,hφ⟩⟩
      exact green_sheet_ranges_eq_of_intersection F he hi σ hσ t i j (hθ.trans hφ.symm)
  have hZ : z ∈ ⋃ j,U j := cov ▸ hz
  obtain ⟨i,hzi⟩ := mem_iUnion.mp hZ
  obtain ⟨p,hp,γ,hinj,hr⟩ := hγ i
  refine ⟨p,hp,γ,hinj,?_⟩
  rw [← cov,finite_closed_disjoint_cover_component U hcl hc hD i hzi]
  exact hr

end
end Lemniscate22
#print axioms Lemniscate22.green_sheet_ranges_cover_level
#print axioms Lemniscate22.finite_closed_disjoint_cover_component

#print axioms Lemniscate22.polynomial_regular_level_components_are_circles
