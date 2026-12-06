import GreenAngularCauchy

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory
open scoped Polynomial
noncomputable section

def greenSheetAngleSpeed {a b : ℝ} (P : ℂ[X]) (F : C(GreenStrip a b,ℂ)) (s : GreenStrip a b) : ℝ :=
  ‖P.eval (F s) / P.derivative.eval (F s)‖

theorem continuous_greenSheetAngleSpeed {P : ℂ[X]} {a b : ℝ}
    (F : C(GreenStrip a b,ℂ)) (hreg : ∀ s,P.derivative.eval (F s)≠0) :
    Continuous (greenSheetAngleSpeed P F) :=
  ((P.continuous.comp F.continuous).div (P.derivative.continuous.comp F.continuous) hreg).norm

theorem green_sheet_hasDerivAt_angle {P : ℂ[X]} {n a b : ℝ}
    (F : C(GreenStrip a b,ℂ)) (he : ∀ s,P.eval (F s)=greenStripTarget n a b s)
    (hr : ∀ s,P.derivative.eval (F s)≠0) (t : Ioo a b) (θ : ℝ) :
    HasDerivAt (fun u => F (t,u))
      (I*(P.eval (F (t,θ))/P.derivative.eval (F (t,θ)))) θ := by
  let w : ℂ := ⟨t.val,θ⟩
  let l (u : ℝ) : ℂ := ⟨t.val,u⟩
  have hw : w ∈ ambientGreenStrip a b := t.property
  have E : l = fun u : ℝ => (t.val : ℂ) + (u : ℂ)*I := by
    funext u
    apply Complex.ext <;> simp [l,Complex.mul_re,Complex.mul_im]
  have L : HasDerivAt l I θ := by
    rw [E]
    simpa only [Complex.ofRealCLM_apply,Complex.ofReal_one,one_mul] using
      ((Complex.ofRealCLM.hasDerivAt (x := θ)).mul_const I).const_add (t.val : ℂ)
  have D := (ambientGreenSheet_hasFDerivAt F he hr hw).comp_hasDerivAt θ L
  have g0 : ambientGreenSheet F w = F (t,θ) := by simp only [ambientGreenSheet,dif_pos hw]; rfl
  have G : ambientGreenSheet F ∘ l = fun u => F (t,u) := by
    funext u
    change ambientGreenSheet F (l u) = _
    have h : l u ∈ ambientGreenStrip a b := t.property
    simp only [ambientGreenSheet,dif_pos h]
    rfl
  rw [G,g0] at D
  simpa [greenSheetDerivative] using D

theorem green_sheet_angle_speed_is_deriv {P : ℂ[X]} {n a b : ℝ}
    (F : C(GreenStrip a b,ℂ)) (he : ∀ s,P.eval (F s)=greenStripTarget n a b s)
    (hr : ∀ s,P.derivative.eval (F s)≠0) (t : Ioo a b) (θ : ℝ) :
    ‖deriv (fun u => F (t,u)) θ‖ = greenSheetAngleSpeed P F (t,θ) := by
  rw [(green_sheet_hasDerivAt_angle F he hr t θ).deriv,norm_mul,Complex.norm_I,one_mul]
  rfl

theorem polynomial_green_fiber_card_le (P : ℂ[X]) (hd : 0<P.natDegree) (v : ℂ) :
    Nat.card {z : ℂ // P.eval z = v} ≤ P.natDegree := by
  have E : {z : ℂ | P.eval z=v} = (P-C v).rootSet ℂ := by
    have hnz : P-C v ≠ 0 := by
      intro H
      have D := natDegree_sub_C (p := P) (a := v)
      rw [H,natDegree_zero] at D
      omega
    ext z
    rw [Polynomial.mem_rootSet_of_ne hnz]
    change P.eval z=v ↔ (P-C v).eval z=0
    simp [eval_sub,sub_eq_zero]
  change Nat.card {z : ℂ | P.eval z=v} ≤ _
  rw [E,Nat.card_coe_set_eq,← natDegree_sub_C (p := P) (a := v)]
  exact ncard_rootSet_le _ _

/-- A sheet-coordinate version of the total level length versus area-rate
inequality (F2). The left side is the sum of angular speed integrals. -/
theorem polynomial_green_sheet_speed_sq_le (P : ℂ[X]) (hd : 0<P.natDegree)
    {a b : ℝ} (s₀ : GreenStrip a b)
    (hreg : ∀ s : GreenStrip a b, ∀ z : ℂ,
      P.eval z=greenStripTarget P.natDegree a b s → P.derivative.eval z≠0) :
    ∃ F : {z : ℂ // P.eval z=greenStripTarget P.natDegree a b s₀} → C(GreenStrip a b,ℂ),
      (∀ i s,P.eval (F i s)=greenStripTarget P.natDegree a b s) ∧
      ∀ t : Ioo a b,
        (∑' i, ∫ θ in Ioc (-Real.pi) Real.pi, greenSheetAngleSpeed P (F i) (t,θ))^2 ≤
          (2*Real.pi) * deriv (polynomialLogSublevelArea P P.natDegree) t.val := by
  classical
  have hn : (0 : ℝ)<P.natDegree := by exact_mod_cast hd
  obtain ⟨F,he,hD⟩ := polynomial_green_area_hasDerivAt P hd hn s₀ hreg
  refine ⟨F,he,fun t => ?_⟩
  let ι := {z : ℂ // P.eval z=greenStripTarget P.natDegree a b s₀}
  letI : Finite ι := polynomial_green_fiber_finite P hd _
  letI : Fintype ι := Fintype.ofFinite ι
  let f (i : ι) (θ : ℝ) := greenSheetAngleSpeed P (F i) (t,θ)
  have A := green_angular_finset_integral_sq_le (Finset.univ : Finset ι) f
    (fun i => (continuous_greenSheetAngleSpeed (F i) (fun s => hreg s _ (he i s))).comp
      (continuous_const.prodMk continuous_id))
  have hcard : (Fintype.card ι : ℝ) ≤ P.natDegree := by
    exact_mod_cast (Nat.card_eq_fintype_card (α := ι) ▸ polynomial_green_fiber_card_le P hd
      (greenStripTarget P.natDegree a b s₀))
  have Q : 0≤(∑ i : ι, ∫ θ in Ioc (-Real.pi) Real.pi,(f i θ)^2) :=
    Finset.sum_nonneg (fun _ _ => integral_nonneg (fun _ => sq_nonneg _))
  have B := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hcard (by positivity : 0≤2*Real.pi)) Q
  rw [(hD t).deriv]
  change (∑' i : ι, ∫ θ in Ioc (-Real.pi) Real.pi, f i θ)^2 ≤
    (2*Real.pi) * ∑' i : ι, ∫ θ in Ioc (-Real.pi) Real.pi, (P.natDegree : ℝ)*(f i θ)^2
  simp_rw [tsum_fintype,integral_const_mul,← Finset.mul_sum]
  simp only [Finset.card_univ] at A
  exact A.trans (B.trans_eq (by ring))

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_green_sheet_speed_sq_le

#print axioms Lemniscate22.green_sheet_angle_speed_is_deriv
