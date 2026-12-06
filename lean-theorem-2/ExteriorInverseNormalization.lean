import PolynomialExteriorHolomorphicInverse
open scoped Topology Polynomial
namespace Lemniscate22
open Set Complex Polynomial Filter Metric Bornology
noncomputable section

theorem polynomial_inverse_normalized_at_infinity {P : ℂ[X]} (hd : 0<P.natDegree)
    {v : ℝ} {G F : ℂ → ℂ}
    (hG : Tendsto (fun z => G z/z) (cobounded ℂ) (𝓝 1))
    (hP : ∀ w : ℂ, v<‖w‖^P.natDegree → P.eval (F w)=w^P.natDegree)
    (hInv : ∀ w : ℂ, v<‖w‖^P.natDegree → G (F w)=w) :
    Tendsto (fun w => F w/w) (cobounded ℂ) (𝓝 1) := by
  have hInf : Tendsto (fun w : ℂ => ‖w‖^P.natDegree) (cobounded ℂ) atTop := by
    have HT := ((X:ℂ[X])^P.natDegree).tendsto_norm_atTop
      (natDegree_pos_iff_degree_pos.mp (by simpa [natDegree_X_pow] using hd))
      (tendsto_norm_cobounded_atTop (E := ℂ))
    simpa [eval_pow,norm_pow] using HT
  have hS : ∀ᶠ w : ℂ in cobounded ℂ, v<‖w‖^P.natDegree :=
    hInf.eventually (eventually_gt_atTop v)
  have hFt : Tendsto F (cobounded ℂ) (cobounded ℂ) := by
    apply tendsto_norm_atTop_iff_cobounded.mp
    refine tendsto_atTop.2 fun R => ?_
    obtain ⟨C,hC⟩ :=
      ((isCompact_closedBall (0:ℂ) R).image P.continuous).isBounded.exists_norm_le
    filter_upwards [hS,hInf.eventually (eventually_gt_atTop C)] with w hw hpow
    by_contra! H
    have E : F w∈closedBall (0:ℂ) R := mem_closedBall_zero_iff.mpr H.le
    have HF := hC _ ⟨F w,E,rfl⟩
    change ‖P.eval (F w)‖≤C at HF
    rw [hP w hw,norm_pow] at HF
    exact hpow.not_ge HF
  have H := (hG.comp hFt).inv₀ (one_ne_zero : (1:ℂ)≠0)
  have H' : Tendsto (fun w => (G (F w)/F w)⁻¹) (cobounded ℂ) (𝓝 1) := by
    simpa only [Function.comp_apply,inv_one] using H
  apply H'.congr'
  filter_upwards [hS] with w hw
  rw [hInv w hw, inv_div]

theorem polynomial_exterior_inverse_normalized {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {u v : ℝ} (hu : 0≤u) (huv : u<v)
    (hK : IsConnected {w : ℂ | ‖P.eval w‖≤u}) :
    let S := {w : ℂ | v<‖w‖^P.natDegree}
    ∃ F : ℂ → ℂ, BijOn F S {z : ℂ | v<‖P.eval z‖} ∧ (∀ w∈S, AnalyticAt ℂ F w) ∧
      (∀ w∈S, P.eval (F w)=w^P.natDegree) ∧
      Tendsto (fun w => F w/w) (cobounded ℂ) (𝓝 1) := by
  intro S
  obtain ⟨G,F,hG,hInv,hF,hGa,hFa,hP,hGInf⟩ := polynomial_exterior_inverse hm hd hu huv hK
  refine ⟨F,BijOn.symm hInv.symm hG,hFa,hP,?_⟩
  exact polynomial_inverse_normalized_at_infinity hd hGInf hP hInv.2
end
end Lemniscate22
#print axioms Lemniscate22.polynomial_exterior_inverse_normalized
