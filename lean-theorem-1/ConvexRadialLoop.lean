import Mathlib.Analysis.Convex.GaugeRescale
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic

namespace Lemniscate22
open Set Complex Metric Filter
open scoped NNReal Topology

noncomputable section

def unitCircleTrace (t : ℝ) : ℂ := Complex.exp ((t:ℂ)*I)

theorem unitCircleTrace_norm (t : ℝ) : ‖unitCircleTrace t‖ = 1 := by
  simp [unitCircleTrace, Complex.norm_exp, Complex.mul_re]

theorem unitCircleTrace_deriv (t : ℝ) :
    HasDerivAt unitCircleTrace (I * unitCircleTrace t) t := by
  unfold unitCircleTrace
  simpa only [Complex.ofRealCLM_apply,Complex.ofReal_one,one_mul,mul_one,mul_comm] using
    (((Complex.ofRealCLM.hasDerivAt (x := t)).mul_const I).cexp)

theorem unitCircleTrace_lipschitz : LipschitzWith 1 unitCircleTrace := by
  apply lipschitzWith_of_nnnorm_deriv_le (fun x => (unitCircleTrace_deriv x).differentiableAt)
  intro x
  rw [(unitCircleTrace_deriv x).deriv]
  change ‖I * unitCircleTrace x‖ ≤ (1:ℝ)
  simp [norm_mul,unitCircleTrace_norm]

theorem unitCircleTrace_periodic : Function.Periodic unitCircleTrace (2*Real.pi) := by
  intro t
  unfold unitCircleTrace
  rw [Complex.ofReal_add,add_mul,Complex.exp_add]
  have H : Complex.exp (((2*Real.pi:ℝ):ℂ)*I) = 1 := by
    push_cast
    exact Complex.exp_two_pi_mul_I
  rw [H,mul_one]

theorem unitCircleTrace_closes : unitCircleTrace (-Real.pi) = unitCircleTrace Real.pi := by
  unfold unitCircleTrace
  rw [Complex.ofReal_neg,neg_mul,Complex.exp_neg,Complex.exp_pi_mul_I]
  norm_num

theorem unitCircleTrace_injOn : InjOn unitCircleTrace (Ioc (-Real.pi) Real.pi) := by
  intro x hx y hy h
  exact Complex.exp_inj_of_neg_pi_lt_of_le_pi
    (x := ((x:ℂ)*I)) (y := ((y:ℂ)*I))
    (by simpa [Complex.mul_im] using hx.1) (by simpa [Complex.mul_im] using hx.2)
    (by simpa [Complex.mul_im] using hy.1) (by simpa [Complex.mul_im] using hy.2) h
    |> congrArg Complex.im
    |> fun E => by simpa [Complex.mul_im] using E

theorem unitCircleTrace_image : unitCircleTrace '' Ioc (-Real.pi) Real.pi = sphere (0:ℂ) 1 := by
  ext z
  constructor
  · rintro ⟨t,ht,rfl⟩
    exact mem_sphere_zero_iff_norm.mpr (unitCircleTrace_norm t)
  · intro hz
    have H := Complex.norm_mul_exp_arg_mul_I z
    rw [mem_sphere_zero_iff_norm.mp hz,Complex.ofReal_one,one_mul] at H
    exact ⟨z.arg,⟨Complex.neg_pi_lt_arg z,Complex.arg_le_pi z⟩,H⟩

