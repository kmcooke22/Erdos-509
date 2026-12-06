import PolynomialGreenBandSlice
import GreenRealRectangle
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

namespace Lemniscate22
open Set Filter Complex Polynomial MeasureTheory Function
open scoped Topology Polynomial ENNReal
noncomputable section

def clampHeight {a b c d : ℝ} (hac : a<c) (hcd : c≤d) (hdb : d<b)
    (t : ℝ) : Ioo a b :=
  ⟨max c (min d t),hac.trans_le (le_max_left _ _),
    (max_le hcd (min_le_left _ _)).trans_lt hdb⟩

theorem continuous_clampHeight {a b c d : ℝ} (hac : a<c) (hcd : c≤d) (hdb : d<b) :
    Continuous (clampHeight hac hcd hdb) :=
  (continuous_const.max (continuous_const.min continuous_id)).subtype_mk _

theorem clampHeight_val_eq {a b c d : ℝ} (hac : a<c) (hcd : c≤d) (hdb : d<b)
    {t : ℝ} (hct : c≤t) (htd : t≤d) : (clampHeight hac hcd hdb t).val = t := by
  simp [clampHeight,min_eq_right htd,max_eq_right hct]

def greenClampedDensity {P : ℂ[X]} {n a b c d : ℝ}
    (F : C(GreenStrip a b,ℂ)) (hac : a<c) (hcd : c≤d) (hdb : d<b) (p : ℝ×ℝ) : ℝ :=
  greenSheetAreaDensity P n F (clampHeight hac hcd hdb p.1,p.2)

theorem continuous_greenClampedDensity {P : ℂ[X]} {n a b c d : ℝ}
    (F : C(GreenStrip a b,ℂ)) (hac : a<c) (hcd : c≤d) (hdb : d<b)
    (hr : ∀ s,P.derivative.eval (F s)≠0) :
    Continuous (greenClampedDensity (P := P) (n := n) F hac hcd hdb) := by
  exact (continuous_greenSheetAreaDensity F hr).comp
    (((continuous_clampHeight hac hcd hdb).comp continuous_fst).prodMk continuous_snd)

theorem green_restricted_sheet_radial_area {P : ℂ[X]} {n a b c d l r : ℝ}
    (hn : 0<n) (F : C(GreenStrip a b,ℂ)) (hac : a<c) (hcd : c≤d) (hdb : d<b)
    (hcl : c≤l) (hrd : r≤d) (hr : ∀ s,P.derivative.eval (F s)≠0) :
    let G := ambientGreenSheet (restrictGreenSheet F (hac.le.trans hcl) (hrd.trans hdb.le))
    (∫⁻ w in greenFundamentalRectangle l r,
      ENNReal.ofReal (n * ‖P.eval (G w) / P.derivative.eval (G w)‖^2)) =
      ENNReal.ofReal (∫ t in Ioo l r, ∫ θ in Ioc (-Real.pi) Real.pi,
        greenClampedDensity (P := P) (n := n) F hac hcd hdb (t,θ)) := by
  let H := greenClampedDensity (P := P) (n := n) F hac hcd hdb
  let G := ambientGreenSheet (restrictGreenSheet F (hac.le.trans hcl) (hrd.trans hdb.le))
  change (∫⁻ w in greenFundamentalRectangle l r,
    ENNReal.ofReal (n * ‖P.eval (G w) / P.derivative.eval (G w)‖^2)) =
    ENNReal.ofReal (∫ t in Ioo l r, ∫ θ in Ioc (-Real.pi) Real.pi,H (t,θ))
  rw [← green_rectangle_lintegral_eq_ofReal_integral
    (continuous_greenClampedDensity F hac hcd hdb hr) (fun _ => mul_nonneg hn.le (sq_nonneg _))]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_greenFundamentalRectangle l r)]
    with w hw
  have hy : w.re ∈ Ioo l r := hw.1
  have he := clampHeight_val_eq hac hcd hdb (hcl.trans hy.1.le) (hy.2.le.trans hrd)
  have e : G w = F (clampHeight hac hcd hdb w.re,w.im) := by
    unfold G ambientGreenSheet
    rw [dif_pos hw.1]
    exact congrArg (fun t : Ioo a b => F (t,w.im)) (Subtype.ext he.symm)
  rw [e]
  rfl

