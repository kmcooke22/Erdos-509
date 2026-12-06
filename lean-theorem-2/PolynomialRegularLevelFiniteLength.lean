import PolynomialGreenBoundaryLength
import PolynomialGreenConservedMass

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory Function
open scoped Polynomial ENNReal
noncomputable section

theorem green_selected_level_length_ne_top {P : ℂ[X]} {a b n : ℝ} {ι : Type*}
    [Fintype ι] (F : ι → C(GreenStrip a b,ℂ))
    (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hi : ∀ s,Injective (fun i => F i s))
    (hf : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z)
    (hreg : ∀ i s,P.derivative.eval (F i s)≠0)
    (t : Ioo a b) (U : Set ℂ) (I : Finset ι) (hI : ∀ i s, F i s ∈ U ↔ i ∈ I) :
    (Measure.hausdorffMeasure 1 (U ∩ {z : ℂ | ‖P.eval z‖=Real.exp (n*t.val)})) ≠ ⊤ := by
  classical
  let A (i : ι) := (fun θ => F i (t,θ)) '' Ioc (-Real.pi) Real.pi
  have E : U ∩ {z : ℂ | ‖P.eval z‖=Real.exp (n*t.val)} = ⋃ i ∈ I, A i := by
    ext z
    constructor
    · rintro ⟨hzU,hz⟩
      have h : ‖P.eval z‖ = Real.exp (n*t.val) := hz
      have hnz : P.eval z ≠ 0 := norm_ne_zero_iff.mp (h ▸ (Real.exp_pos _).ne')
      let θ := (P.eval z).log.im
      have E : (P.eval z).log = ((n*t.val:ℝ):ℂ)+(θ:ℂ)*Complex.I := by
        apply Complex.ext
        · simp [Complex.log_re,Complex.mul_re,h,Real.log_exp]
        · simp [θ,Complex.mul_im]
      have B : P.eval z = greenStripTarget n a b (t,θ) := by
        change P.eval z = greenLevelTarget n t.val θ
        unfold greenLevelTarget
        rw [← E,Complex.exp_log hnz]
      obtain ⟨i,hz⟩ := hf (t,θ) z B
      have hθ : θ ∈ Ioc (-Real.pi) Real.pi :=
        ⟨Complex.neg_pi_lt_log_im _,Complex.log_im_le_pi _⟩
      exact mem_iUnion.mpr ⟨i,mem_iUnion.mpr ⟨(hI _ _).1 (hz ▸ hzU),θ,hθ,hz⟩⟩
    · intro hz
      obtain ⟨i,hy⟩ := mem_iUnion.mp hz
      obtain ⟨him,θ,hθ,rfl⟩ := mem_iUnion.mp hy
      refine ⟨(hI _ _).2 him,?_⟩
      change ‖P.eval (F i (t,θ))‖ = Real.exp (n*t.val)
      rw [he i (t,θ)]
      change ‖cexp (((n*t.val:ℝ):ℂ)+(θ:ℂ)*Complex.I)‖ = _
      simp [Complex.norm_exp, Complex.mul_re]
  have D : Set.PairwiseDisjoint (↑I : Set ι) A := by
    intro i _ j _ ne
    apply Set.disjoint_left.mpr
    rintro z ⟨θ,hθ,rfl⟩ ⟨φ,hφ,eq⟩
    have L : greenLevelTarget n t.val φ = greenLevelTarget n t.val θ := by
      have q := congrArg P.eval eq
      rw [he,he] at q
      exact q
    have Q := Complex.exp_inj_of_neg_pi_lt_of_le_pi
      (x := ((n*t.val : ℝ) : ℂ) + (φ : ℂ)*Complex.I)
      (y := ((n*t.val : ℝ) : ℂ) + (θ : ℂ)*Complex.I)
      (by simpa using hφ.1) (by simpa using hφ.2)
      (by simpa using hθ.1) (by simpa using hθ.2) L
    have q : φ=θ := by simpa using congrArg Complex.im Q
    subst φ
    exact ne (hi (t,θ) eq.symm)
  have M (i : ι) : MeasurableSet (A i) := by
    exact measurableSet_Ioc.image_of_measurable_injOn
      (((F i).continuous.comp (continuous_const.prodMk continuous_id)).measurable)
      (green_sheet_angle_injOn_full_turn (F i) (he i) t)
  rw [E,measure_biUnion_finset D (fun i _ => M i)]
  simp_rw [show ∀ i, Measure.hausdorffMeasure 1 (A i) =
      ENNReal.ofReal (∫ θ in Ioc (-Real.pi) Real.pi,greenSheetAngleSpeed P (F i) (t,θ)) from
    fun i => polynomial_green_full_turn_hausdorff_eq_speed_integral (F i) (he i) (hreg i) t]
  exact ENNReal.sum_ne_top.mpr (fun _ _ => ENNReal.ofReal_ne_top)

theorem polynomial_regular_level_length_ne_top (P : ℂ[X]) (hd : 0<P.natDegree)
    {n t : ℝ} (hn : 0<n) (ht : Real.exp (n*t) ∉ criticalNormValues P) :
    Measure.hausdorffMeasure 1 (frontier
      {z : ℂ | ‖P.eval z‖ ≤ Real.exp (n*t)}) ≠ ⊤ := by
  classical
  let S := {q : ℝ | Real.exp (n*q) ∈ criticalNormValues P}ᶜ
  have hS : IsOpen S := (finite_polynomial_critical_heights P hd hn).isClosed.isOpen_compl
  obtain ⟨ε,hε,hsub⟩ := Metric.isOpen_iff.mp hS t ht
  let a := t-ε
  let b := t+ε
  have htab : t ∈ Ioo a b := ⟨by dsimp [a]; linarith,by dsimp [b]; linarith⟩
  let s₀ : GreenStrip a b := (⟨t,htab⟩,0)
  have hreg (s : GreenStrip a b) (w : ℂ)
      (he : P.eval w = greenStripTarget n a b s) : P.derivative.eval w ≠ 0 := by
    have Hn : ‖P.eval w‖ = Real.exp (n*s.1.val) := by
      rw [he]
      change ‖cexp (((n*s.1.val:ℝ):ℂ)+(s.2:ℂ)*I)‖ = _
      simp [Complex.norm_exp,Complex.mul_re]
    have hS' : s.1.val ∈ S := hsub (by
      rw [Real.ball_eq_Ioo]
      exact s.1.property)
    intro e
    exact hS' ⟨w,e,Hn⟩
  let ι := {z : ℂ // P.eval z = greenStripTarget n a b s₀}
  letI : Finite ι := polynomial_green_fiber_finite P hd _
  letI : Fintype ι := Fintype.ofFinite ι
  obtain ⟨F,_,he,hi,hf⟩ := polynomial_green_strip_sheets P s₀ hreg
  rw [polynomial_norm_sublevel_frontier P hd (Real.exp_pos _), ← univ_inter
    {z : ℂ | ‖P.eval z‖ = Real.exp (n*t)}]
  exact green_selected_level_length_ne_top F he hi hf (fun i s => hreg s _ (he i s))
    ⟨t,htab⟩ univ Finset.univ (fun _ _ => by simp)

end
end Lemniscate22
#print axioms Lemniscate22.green_selected_level_length_ne_top
#print axioms Lemniscate22.polynomial_regular_level_length_ne_top
