import Mathlib.Analysis.Complex.CoveringMap
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Homotopy.Lifting

namespace Lemniscate22
open Set Filter Complex Polynomial Function
open scoped Topology Polynomial
noncomputable section

theorem covering_chart_sheets {X Y A : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace A] [SimplyConnectedSpace A] [LocallyPathConnectedSpace A]
    {p : X→Y} {s : Set Y} (cover : IsCoveringMapOn p s)
    (f : C(A,Y)) (a₀ : A) (hf : ∀ a,f a∈s) :
    ∃ F : {x : X // p x=f a₀} → C(A,X),
      (∀ e,F e a₀=e.val) ∧ (∀ e a,p (F e a)=f a) ∧
      (∀ a,Injective (fun e => F e a)) ∧ (∀ a x,p x=f a → ∃ e,F e a=x) := by
  classical
  have witness (e : {x : X // p x=f a₀}) :=
    cover.existsUnique_continuousMap_lifts f (a₀ := a₀) e.2 hf
  choose F hF hU using witness
  have comp (e : {x : X // p x=f a₀}) : p ∘ F e = f := (hF e).2
  refine ⟨F,fun e => (hF e).1,fun e a => congrFun (comp e) a,?_,?_⟩
  · intro a e e' eq
    obtain ⟨g,hg,gu⟩ := cover.existsUnique_continuousMap_lifts f
      (a₀ := a) (congrFun (comp e) a) hf
    have e₁ := gu (F e) ⟨rfl,comp e⟩
    have e₂ := gu (F e') ⟨eq.symm,comp e'⟩
    apply Subtype.ext
    rw [← (hF e).1,← (hF e').1,e₁,e₂]
  · intro a x hx
    obtain ⟨g,hg,_⟩ := cover.existsUnique_continuousMap_lifts f (a₀ := a) hx hf
    let e : {x : X // p x=f a₀} := ⟨g a₀,congrFun hg.2 a₀⟩
    refine ⟨e,?_⟩
    rw [← hU e g ⟨rfl,hg.2⟩]
    exact hg.1

abbrev GreenStrip (a b : ℝ) : Type := ↥(Ioo a b : Set ℝ) × ℝ

def greenLevelTarget (n t φ : ℝ) : ℂ :=
  Complex.exp (((n*t:ℝ):ℂ)+(φ:ℂ)*Complex.I)

def greenStripTarget (n a b : ℝ) : C(GreenStrip a b,ℂ) :=
  ⟨fun t => greenLevelTarget n t.1.val t.2,by unfold greenLevelTarget; fun_prop⟩

theorem greenLevelTarget_ne_zero (n t φ : ℝ) : greenLevelTarget n t φ≠0 :=
  Complex.exp_ne_zero _

theorem polynomial_green_strip_sheets (P : ℂ[X]) {a b n : ℝ}
    (a₀ : GreenStrip a b)
    (hreg : ∀ s : GreenStrip a b, ∀ z : ℂ,
      P.eval z=greenStripTarget n a b s → P.derivative.eval z≠0) :
    ∃ F : {z : ℂ // P.eval z=greenStripTarget n a b a₀} → C(GreenStrip a b,ℂ),
      (∀ e,F e a₀=e.val) ∧ (∀ e s,P.eval (F e s)=greenStripTarget n a b s) ∧
      (∀ s,Injective (fun e => F e s)) ∧
      (∀ s z,P.eval z=greenStripTarget n a b s → ∃ e,F e s=z) := by
  letI : ContractibleSpace (Ioo a b : Set ℝ) := (convex_Ioo a b).contractibleSpace ⟨a₀.1,a₀.1.2⟩
  letI : LocallyPathConnectedSpace (Ioo a b : Set ℝ) := (convex_Ioo a b).locallyPathConnectedSpace
  apply covering_chart_sheets P.isCoveringMapOn_eval (greenStripTarget n a b) a₀
  intro s
  rintro ⟨z,hz,he⟩
  exact hreg s z he hz

end
end Lemniscate22
#print axioms Lemniscate22.covering_chart_sheets
#print axioms Lemniscate22.polynomial_green_strip_sheets
