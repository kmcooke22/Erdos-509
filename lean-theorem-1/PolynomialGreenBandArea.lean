import PolynomialGreenSheetJacobian
import PolynomialCriticalClock
import ComplexRectangleTonelli

namespace Lemniscate22
open Set Filter Complex Polynomial MeasureTheory Function
open scoped Topology Polynomial ENNReal
noncomputable section

def polynomialLogLevel (P : ℂ[X]) (n : ℝ) (z : ℂ) : ℝ := Real.log ‖P.eval z‖/n

def greenFundamentalRectangle (a b : ℝ) : Set ℂ :=
  ambientGreenStrip a b ∩ (Complex.im ⁻¹' Ioc (-Real.pi) Real.pi)

def polynomialGreenBand (P : ℂ[X]) (n a b : ℝ) : Set ℂ :=
  {z | P.eval z ≠ 0 ∧ polynomialLogLevel P n z ∈ Ioo a b}

theorem measurableSet_greenFundamentalRectangle (a b : ℝ) :
    MeasurableSet (greenFundamentalRectangle a b) :=
  (isOpen_Ioo.preimage continuous_re).measurableSet.inter
    (measurableSet_Ioc.preimage continuous_im.measurable)

theorem ambientGreenTarget_injOn {n a b : ℝ} (hn : 0<n) :
    InjOn (ambientGreenTarget n) (greenFundamentalRectangle a b) := by
  intro z hz w hw e
  change z.re ∈ Ioo a b ∧ z.im ∈ Ioc (-Real.pi) Real.pi at hz
  change w.re ∈ Ioo a b ∧ w.im ∈ Ioc (-Real.pi) Real.pi at hw
  have E := Complex.exp_inj_of_neg_pi_lt_of_le_pi
    (x := ((n*z.re : ℝ) : ℂ) + (z.im : ℂ)*I)
    (y := ((n*w.re : ℝ) : ℂ) + (w.im : ℂ)*I)
    (by simpa using hz.2.1) (by simpa using hz.2.2)
    (by simpa using hw.2.1) (by simpa using hw.2.2) e
  apply Complex.ext
  · have h := congrArg Complex.re E
    simp at h
    exact h.resolve_right hn.ne'
  · simpa using congrArg Complex.im E

theorem ambientGreenTarget_preimage_of_band {P : ℂ[X]} {n a b : ℝ} (hn : 0<n)
    {z : ℂ} (hz : z ∈ polynomialGreenBand P n a b) :
    ∃ w ∈ greenFundamentalRectangle a b, ambientGreenTarget n w = P.eval z := by
  let w : ℂ := ⟨polynomialLogLevel P n z, (Complex.log (P.eval z)).im⟩
  refine ⟨w, ⟨hz.2,Complex.neg_pi_lt_log_im _,Complex.log_im_le_pi _⟩, ?_⟩
  unfold ambientGreenTarget greenLevelTarget
  rw [← Complex.exp_log hz.1]
  congr 1
  apply Complex.ext
  · simp [w,polynomialLogLevel,Complex.log_re]
    field_simp
  · simp [w]

theorem ambientGreenSheet_eq_target {P : ℂ[X]} {n a b : ℝ}
    (F : C(GreenStrip a b,ℂ)) (hEq : ∀ s,P.eval (F s)=greenStripTarget n a b s)
    {w : ℂ} (hw : w ∈ ambientGreenStrip a b) :
    P.eval (ambientGreenSheet F w) = ambientGreenTarget n w := by
  unfold ambientGreenSheet
  rw [dif_pos hw]
  exact hEq (⟨w.re,hw⟩,w.im)

theorem ambientGreenSheet_injOn {P : ℂ[X]} {n a b : ℝ} (hn : 0<n)
    (F : C(GreenStrip a b,ℂ)) (hEq : ∀ s,P.eval (F s)=greenStripTarget n a b s) :
    InjOn (ambientGreenSheet F) (greenFundamentalRectangle a b) := by
  intro z hz w hw eq
  apply ambientGreenTarget_injOn hn hz hw
  rw [← ambientGreenSheet_eq_target F hEq hz.1, ← ambientGreenSheet_eq_target F hEq hw.1, eq]

theorem green_sheet_weighted_area {P : ℂ[X]} {n a b : ℝ} (hn : 0<n)
    (F : C(GreenStrip a b,ℂ)) (hEq : ∀ s,P.eval (F s)=greenStripTarget n a b s)
    (hreg : ∀ s,P.derivative.eval (F s)≠0) (g : ℂ→ℝ≥0∞) :
    ∫⁻ z in ambientGreenSheet F '' greenFundamentalRectangle a b, g z =
      ∫⁻ w in greenFundamentalRectangle a b,
        ENNReal.ofReal (n * ‖P.eval (ambientGreenSheet F w) /
          P.derivative.eval (ambientGreenSheet F w)‖^2) * g (ambientGreenSheet F w) := by
  have J (w : ℂ) (hw : w ∈ greenFundamentalRectangle a b) :=
    (ambientGreenSheet_hasFDerivAt F hEq hreg hw.1).hasFDerivWithinAt
      (s := greenFundamentalRectangle a b)
  rw [lintegral_image_eq_lintegral_abs_det_fderiv_mul volume
    (measurableSet_greenFundamentalRectangle a b) J (ambientGreenSheet_injOn hn F hEq)]
  congr 1
  funext w
  rw [greenSheetDerivative_det,abs_of_nonneg (by positivity)]

theorem green_band_weighted_area_of_sheets {P : ℂ[X]} {n a b : ℝ} (hn : 0<n)
    {ι : Type*} [Countable ι] (F : ι → C(GreenStrip a b,ℂ))
    (hEq : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hreg : ∀ i s,P.derivative.eval (F i s)≠0)
    (hsep : ∀ s, Injective (fun i => F i s))
    (hfull : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z)
    (g : ℂ→ℝ≥0∞) :
    ∫⁻ z in polynomialGreenBand P n a b, g z =
      ∑' i : ι, ∫⁻ w in greenFundamentalRectangle a b,
        ENNReal.ofReal (n * ‖P.eval (ambientGreenSheet (F i) w) /
          P.derivative.eval (ambientGreenSheet (F i) w)‖^2) * g (ambientGreenSheet (F i) w) := by
  let S (i : ι) := ambientGreenSheet (F i) '' greenFundamentalRectangle a b
  have Eq : polynomialGreenBand P n a b = ⋃ i, S i := by
    ext z
    constructor
    · intro hz
      obtain ⟨w,hw,eq⟩ := ambientGreenTarget_preimage_of_band hn hz
      obtain ⟨i,hi⟩ := hfull (⟨w.re,hw.1⟩,w.im) z eq.symm
      refine mem_iUnion.mpr ⟨i,w,hw,?_⟩
      simpa only [ambientGreenSheet,dif_pos hw.1] using hi
    · rintro hz
      obtain ⟨i,w,hw,rfl⟩ := mem_iUnion.mp hz
      change P.eval (ambientGreenSheet (F i) w) ≠ 0 ∧
        polynomialLogLevel P n (ambientGreenSheet (F i) w) ∈ Ioo a b
      unfold polynomialLogLevel
      rw [ambientGreenSheet_eq_target (F i) (hEq i) hw.1]
      refine ⟨Complex.exp_ne_zero _, ?_⟩
      change Real.log ‖cexp (((n*w.re : ℝ) : ℂ) + (w.im : ℂ)*I)‖ / n ∈ Ioo a b
      simpa [Complex.norm_exp, Real.log_exp, hn.ne'] using (show w.re ∈ Ioo a b from hw.1)
  have Ms (i : ι) : MeasurableSet (S i) :=
    measurable_image_of_fderivWithin (measurableSet_greenFundamentalRectangle a b)
      (fun w hw => (ambientGreenSheet_hasFDerivAt (F i) (hEq i) (hreg i) hw.1).hasFDerivWithinAt)
      (ambientGreenSheet_injOn hn (F i) (hEq i))
  have Ds : Pairwise (Disjoint on S) := by
    intro i j ne
    rw [Function.onFun, Set.disjoint_left]
    rintro z ⟨x,hx,rfl⟩ ⟨y,hy,eq⟩
    have e : x = y := ambientGreenTarget_injOn hn hx hy (by
      rw [← ambientGreenSheet_eq_target (F i) (hEq i) hx.1,
        ← ambientGreenSheet_eq_target (F j) (hEq j) hy.1, eq])
    subst y
    apply ne
    apply hsep (⟨x.re,hx.1⟩,x.im)
    simpa only [ambientGreenSheet,dif_pos hx.1] using eq.symm
  rw [Eq, lintegral_iUnion Ms Ds]
  exact tsum_congr fun i => green_sheet_weighted_area hn (F i) (hEq i) (hreg i) g

theorem polynomial_green_fiber_finite (P : ℂ[X]) (hd : 0<P.natDegree) (t : ℂ) :
    {z : ℂ | P.eval z=t}.Finite := by
  have hnz : P-C t ≠ 0 := by
    intro H
    have D := natDegree_sub_C (p := P) (a := t)
    rw [H,natDegree_zero] at D
    omega
  convert rootSet_finite (P-C t) ℂ using 1
  ext z
  rw [Polynomial.mem_rootSet_of_ne hnz]
  change P.eval z=t ↔ (P-C t).eval z=0
  simp [eval_sub,sub_eq_zero]

theorem polynomial_green_band_weighted_area (P : ℂ[X]) (hd : 0 < P.natDegree)
    {n a b : ℝ} (hn : 0 < n) (s₀ : GreenStrip a b)
    (hreg : ∀ s : GreenStrip a b, ∀ z : ℂ,
      P.eval z=greenStripTarget n a b s → P.derivative.eval z≠0) :
    ∃ F : {z : ℂ // P.eval z=greenStripTarget n a b s₀} → C(GreenStrip a b,ℂ),
      (∀ i,F i s₀=i.val) ∧ (∀ i s,P.eval (F i s)=greenStripTarget n a b s) ∧
      ∀ g : ℂ → ℝ≥0∞,
        ∫⁻ z in polynomialGreenBand P n a b, g z =
          ∑' i, ∫⁻ w in greenFundamentalRectangle a b,
            ENNReal.ofReal (n * ‖P.eval (ambientGreenSheet (F i) w) /
              P.derivative.eval (ambientGreenSheet (F i) w)‖^2) * g (ambientGreenSheet (F i) w) := by
  obtain ⟨F,hbase,he,hi,hf⟩ := polynomial_green_strip_sheets P s₀ hreg
  let A : Set ℂ := {z | P.eval z = greenStripTarget n a b s₀}
  letI : Finite A := polynomial_green_fiber_finite P hd _
  exact ⟨F,hbase,he,fun g => green_band_weighted_area_of_sheets (ι := A) hn F he
    (fun i s => hreg s (F i s) (he i s)) hi hf g⟩

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_green_band_weighted_area
