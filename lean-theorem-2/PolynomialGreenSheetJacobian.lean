import PolynomialGreenStripCore
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.MeasureTheory.Function.Jacobian

namespace Lemniscate22
open Set Filter Complex Polynomial
open scoped Topology Polynomial
noncomputable section

def ambientGreenStrip (a b : ℝ) : Set ℂ := Complex.re ⁻¹' Ioo a b

def ambientGreenSheet {a b : ℝ} (F : C(GreenStrip a b, ℂ)) (w : ℂ) : ℂ :=
  by classical exact if h : w ∈ ambientGreenStrip a b then F (⟨w.re,h⟩,w.im) else 0

def ambientGreenTarget (n : ℝ) (w : ℂ) : ℂ := greenLevelTarget n w.re w.im

def greenSheetDerivative (n : ℝ) (v : ℂ) : ℂ →L[ℝ] ℂ :=
  reCLM.smulRight ((n : ℂ)*v) + imCLM.smulRight (I*v)

theorem hasFDerivAt_ambientGreenTarget (n : ℝ) (w : ℂ) :
    HasFDerivAt (ambientGreenTarget n) (greenSheetDerivative n (ambientGreenTarget n w)) w := by
  have Re := (reCLM.hasFDerivAt (x := w)).smul_const (n : ℂ)
  have Im := (imCLM.hasFDerivAt (x := w)).smul_const I
  have D := (Complex.hasDerivAt_exp (w.re • (n : ℂ) + w.im • I)).hasFDerivAt.restrictScalars ℝ
  have E := D.comp w (Re.add Im)
  have Eq : (fun x : ℂ => cexp (x.re • (n : ℂ) + x.im • I)) = ambientGreenTarget n := by
    funext x
    simp [ambientGreenTarget,greenLevelTarget,Complex.ofReal_mul,Complex.real_smul,mul_comm]
  rw [show cexp ∘ ((fun (x : ℂ) => reCLM x • (n : ℂ)) + (fun x => imCLM x • I)) =
      ambientGreenTarget n from Eq] at E
  have M : ((ContinuousLinearMap.toSpanSingleton ℂ (cexp (w.re • (n : ℂ) + w.im • I))).restrictScalars ℝ).comp
      (reCLM.smulRight (n : ℂ) + imCLM.smulRight I) = greenSheetDerivative n (ambientGreenTarget n w) := by
    apply ContinuousLinearMap.ext
    intro x
    simp only [greenSheetDerivative,add_apply,ContinuousLinearMap.smulRight_apply,
      Complex.real_smul,reCLM_apply,imCLM_apply,ContinuousLinearMap.comp_apply,
      ContinuousLinearMap.coe_restrictScalars',ContinuousLinearMap.toSpanSingleton_apply,smul_eq_mul,← Eq]
    ring
  exact M ▸ E

theorem ambientGreenSheet_continuousAt {a b : ℝ} (F : C(GreenStrip a b, ℂ))
    {w : ℂ} (hw : w ∈ ambientGreenStrip a b) :
    ContinuousAt (ambientGreenSheet F) w := by
  have hs : ambientGreenStrip a b ∈ 𝓝 w := (isOpen_Ioo.preimage continuous_re).mem_nhds hw
  apply ContinuousWithinAt.continuousAt _ hs
  rw [continuousWithinAt_iff_continuousAt_domRestrict _ hw]
  have E : (ambientGreenStrip a b).domRestrict (ambientGreenSheet F) =
      fun u : ambientGreenStrip a b => F (⟨u.val.re,u.property⟩,u.val.im) := by
    funext u
    change ambientGreenSheet F u.val = _
    unfold ambientGreenSheet
    exact dif_pos u.property
  change ContinuousAt ((ambientGreenStrip a b).domRestrict (ambientGreenSheet F)) _
  rw [E]
  have H : Continuous (fun u : ambientGreenStrip a b => ((⟨u.val.re,u.property⟩,u.val.im) : GreenStrip a b)) :=
    Continuous.prodMk ((continuous_re.comp continuous_subtype_val).subtype_mk _)
      (continuous_im.comp continuous_subtype_val)
  exact (F.continuous.comp H).continuousAt

theorem ambientGreenSheet_hasFDerivAt {P : ℂ[X]} {n a b : ℝ} (F : C(GreenStrip a b,ℂ))
    (hEq : ∀ s,P.eval (F s)=greenStripTarget n a b s)
    (hreg : ∀ s,P.derivative.eval (F s)≠0)
    {w : ℂ} (hw : w ∈ ambientGreenStrip a b) :
    HasFDerivAt (ambientGreenSheet F)
      (greenSheetDerivative n (P.eval (ambientGreenSheet F w) /
        P.derivative.eval (ambientGreenSheet F w))) w := by
  let f := ambientGreenSheet F
  have hs : ambientGreenStrip a b ∈ 𝓝 w := (isOpen_Ioo.preimage continuous_re).mem_nhds hw
  have e : (fun z => P.eval (f z)) =ᶠ[𝓝 w] ambientGreenTarget n := by
    filter_upwards [hs] with z hz
    change P.eval (ambientGreenSheet F z) = greenLevelTarget n z.re z.im
    rw [ambientGreenSheet,dif_pos hz]
    exact hEq (⟨z.re,hz⟩,z.im)
  have hne : P.derivative.eval (f w) ≠ 0 := by
    simpa only [f,ambientGreenSheet,dif_pos hw] using hreg (⟨w.re,hw⟩,w.im)
  let g := (P.hasStrictDerivAt (f w)).localInverse P.eval _ _ hne
  have G : HasDerivAt g (P.derivative.eval (f w))⁻¹ (P.eval (f w)) :=
    ((P.hasStrictDerivAt (f w)).to_localInverse hne).hasDerivAt
  have e0 : P.eval (f w) = ambientGreenTarget n w := e.self_of_nhds
  rw [e0] at G
  have Id := (P.hasStrictDerivAt (f w)).eventually_left_inverse hne
  have Eq : f =ᶠ[𝓝 w] g ∘ ambientGreenTarget n := by
    filter_upwards [(ambientGreenSheet_continuousAt F hw).tendsto.eventually Id,e] with z hz he
    change g (P.eval (f z))=f z at hz
    exact hz.symm.trans (congrArg g he)
  have D := ((G.hasFDerivAt.restrictScalars ℝ).comp w
    (hasFDerivAt_ambientGreenTarget n w)).congr_of_eventuallyEq Eq
  have M : ((ContinuousLinearMap.toSpanSingleton ℂ (P.derivative.eval (f w))⁻¹).restrictScalars ℝ).comp
      (greenSheetDerivative n (ambientGreenTarget n w)) =
      greenSheetDerivative n (P.eval (f w) / P.derivative.eval (f w)) := by
    apply ContinuousLinearMap.ext
    intro x
    simp only [greenSheetDerivative,add_apply,ContinuousLinearMap.smulRight_apply,
      ContinuousLinearMap.comp_apply,ContinuousLinearMap.coe_restrictScalars',
      ContinuousLinearMap.toSpanSingleton_apply,smul_eq_mul,Complex.real_smul,e0,div_eq_mul_inv]
    ring
  exact M ▸ D

theorem greenSheetDerivative_det (n : ℝ) (v : ℂ) :
    (greenSheetDerivative n v).det = n * ‖v‖^2 := by
  change LinearMap.det (greenSheetDerivative n v).toLinearMap = _
  rw [← LinearMap.det_toMatrix Complex.basisOneI, Matrix.det_fin_two, Complex.sq_norm, Complex.normSq_apply]
  simp [LinearMap.toMatrix_apply, Complex.coe_basisOneI, Complex.coe_basisOneI_repr,
    greenSheetDerivative, Complex.mul_re, Complex.mul_im]
  ring

end
end Lemniscate22
#print axioms Lemniscate22.ambientGreenSheet_hasFDerivAt
#print axioms Lemniscate22.greenSheetDerivative_det
