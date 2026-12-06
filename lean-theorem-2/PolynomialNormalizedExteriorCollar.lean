import ExteriorInverseNormalization
import Mathlib.Analysis.SpecialFunctions.Pow.Real
open scoped Topology Polynomial
namespace Lemniscate22
open Set Complex Polynomial Filter Metric Bornology
noncomputable section

def unitExterior : Set ℂ := {w | 1<‖w‖}

theorem normalized_polynomial_exterior_collar {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {u v : ℝ} (hu : 0≤u) (huv : u<v)
    (hK : IsConnected {w : ℂ | ‖P.eval w‖≤u}) :
    let c := v ^ ((P.natDegree:ℝ)⁻¹)
    ∃ F : ℂ → ℂ, BijOn F unitExterior {z : ℂ | v<‖P.eval ((c:ℂ)*z)‖} ∧
      (∀ w∈unitExterior, AnalyticAt ℂ F w) ∧
      (∀ w∈unitExterior, P.eval ((c:ℂ)*F w) = (v:ℂ)*w^P.natDegree) ∧
      Tendsto (fun w => F w/w) (cobounded ℂ) (𝓝 1) := by
  intro c
  obtain ⟨H,hH,hHa,hHP,hHInf⟩ := polynomial_exterior_inverse_normalized hm hd hu huv hK
  have hv : 0<v := hu.trans_lt huv
  have hc : 0<c := Real.rpow_pos_of_pos hv _
  have hc₀ : (c:ℂ) ≠ 0 := ofReal_ne_zero.mpr hc.ne'
  have hcP : c^P.natDegree = v := Real.rpow_inv_natCast_pow hv.le hd.ne'
  have hcPC : (c:ℂ)^P.natDegree = (v:ℂ) := by exact_mod_cast hcP
  have htarget (w : ℂ) : v<‖(c:ℂ)*w‖^P.natDegree ↔ w∈unitExterior := by
    rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos hc,mul_pow,hcP]
    conv_lhs => arg 1; rw [← mul_one v]
    rw [mul_lt_mul_iff_right₀ hv]
    change 1 < ‖w‖^P.natDegree ↔ 1<‖w‖
    exact one_lt_pow_iff_of_nonneg (norm_nonneg _) hd.ne'
  let F (w : ℂ) := (c:ℂ)⁻¹ * H ((c:ℂ)*w)
  have hf (w : ℂ) : (c:ℂ)*F w = H ((c:ℂ)*w) := by
    rw [show F w = (c:ℂ)⁻¹ * H ((c:ℂ)*w) from rfl,← mul_assoc,mul_inv_cancel₀ hc₀,one_mul]
  refine ⟨F,⟨?_,?_,?_⟩,?_,?_,?_⟩
  · intro w hw
    change v<‖P.eval ((c:ℂ)*F w)‖
    rw [hf]
    exact hH.mapsTo ((htarget w).2 hw)
  · intro w hw z hz E
    have E₀ := congrArg (fun x : ℂ => (c:ℂ)*x) E
    change (c:ℂ)*F w = (c:ℂ)*F z at E₀
    rw [hf,hf] at E₀
    exact mul_left_cancel₀ hc₀ (hH.injOn ((htarget w).2 hw) ((htarget z).2 hz) E₀)
  · intro z hz
    obtain ⟨w,hw,hv⟩ := hH.surjOn hz
    let y := (c:ℂ)⁻¹*w
    have hy : (c:ℂ)*y=w := by dsimp [y]; rw [← mul_assoc,mul_inv_cancel₀ hc₀,one_mul]
    have hyS : y∈unitExterior := (htarget y).1 (by rwa [hy])
    refine ⟨y,hyS,mul_left_cancel₀ hc₀ ?_⟩
    rwa [hf,hy]
  · intro w hw
    have Hlin : AnalyticAt ℂ (fun w : ℂ => (c:ℂ)*w) w := analyticAt_const.mul analyticAt_id
    exact analyticAt_const.mul ((hHa _ ((htarget w).2 hw)).comp Hlin)
  · intro w hw
    rw [hf,hHP _ ((htarget w).2 hw),mul_pow,hcPC]
  · have hC : Tendsto (fun w : ℂ => (c:ℂ)*w) (cobounded ℂ) (cobounded ℂ) :=
      tendsto_norm_atTop_iff_cobounded.mp (by
        simp only [norm_mul]
        exact (tendsto_norm_cobounded_atTop (E := ℂ)).const_mul_atTop (norm_pos_iff.mpr hc₀))
    have T := hHInf.comp hC
    apply T.congr'
    filter_upwards [eventually_ne_cobounded (0:ℂ)] with w hw
    change H ((c:ℂ)*w)/((c:ℂ)*w) = (c:ℂ)⁻¹ * H ((c:ℂ)*w)/w
    field_simp [hc₀,hw]

end
end Lemniscate22
#print axioms Lemniscate22.normalized_polynomial_exterior_collar
