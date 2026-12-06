import PolynomialGreenStripCore
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory
open scoped Polynomial

noncomputable section

def greenSheetAreaDensity {a b : ℝ} (P : ℂ[X]) (n : ℝ)
    (F : C(GreenStrip a b,ℂ)) (s : GreenStrip a b) : ℝ :=
    n * ‖P.eval (F s) / P.derivative.eval (F s)‖^2

theorem continuous_greenSheetAreaDensity {P : ℂ[X]} {n a b : ℝ}
    (F : C(GreenStrip a b,ℂ)) (hreg : ∀ s,P.derivative.eval (F s)≠0) :
    Continuous (greenSheetAreaDensity P n F) := by
  unfold greenSheetAreaDensity
  exact continuous_const.mul (((P.continuous.comp F.continuous).div
    (P.derivative.continuous.comp F.continuous) hreg).norm.pow 2)

theorem continuous_greenSheetAngularAreaDensity {P : ℂ[X]} {n a b : ℝ}
    (F : C(GreenStrip a b,ℂ)) (hreg : ∀ s,P.derivative.eval (F s)≠0) :
    Continuous (fun t : Ioo a b =>
      ∫ θ in Ioc (-Real.pi) Real.pi, greenSheetAreaDensity P n F (t,θ)) := by
  have h : -Real.pi ≤ Real.pi := by linarith [Real.pi_pos]
  simp_rw [← intervalIntegral.integral_of_le h]
  exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
    (μ := volume) (f := fun t θ => greenSheetAreaDensity P n F (t,θ))
    (continuous_greenSheetAreaDensity F hreg) _ _

end
end Lemniscate22
#print axioms Lemniscate22.continuous_greenSheetAreaDensity
#print axioms Lemniscate22.continuous_greenSheetAngularAreaDensity
