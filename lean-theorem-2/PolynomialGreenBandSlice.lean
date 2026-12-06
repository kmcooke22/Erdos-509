import PolynomialGreenBandArea
import PolynomialGreenAngularDensity

namespace Lemniscate22
open Set Filter Complex Polynomial MeasureTheory
open scoped Topology Polynomial ENNReal
noncomputable section

theorem polynomialGreenBand_eq_normWindow {P : ℂ[X]} {n a b : ℝ} (hn : 0<n) :
    polynomialGreenBand P n a b = {z : ℂ | Real.exp (n*a) < ‖P.eval z‖ ∧
      ‖P.eval z‖ < Real.exp (n*b)} := by
  ext z
  change (P.eval z ≠ 0 ∧ a < Real.log ‖P.eval z‖ / n ∧ Real.log ‖P.eval z‖ / n < b) ↔ _
  change _ ↔ Real.exp (n*a) < ‖P.eval z‖ ∧ ‖P.eval z‖ < Real.exp (n*b)
  have equiv (h : P.eval z ≠ 0) :
    (a < Real.log ‖P.eval z‖/n ∧ Real.log ‖P.eval z‖/n < b) ↔
    (Real.exp (n*a) < ‖P.eval z‖ ∧ ‖P.eval z‖ < Real.exp (n*b)) := by
    have H := Real.exp_log (norm_pos_iff.mpr h)
    rw [lt_div_iff₀ hn,div_lt_iff₀ hn, mul_comm a n,mul_comm b n,
      ← Real.exp_lt_exp (x := n*a), ← Real.exp_lt_exp (x := Real.log ‖P.eval z‖), H]
  constructor
  · exact fun h => (equiv h.1).1 h.2
  · intro H
    have ne : P.eval z ≠ 0 := norm_pos_iff.mp ((Real.exp_pos _).trans H.1)
    exact ⟨ne,(equiv ne).2 H⟩

theorem polynomialGreenBand_volume_toReal {P : ℂ[X]} (hd : 0<P.natDegree)
    {n a b : ℝ} (hn : 0<n) (hab : a≤b) :
    (volume (polynomialGreenBand P n a b)).toReal =
      polynomialLogSublevelArea P n b - polynomialLogSublevelArea P n a := by
  let A := {z : ℂ | ‖P.eval z‖ ≤ Real.exp (n*a)}
  let B := {z : ℂ | ‖P.eval z‖ ≤ Real.exp (n*b)}
  have ha : IsCompact A := isCompact_polynomial_norm_sublevel P hd _
  have hb : IsCompact B := isCompact_polynomial_norm_sublevel P hd _
  have sub : A ⊆ B := by
    intro z hz
    exact le_trans (show ‖P.eval z‖ ≤ Real.exp (n*a) from hz)
      (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hab hn.le))
  have E : polynomialGreenBand P n a b = (B \ A) \ {z : ℂ | ‖P.eval z‖ = Real.exp (n*b)} := by
    rw [polynomialGreenBand_eq_normWindow hn]
    ext z
    simp only [A,B,Set.mem_sdiff,mem_ofPred_eq,not_le]
    exact ⟨fun h => ⟨⟨h.2.le,h.1⟩,h.2.ne⟩,fun h => ⟨h.1.2,lt_of_le_of_ne h.1.1 h.2⟩⟩
  change _ = (volume B).toReal - (volume A).toReal
  rw [E,measure_sdiff_null (polynomial_norm_level_volume_zero P hd _),
    measure_sdiff sub ha.isClosed.measurableSet.nullMeasurableSet ha.measure_lt_top.ne,
    ENNReal.toReal_sub_of_le (measure_mono sub) hb.measure_lt_top.ne]

/-- Restrict an existing inverse sheet, retaining the same branch label. -/
def restrictGreenSheet {a b c d : ℝ} (F : C(GreenStrip a b,ℂ)) (hac : a≤c) (hdb : d≤b) :
    C(GreenStrip c d, ℂ) :=
  ⟨fun s => F (⟨s.1.val,lt_of_le_of_lt hac s.1.2.1,lt_of_lt_of_le s.1.2.2 hdb⟩,s.2),
    F.continuous.comp (Continuous.prodMk ((continuous_subtype_val.comp continuous_fst).subtype_mk _) continuous_snd)⟩

end
end Lemniscate22
#print axioms Lemniscate22.polynomialGreenBand_volume_toReal