/-- The true planar sublevel area has the expected angular Jacobian as
its derivative at every regular height in the band. -/
theorem polynomial_green_area_hasDerivAt (P : ℂ[X]) (hd : 0<P.natDegree)
    {n a b : ℝ} (hn : 0<n) (s₀ : GreenStrip a b)
    (hreg : ∀ s : GreenStrip a b, ∀ z : ℂ,
      P.eval z=greenStripTarget n a b s → P.derivative.eval z≠0) :
    ∃ F : {z : ℂ // P.eval z=greenStripTarget n a b s₀} → C(GreenStrip a b,ℂ),
      (∀ i s,P.eval (F i s)=greenStripTarget n a b s) ∧
      ∀ t : Ioo a b, HasDerivAt (polynomialLogSublevelArea P n)
        (∑' i, ∫ θ in Ioc (-Real.pi) Real.pi, greenSheetAreaDensity P n (F i) (t,θ)) t.val := by
  classical
  obtain ⟨F,_,he,hi,hf⟩ := polynomial_green_strip_sheets P s₀ hreg
  refine ⟨F,he,fun t => ?_⟩
  let ι := {z : ℂ // P.eval z=greenStripTarget n a b s₀}
  letI : Finite ι := polynomial_green_fiber_finite P hd _
  letI : Fintype ι := Fintype.ofFinite ι
  obtain ⟨c,hac,hct⟩ := exists_between t.property.1
  obtain ⟨d,htd,hdb⟩ := exists_between t.property.2
  have hcd := hct.le.trans htd.le
  let H (i : ι) (x θ : ℝ) := greenClampedDensity (P := P) (n := n) (F i) hac hcd hdb (x,θ)
  let J (i : ι) (x : ℝ) := ∫ θ in Ioc (-Real.pi) Real.pi, H i x θ
  have Jc (i : ι) : Continuous (J i) := by
    have Hp : -Real.pi ≤ Real.pi := by linarith [Real.pi_pos]
    simp only [J, ← intervalIntegral.integral_of_le Hp]
    exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (μ := volume) (f := H i) (continuous_greenClampedDensity (F i) hac hcd hdb
        (fun s => hreg s _ (he i s))) _ _
  have E : (fun x => polynomialLogSublevelArea P n c + ∑ i : ι, ∫ p in c..x, J i p)
      =ᶠ[𝓝 t.val] polynomialLogSublevelArea P n := by
    filter_upwards [isOpen_Ioo.mem_nhds (show t.val ∈ Ioo c d from ⟨hct,htd⟩)] with x hx
    let G (i : ι) := restrictGreenSheet (F i) hac.le (hx.2.trans hdb).le
    have BC := green_band_weighted_area_of_sheets (P := P) (a := c) (b := x) hn G
      (fun i s => he i _) (fun i s => hreg _ _ (he i _))
      (fun s => hi _) (fun s z hz => hf _ z hz) (fun _ => 1)
    simp only [mul_one, setLIntegral_const, one_mul] at BC
    have S (i : ι) :
        (∫⁻ w in greenFundamentalRectangle c x,
          ENNReal.ofReal (n * ‖P.eval (ambientGreenSheet (G i) w) /
            P.derivative.eval (ambientGreenSheet (G i) w)‖^2)) =
        ENNReal.ofReal (∫ p in c..x,J i p) := by
      rw [intervalIntegral.integral_of_le hx.1.le, integral_Ioc_eq_integral_Ioo]
      exact green_restricted_sheet_radial_area hn (F i) hac hcd hdb le_rfl hx.2.le
        (fun s => hreg s _ (he i s))
    simp_rw [S, tsum_fintype] at BC
    have C := polynomialGreenBand_volume_toReal (P := P) hd hn hx.1.le
    rw [BC, ENNReal.toReal_sum (fun _ _ => ENNReal.ofReal_ne_top)] at C
    have np (i : ι) : 0≤ ∫ p in c..x,J i p := by
      apply intervalIntegral.integral_nonneg hx.1.le
      intro p _
      apply integral_nonneg
      intro θ
      exact mul_nonneg hn.le (sq_nonneg _)
    simp only [ENNReal.toReal_ofReal (np _)] at C
    linarith
  have D (i : ι) : HasDerivAt (fun x => ∫ p in c..x, J i p) (J i t.val) t.val :=
    intervalIntegral.integral_hasDerivAt_right ((Jc i).intervalIntegrable _ _)
      (Jc i).stronglyMeasurable.stronglyMeasurableAtFilter (Jc i).continuousAt
  have DS := ((hasDerivAt_const (x := t.val) (polynomialLogSublevelArea P n c)).add
    (HasDerivAt.fun_sum fun i (_ : i ∈ (Finset.univ : Finset ι)) => D i)).congr_of_eventuallyEq E.symm
  rw [zero_add] at DS
  have Ht (i : ι) : J i t.val =
      ∫ θ in Ioc (-Real.pi) Real.pi, greenSheetAreaDensity P n (F i) (t,θ) := by
    have eq : clampHeight hac hcd hdb t.val = t :=
      Subtype.ext (clampHeight_val_eq hac hcd hdb hct.le htd.le)
    simp only [J,H,greenClampedDensity,eq]
  change HasDerivAt _ (∑' i : ι, _) _
  simpa only [Ht,tsum_fintype] using DS

end
end Lemniscate22
#print axioms Lemniscate22.green_restricted_sheet_radial_area

#print axioms Lemniscate22.polynomial_green_area_hasDerivAt
