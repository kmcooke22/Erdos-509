import PolynomialGreenAreaDerivative
import PolynomialGreenNoHoles

namespace Lemniscate22
open Set Filter Complex Polynomial MeasureTheory Function
open scoped Topology Polynomial ENNReal
noncomputable section

def polynomialRestrictedLogSublevelArea (P : ℂ[X]) (n : ℝ) (U : Set ℂ) (t : ℝ) : ℝ :=
  (volume (U ∩ {z : ℂ | ‖P.eval z‖ ≤ Real.exp (n*t)})).toReal

theorem polynomial_restricted_band_volume_toReal {P : ℂ[X]} (hd : 0<P.natDegree)
    {n a b : ℝ} (hn : 0<n) (hab : a≤b) {U : Set ℂ} (hU : MeasurableSet U) :
    (volume (U ∩ polynomialGreenBand P n a b)).toReal =
      polynomialRestrictedLogSublevelArea P n U b - polynomialRestrictedLogSublevelArea P n U a := by
  let A := {z : ℂ | ‖P.eval z‖ ≤ Real.exp (n*a)}
  let B := {z : ℂ | ‖P.eval z‖ ≤ Real.exp (n*b)}
  have ha : IsCompact A := isCompact_polynomial_norm_sublevel P hd _
  have hb : IsCompact B := isCompact_polynomial_norm_sublevel P hd _
  have sub : A ⊆ B := by
    intro z hz
    exact le_trans (show ‖P.eval z‖ ≤ Real.exp (n*a) from hz)
      (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hab hn.le))
  have E : U ∩ polynomialGreenBand P n a b =
      ((U ∩ B) \ (U ∩ A)) \ {z : ℂ | ‖P.eval z‖ = Real.exp (n*b)} := by
    rw [polynomialGreenBand_eq_normWindow hn]
    ext z
    simp only [A,B,Set.mem_sdiff,mem_inter_iff,mem_ofPred_eq]
    constructor
    · rintro ⟨hu,ha,hb⟩
      exact ⟨⟨⟨hu,hb.le⟩,fun h => (not_le.mpr ha) h.2⟩,hb.ne⟩
    · rintro ⟨⟨⟨hu,hb⟩,ha⟩,he⟩
      exact ⟨hu,not_le.mp (fun h => ha ⟨hu,h⟩),lt_of_le_of_ne hb he⟩
  change _ = (volume (U ∩ B)).toReal - (volume (U ∩ A)).toReal
  have aFin : volume (U ∩ A) ≠ ∞ := ne_top_of_le_ne_top ha.measure_lt_top.ne (measure_mono inter_subset_right)
  have bFin : volume (U ∩ B) ≠ ∞ := ne_top_of_le_ne_top hb.measure_lt_top.ne (measure_mono inter_subset_right)
  have ab : U ∩ A ⊆ U ∩ B := inter_subset_inter_right U sub
  rw [E,measure_sdiff_null (polynomial_norm_level_volume_zero P hd _),
    measure_sdiff ab (hU.inter ha.isClosed.measurableSet).nullMeasurableSet aFin,
    ENNReal.toReal_sub_of_le (measure_mono ab) bFin]

