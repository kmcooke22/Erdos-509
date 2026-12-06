import PolynomialGreenStripCore
import Mathlib.GroupTheory.Perm.Cycle.Factors
import Mathlib.Dynamics.PeriodicPts.Lemmas

namespace Lemniscate22
open Set Filter Complex Polynomial Function
open scoped Topology Polynomial
noncomputable section

theorem greenLevelTarget_add_turn (n t θ : ℝ) :
    greenLevelTarget n t (θ+2*Real.pi) = greenLevelTarget n t θ := by
  unfold greenLevelTarget
  push_cast
  rw [add_mul]
  rw [← add_assoc]
  exact Complex.exp_periodic _

/-- One angular turn is a single permutation of the sheets, independent
of the height and angle at which the turn starts. -/
theorem polynomial_green_strip_monodromy (P : ℂ[X]) {a b n : ℝ}
    (s₀ : GreenStrip a b)
    (hreg : ∀ s : GreenStrip a b, ∀ z : ℂ,
      P.eval z=greenStripTarget n a b s → P.derivative.eval z≠0)
    {ι : Type*} (F : ι → C(GreenStrip a b,ℂ))
    (hEq : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hsep : ∀ s,Injective (fun i => F i s))
    (hfull : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z) :
    ∃ σ : Equiv.Perm ι, ∀ i (r : Ioo a b) θ, F i (r,θ+2*Real.pi)=F (σ i) (r,θ) := by
  classical
  let S (s : GreenStrip a b) : GreenStrip a b := (s.1,s.2+2*Real.pi)
  have hS : Continuous S := continuous_fst.prodMk (continuous_snd.add continuous_const)
  have T (s : GreenStrip a b) : greenStripTarget n a b (S s) = greenStripTarget n a b s :=
    greenLevelTarget_add_turn n s.1.val s.2
  have H (i : ι) : ∃ j,F j s₀=F i (S s₀) := hfull s₀ _ ((hEq i _).trans (T s₀))
  choose σ hσ using H
  have σi : Injective σ := fun i j e => hsep (S s₀) <|
    (hσ i).symm.trans ((congrArg (fun k => F k s₀) e).trans (hσ j))
  have σs : Surjective σ := by
    intro j
    obtain ⟨i,hi⟩ := hfull (S s₀) (F j s₀) ((hEq j _).trans (T s₀).symm)
    exact ⟨i,hsep s₀ ((hσ i).trans hi)⟩
  refine ⟨Equiv.ofBijective σ ⟨σi,σs⟩,?_⟩
  intro i r θ
  letI : ContractibleSpace (Ioo a b : Set ℝ) := (convex_Ioo a b).contractibleSpace ⟨s₀.1,s₀.1.2⟩
  letI : LocallyPathConnectedSpace (Ioo a b : Set ℝ) := (convex_Ioo a b).locallyPathConnectedSpace
  obtain ⟨f,_,uniq⟩ := P.isCoveringMapOn_eval.existsUnique_continuousMap_lifts
    (greenStripTarget n a b) (a₀ := s₀) (hEq (σ i) s₀) (fun s => by
      rintro ⟨z,hz,he⟩
      exact hreg s z he hz)
  let G : C(GreenStrip a b,ℂ) := ⟨F i ∘ S,(F i).continuous.comp hS⟩
  have g : G = f := uniq G ⟨(hσ i).symm,funext fun s => (hEq i _).trans (T s)⟩
  have h : F (σ i) = f := uniq _ ⟨rfl,funext (hEq (σ i))⟩
  exact congrArg (fun F' : C(GreenStrip a b,ℂ) => F' (r,θ)) (g.trans h.symm)

theorem green_sheet_shift_nat {a b : ℝ} {ι : Type*} (F : ι → C(GreenStrip a b,ℂ))
    (σ : Equiv.Perm ι)
    (h : ∀ i (r : Ioo a b) θ, F i (r,θ+2*Real.pi)=F (σ i) (r,θ))
    (i : ι) (r : Ioo a b) (θ : ℝ) (k : ℕ) :
    F i (r,θ+(k:ℝ)*(2*Real.pi)) = F ((σ^k) i) (r,θ) := by
  induction k generalizing θ with
  | zero => simp
  | succ k ih =>
    push_cast
    rw [add_mul,one_mul,← add_assoc]
    rw [show θ + (k:ℝ)*(2*Real.pi) + 2*Real.pi = (θ+2*Real.pi)+(k:ℝ)*(2*Real.pi) by ring,
      ih,h]
    simp only [Equiv.Perm.coe_pow,Function.iterate_succ_apply']

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_green_strip_monodromy
#print axioms Lemniscate22.green_sheet_shift_nat