private theorem radial_inv_gauge_lipschitzOn {K : Set ℂ} (hc : Convex ℝ K)
    (h0 : K ∈ 𝓝 0) {R : ℝ} (hR : 0<R) (hB : K ⊆ closedBall 0 R) :
    ∃ C : ℝ≥0, LipschitzOnWith C (fun z : ℂ => (gauge K z)⁻¹ • z) (sphere 0 1) := by
  obtain ⟨L,hL⟩ := hc.lipschitz_gauge h0
  let C : ℝ≥0 := ⟨R+R^2*(L:ℝ),by positivity⟩
  refine ⟨C, lipschitzOnWith_iff_dist_le_mul.mpr ?_⟩
  intro x hx y hy
  have hLB {z : ℂ} (hz : z ∈ sphere (0:ℂ) 1) : 1/R ≤ gauge K z := by
    simpa only [mem_sphere_zero_iff_norm.mp hz] using
      (le_gauge_of_subset_closedBall (x := z) (absorbent_nhds_zero h0) hR.le hB)
  let a := gauge K x
  let b := gauge K y
  have ha : 1/R ≤ a := hLB hx
  have hb : 1/R ≤ b := hLB hy
  have ha' : 0 < a := (by positivity : 0 < 1/R).trans_le ha
  have hb' : 0 < b := (by positivity : 0 < 1/R).trans_le hb
  have E₁ : a⁻¹ ≤ R := (inv_le_iff_one_le_mul₀ ha').mpr
    (by have H := (div_le_iff₀ hR).mp ha; nlinarith only [H])
  have E₂ : b⁻¹ ≤ R := (inv_le_iff_one_le_mul₀ hb').mpr
    (by have H := (div_le_iff₀ hR).mp hb; nlinarith only [H])
  have EG : |a-b| ≤ (L:ℝ)*‖x-y‖ := by
    have HH := hL.dist_le_mul x y
    simpa [Real.dist_eq,dist_eq_norm] using HH
  have EI : |a⁻¹-b⁻¹| ≤ R^2*(L:ℝ)*‖x-y‖ := by
    have Ha : a⁻¹-b⁻¹ = (b-a)*(a⁻¹*b⁻¹) := by field_simp [ha'.ne',hb'.ne'] <;> ring
    rw [Ha,abs_mul,abs_of_nonneg (mul_nonneg (inv_nonneg.mpr ha'.le) (inv_nonneg.mpr hb'.le)),
      abs_sub_comm]
    calc
      _ ≤ ((L:ℝ)*‖x-y‖)*(R*R) := mul_le_mul EG
        (mul_le_mul E₁ E₂ (inv_nonneg.mpr hb'.le) hR.le)
        (by positivity) (by positivity)
      _ = _ := by ring
  have EV : a⁻¹ • x-b⁻¹ • y = a⁻¹ • (x-y)+(a⁻¹-b⁻¹) • y := by module
  change dist (a⁻¹ • x) (b⁻¹ • y) ≤ (C:ℝ)*dist x y
  rw [dist_eq_norm,dist_eq_norm,EV]
  calc
    _ ≤ ‖a⁻¹ • (x-y)‖ + ‖(a⁻¹-b⁻¹) • y‖ := norm_add_le _ _
    _ = a⁻¹*‖x-y‖+|a⁻¹-b⁻¹| := by
      rw [norm_smul,norm_smul,Real.norm_eq_abs,Real.norm_eq_abs,
        abs_of_nonneg (inv_nonneg.mpr ha'.le),mem_sphere_zero_iff_norm.mp hy,mul_one]
    _ ≤ R*‖x-y‖+R^2*(L:ℝ)*‖x-y‖ :=
      add_le_add (mul_le_mul_of_nonneg_right E₁ (norm_nonneg _)) EI
    _ = _ := by change _ = (R+R^2*(L:ℝ))*‖x-y‖; ring

/-- A convex compact complex body containing zero in its interior has
a Lipschitz parametrization of the whole frontier by a simple closed loop. -/
theorem convex_centered_frontier_lipschitz_loop {K : Set ℂ}
    (hK : IsCompact K) (hc : Convex ℝ K) (h0 : K ∈ 𝓝 0) :
    ∃ γ : ℝ → ℂ, (∃ C : ℝ≥0, LipschitzWith C γ) ∧
      Function.Periodic γ (2*Real.pi) ∧
      γ (-Real.pi) = γ Real.pi ∧ InjOn γ (Ioc (-Real.pi) Real.pi) ∧
      γ '' Ioc (-Real.pi) Real.pi = frontier K := by
  have hKb := NormedSpace.isVonNBounded_of_isBounded ℝ hK.isBounded
  have hbb : Bornology.IsVonNBounded ℝ (ball (0:ℂ) 1) :=
    NormedSpace.isVonNBounded_ball ℝ _ _
  let e := gaugeRescaleEquiv (ball (0:ℂ) 1) K (absorbent_ball_zero one_pos) hbb
    (absorbent_nhds_zero h0) hKb
  let γ := e ∘ unitCircleTrace
  have he (z : ℂ) : gauge K (e z) = gauge (ball 0 1) z :=
    gauge_gaugeRescale _ (absorbent_nhds_zero h0) hKb z
  have heF : e '' sphere 0 1 = frontier K := by
    ext y
    constructor
    · rintro ⟨x,hx,rfl⟩
      apply (gauge_eq_one_iff_mem_frontier hc h0).mp
      rw [he,gauge_ball (by norm_num : (0:ℝ) ≤ 1),
        mem_sphere_zero_iff_norm.mp hx,div_one]
    · intro hy
      let x := e.symm y
      have hxE : e x=y := e.apply_symm_apply y
      have hx : x ∈ sphere (0:ℂ) 1 := by
        apply mem_sphere_zero_iff_norm.mpr
        have H := he x
        rw [hxE,(gauge_eq_one_iff_mem_frontier hc h0).mpr hy,
          gauge_ball (by norm_num : (0:ℝ) ≤ 1),div_one] at H
        exact H.symm
      exact ⟨x,hx,hxE⟩
  obtain ⟨R₀,hRsub₀⟩ := hK.isBounded.subset_closedBall (0:ℂ)
  let R := max R₀ 1
  have hR : 0 < R := (zero_lt_one : (0:ℝ)<1).trans_le (le_max_right _ _)
  have hRsub : K ⊆ closedBall 0 R := hRsub₀.trans (closedBall_subset_closedBall (le_max_left _ _))
  obtain ⟨C,hC⟩ := radial_inv_gauge_lipschitzOn hc h0 hR hRsub
  have e_eq (x : ℂ) (hx : x ∈ sphere (0:ℂ) 1) : e x = (gauge K x)⁻¹ • x := by
    change gaugeRescale (ball 0 1) K x = _
    rw [gaugeRescale_def,gauge_ball (by norm_num : (0:ℝ) ≤ 1),
      mem_sphere_zero_iff_norm.mp hx,div_one,one_div]
  have hg (t : ℝ) : unitCircleTrace t ∈ sphere (0:ℂ) 1 :=
    mem_sphere_zero_iff_norm.mpr (unitCircleTrace_norm t)
  have hLip : LipschitzWith (C*1) γ := by
    apply LipschitzWith.of_dist_le_mul
    intro s t
    change dist (e (unitCircleTrace s)) (e (unitCircleTrace t)) ≤ _
    rw [e_eq _ (hg s),e_eq _ (hg t),mul_one]
    exact (hC.dist_le_mul _ (hg s) _ (hg t)).trans
      (mul_le_mul_of_nonneg_left (by simpa using unitCircleTrace_lipschitz.dist_le_mul s t) C.2)
  refine ⟨γ,⟨_,hLip⟩,(fun s => congrArg e (unitCircleTrace_periodic s)),congrArg e unitCircleTrace_closes,?_,?_⟩
  · exact e.injective.comp_injOn unitCircleTrace_injOn
  · rw [show γ '' Ioc (-Real.pi) Real.pi = e '' (unitCircleTrace '' Ioc (-Real.pi) Real.pi)
      from (image_image e unitCircleTrace _).symm,unitCircleTrace_image,heF]

theorem convex_frontier_lipschitz_loop {K : Set ℂ}
    (hK : IsCompact K) (hc : Convex ℝ K) (hI : (interior K).Nonempty) :
    ∃ γ : ℝ → ℂ, (∃ C : ℝ≥0, LipschitzWith C γ) ∧
      Function.Periodic γ (2*Real.pi) ∧
      γ (-Real.pi)=γ Real.pi ∧ InjOn γ (Ioc (-Real.pi) Real.pi) ∧
      γ '' Ioc (-Real.pi) Real.pi = frontier K := by
  obtain ⟨c,hcI⟩ := hI
  let e := Homeomorph.addLeft (-c)
  let S := e '' K
  have hS : IsCompact S := hK.image e.continuous
  have hs : Convex ℝ S := hc.translate (-c)
  have h0 : S ∈ 𝓝 0 := by
    apply mem_interior_iff_mem_nhds.mp
    change (0:ℂ) ∈ interior (e '' K)
    rw [← e.image_interior]
    exact ⟨c,hcI,by change -c+c=0; simp⟩
  obtain ⟨f,⟨C,hC⟩,hp,hcl,hinj,hf⟩ := convex_centered_frontier_lipschitz_loop hS hs h0
  let γ := e.symm ∘ f
  have eiso₀ : Isometry e := Isometry.of_dist_eq (fun x y => by
    change dist (-c+x) (-c+y) = dist x y
    simp)
  have eiso : Isometry e.symm := Isometry.of_dist_eq (fun x y => by
    simpa using (eiso₀.dist_eq (e.symm x) (e.symm y)).symm)
  refine ⟨γ,⟨1*C,eiso.lipschitz.comp hC⟩,(fun t => congrArg e.symm (hp t)),
    congrArg e.symm hcl,e.symm.injective.comp_injOn hinj,?_⟩
  rw [show γ '' Ioc (-Real.pi) Real.pi = e.symm '' (f '' Ioc (-Real.pi) Real.pi)
    from (image_image e.symm f _).symm,hf]
  change e.symm '' frontier (e '' K) = frontier K
  rw [← e.image_frontier,image_image]
  simp

end
end Lemniscate22
#print axioms Lemniscate22.unitCircleTrace_image

#print axioms Lemniscate22.convex_centered_frontier_lipschitz_loop

#print axioms Lemniscate22.convex_frontier_lipschitz_loop