/-- A fixed side of a regular band is selected by sheet labels. Its area
derivative is an actual planar derivative, with no boundary term. -/
theorem polynomial_green_restricted_area_hasDerivAt (P : ℂ[X]) (hd : 0<P.natDegree)
    {n a b : ℝ} (hn : 0<n) {ι : Type*} [Fintype ι] (F : ι → C(GreenStrip a b,ℂ))
    (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hi : ∀ s,Injective (fun i => F i s))
    (hf : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z)
    (hreg : ∀ i s,P.derivative.eval (F i s)≠0)
    (U : Set ℂ) (hU : MeasurableSet U) (I : Finset ι)
    (hI : ∀ i s, F i s ∈ U ↔ i ∈ I) (t : Ioo a b) :
    HasDerivAt (polynomialRestrictedLogSublevelArea P n U)
      (∑ i ∈ I, ∫ θ in Ioc (-Real.pi) Real.pi, greenSheetAreaDensity P n (F i) (t,θ)) t.val := by
  classical
  obtain ⟨c,hac,hct⟩ := exists_between t.property.1
  obtain ⟨d,htd,hdb⟩ := exists_between t.property.2
  have hcd := hct.le.trans htd.le
  let H (i : ι) (x θ : ℝ) := greenClampedDensity (P := P) (n := n) (F i) hac hcd hdb (x,θ)
  let J (i : ι) (x : ℝ) := ∫ θ in Ioc (-Real.pi) Real.pi, H i x θ
  have Jc (i : ι) : Continuous (J i) := by
    have Hp : -Real.pi ≤ Real.pi := by linarith [Real.pi_pos]
    simp only [J, ← intervalIntegral.integral_of_le Hp]
    exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (μ := volume) (f := H i) (continuous_greenClampedDensity (F i) hac hcd hdb (hreg i)) _ _
  let A := polynomialRestrictedLogSublevelArea P n U
  have E : (fun x => A c + ∑ i ∈ I, ∫ p in c..x, J i p) =ᶠ[𝓝 t.val] A := by
    filter_upwards [isOpen_Ioo.mem_nhds (show t.val ∈ Ioo c d from ⟨hct,htd⟩)] with x hx
    let G (i : ι) := restrictGreenSheet (F i) hac.le (hx.2.trans hdb).le
    let q (i : ι) (w : ℂ) : ℝ≥0∞ := ENNReal.ofReal
      (n * ‖P.eval (ambientGreenSheet (G i) w) / P.derivative.eval (ambientGreenSheet (G i) w)‖^2)
    let g : ℂ→ℝ≥0∞ := U.indicator (fun _ => 1)
    have BC := green_band_weighted_area_of_sheets (P := P) (a := c) (b := x) hn G
      (fun i s => he i _) (fun i s => hreg i _) (fun s => hi _) (fun s z hz => hf _ z hz) g
    change (∫⁻ z in polynomialGreenBand P n c x, g z) =
      ∑' i, ∫⁻ w in greenFundamentalRectangle c x, q i w * g (ambientGreenSheet (G i) w) at BC
    rw [show (∫⁻ z in polynomialGreenBand P n c x, g z) = volume (U ∩ polynomialGreenBand P n c x) by
      unfold g; rw [setLIntegral_indicator hU, setLIntegral_const,one_mul]] at BC
    have T (i : ι) : (∫⁻ w in greenFundamentalRectangle c x, q i w * g (ambientGreenSheet (G i) w)) =
        if i ∈ I then ENNReal.ofReal (∫ p in c..x,J i p) else 0 := by
      have S (w : ℂ) (hw : w ∈ greenFundamentalRectangle c x) :
          ambientGreenSheet (G i) w ∈ U ↔ i ∈ I := by
        rw [ambientGreenSheet,dif_pos hw.1]
        exact hI i _
      by_cases hz : i ∈ I
      · have R : (∫⁻ w in greenFundamentalRectangle c x, q i w) =
            ENNReal.ofReal (∫ p in c..x,J i p) := by
          rw [intervalIntegral.integral_of_le hx.1.le, integral_Ioc_eq_integral_Ioo]
          exact green_restricted_sheet_radial_area hn (F i) hac hcd hdb le_rfl hx.2.le (hreg i)
        rw [if_pos hz,← R]
        apply lintegral_congr_ae
        filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_greenFundamentalRectangle c x)]
          with w hw
        rw [show g (ambientGreenSheet (G i) w) = 1 from indicator_of_mem ((S w hw).2 hz) _,
          mul_one]
      · rw [if_neg hz, ← lintegral_zero (μ := volume.restrict (greenFundamentalRectangle c x))]
        apply lintegral_congr_ae
        filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_greenFundamentalRectangle c x)]
          with w hw
        rw [show g (ambientGreenSheet (G i) w) = 0 from indicator_of_notMem ((S w hw).not.2 hz) _,
          mul_zero]
    simp_rw [T,tsum_fintype] at BC
    rw [← Finset.sum_filter,Finset.filter_mem_eq_inter,Finset.univ_inter] at BC
    have C := polynomial_restricted_band_volume_toReal hd hn hx.1.le hU
    rw [BC,ENNReal.toReal_sum (fun _ _ => ENNReal.ofReal_ne_top)] at C
    have np (i : ι) : 0≤ ∫ p in c..x,J i p := by
      apply intervalIntegral.integral_nonneg hx.1.le
      intro p _
      apply integral_nonneg
      intro θ
      exact mul_nonneg hn.le (sq_nonneg _)
    simp only [ENNReal.toReal_ofReal (np _)] at C
    change _ = A x - A c at C
    linarith
  have D (i : ι) : HasDerivAt (fun x => ∫ p in c..x, J i p) (J i t.val) t.val :=
    intervalIntegral.integral_hasDerivAt_right ((Jc i).intervalIntegrable _ _)
      (Jc i).stronglyMeasurable.stronglyMeasurableAtFilter (Jc i).continuousAt
  have DS := ((hasDerivAt_const (x := t.val) (A c)).add
    (HasDerivAt.fun_sum fun i (_ : i ∈ I) => D i)).congr_of_eventuallyEq E.symm
  rw [zero_add] at DS
  have Ht (i : ι) : J i t.val =
      ∫ θ in Ioc (-Real.pi) Real.pi, greenSheetAreaDensity P n (F i) (t,θ) := by
    have eq : clampHeight hac hcd hdb t.val = t :=
      Subtype.ext (clampHeight_val_eq hac hcd hdb hct.le htd.le)
    simp only [J,H,greenClampedDensity,eq]
  simpa only [Ht] using DS

theorem green_sheet_mem_upper_component {P : ℂ[X]} {a b n : ℝ} (hn : 0<n)
    (F : C(GreenStrip a b,ℂ)) (he : ∀ s,P.eval (F s)=greenStripTarget n a b s)
    (s₀ s : GreenStrip a b) (x : ℂ) :
    let U := connectedComponentIn {z : ℂ | ‖P.eval z‖<Real.exp (n*b)} x
    F s ∈ U ↔ F s₀ ∈ U := by
  let S := {z : ℂ | ‖P.eval z‖<Real.exp (n*b)}
  have sub : range F ⊆ S := by
    rintro z ⟨s,rfl⟩
    change ‖P.eval (F s)‖ < Real.exp (n*b)
    rw [he s]
    change ‖cexp (((n*s.1.val : ℝ) : ℂ) + (s.2 : ℂ)*I)‖ < Real.exp (n*b)
    rw [Complex.norm_exp]
    simp only [Complex.add_re, Complex.ofReal_re, Complex.mul_re, Complex.I_re, mul_zero,
      Complex.ofReal_im, Complex.I_im, zero_mul, sub_self, add_zero]
    exact Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left s.1.property.2 hn)
  letI : ContractibleSpace (Ioo a b : Set ℝ) := (convex_Ioo a b).contractibleSpace ⟨s₀.1,s₀.1.2⟩
  have pre : IsPreconnected (range F) := isPreconnected_range F.continuous
  have mem0 : F s₀ ∈ range F := mem_range_self _
  have mem1 : F s ∈ range F := mem_range_self _
  have H := pre.subset_connectedComponentIn mem0 sub mem1
  change F s ∈ connectedComponentIn S x ↔ F s₀ ∈ connectedComponentIn S x
  constructor
  · intro h
    rw [connectedComponentIn_eq h, ← connectedComponentIn_eq H]
    exact mem_connectedComponentIn (sub mem0)
  · intro h
    rw [connectedComponentIn_eq h]
    exact H

theorem green_sheet_mem_fixed_component {P : ℂ[X]} {a b n B : ℝ} (hn : 0<n) (hB : b≤B)
    (F : C(GreenStrip a b,ℂ)) (he : ∀ s,P.eval (F s)=greenStripTarget n a b s)
    (s₀ s : GreenStrip a b) (x : ℂ) :
    let U := connectedComponentIn {z : ℂ | ‖P.eval z‖<Real.exp (n*B)} x
    F s ∈ U ↔ F s₀ ∈ U := by
  let S := {z : ℂ | ‖P.eval z‖<Real.exp (n*B)}
  have sub : range F ⊆ S := by
    rintro z ⟨s,rfl⟩
    change ‖P.eval (F s)‖ < Real.exp (n*B)
    rw [he s]
    change ‖cexp (((n*s.1.val : ℝ) : ℂ) + (s.2 : ℂ)*I)‖ < Real.exp (n*B)
    rw [Complex.norm_exp]
    simp only [Complex.add_re, Complex.ofReal_re, Complex.mul_re, Complex.I_re, mul_zero,
      Complex.ofReal_im, Complex.I_im, zero_mul, sub_self, add_zero]
    exact Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left (s.1.property.2.trans_le hB) hn)
  letI : ContractibleSpace (Ioo a b : Set ℝ) := (convex_Ioo a b).contractibleSpace ⟨s₀.1,s₀.1.2⟩
  have pre : IsPreconnected (range F) := isPreconnected_range F.continuous
  have mem0 : F s₀ ∈ range F := mem_range_self _
  have mem1 : F s ∈ range F := mem_range_self _
  have H := pre.subset_connectedComponentIn mem0 sub mem1
  change F s ∈ connectedComponentIn S x ↔ F s₀ ∈ connectedComponentIn S x
  constructor
  · intro h
    rw [connectedComponentIn_eq h, ← connectedComponentIn_eq H]
    exact mem_connectedComponentIn (sub mem0)
  · intro h
    rw [connectedComponentIn_eq h]
    exact H

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_green_restricted_area_hasDerivAt

#print axioms Lemniscate22.green_sheet_mem_upper_component
