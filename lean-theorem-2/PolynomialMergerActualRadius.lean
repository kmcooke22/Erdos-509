import PolynomialRadiusScale
import PolynomialRadiusTwo
import PolynomialAreaAtInfinity

namespace Lemniscate22
open Set Metric MeasureTheory Complex Filter Polynomial
open scoped Topology Polynomial

/-- The radius estimate holds at the possibly critical merger level
itself. Prove it on higher contours and pass down, using exact area
continuity; no regularity is assumed at the merger. -/
theorem polynomial_connected_level_radii (hDist : ExteriorSharpDistortion)
    (P : ℂ[X]) (hm : P.Monic) (hd : 0<P.natDegree) (T : ℝ)
    (hConn : IsConnected {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*T)}) :
    let K := {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*T)}
    let A := polynomialLogSublevelArea P P.natDegree T/Real.pi
    ∃ c : ℂ, K ⊆ closedBall c (2*Real.exp T) ∧
      K ⊆ closedBall c (Real.exp T*(2-Real.sqrt 3/2 +
          Real.sqrt ((Real.log 7/2)*(1-A/(Real.exp T)^2)))) := by
  intro K A
  have hn : (0:ℝ)<P.natDegree := by exact_mod_cast hd
  have hK : IsCompact K := isCompact_polynomial_norm_sublevel P hd _
  obtain ⟨c,R,_,hc,hMin⟩ := exists_smallest_closedBall hK hConn.nonempty
  let E (t : ℝ) := {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)}
  let F (t : ℝ) := Real.exp t*(2-Real.sqrt 3/2+
    Real.sqrt ((Real.log 7/2)*(1-(volume (E t)).toReal/Real.pi/(Real.exp t)^2)))
  have hF : Continuous F := by
    have hA : Continuous (fun t => (volume (E t)).toReal) :=
      (continuous_polynomial_sublevel_real_area P hd).comp
        (Real.continuous_exp.comp (continuous_const.mul continuous_id))
    unfold F
    apply Real.continuous_exp.mul
    apply continuous_const.add
    apply Real.continuous_sqrt.comp
    apply continuous_const.mul
    apply continuous_const.sub
    exact ((hA.div_const Real.pi).div (Real.continuous_exp.pow 2)
      (fun t => pow_ne_zero _ (Real.exp_pos t).ne'))
  have hAt (t : ℝ) (ht : T<t) : R≤2*Real.exp t ∧ R≤F t := by
    let u := Real.exp ((P.natDegree:ℝ)*T)
    let v := Real.exp ((P.natDegree:ℝ)*t)
    have hu : 0≤u := (Real.exp_pos _).le
    have huv : u<v := Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left ht hn)
    have he : v ^ ((P.natDegree:ℝ)⁻¹) = Real.exp t := by
      dsimp [v]
      rw [← Real.exp_mul]
      congr 1
      field_simp [hn.ne']
    have hSub : K⊆E t := fun z hz => (show ‖P.eval z‖≤u from hz).trans huv.le
    obtain ⟨a,ha⟩ := polynomial_radius_two hDist hm hd hu huv hConn
    obtain ⟨b,hb⟩ := polynomial_radius_three_quarters hDist hm hd hu huv hConn
    rw [he] at ha hb
    have h₁ := hMin ((Real.exp t:ℂ)*a) (Real.exp t*2)
      (hSub.trans (polynomial_scaled_level_disk P (Real.exp_pos t) v ha))
    have h₂ := hMin ((Real.exp t:ℂ)*b) _
      (hSub.trans (polynomial_scaled_level_disk P (Real.exp_pos t) v hb))
    rw [polynomial_scaled_level_area P (Real.exp_pos t) v] at h₂
    have hdiv : (volume (E t)).toReal / (Real.exp t)^2 / Real.pi =
        (volume (E t)).toReal / Real.pi / (Real.exp t)^2 := by ring
    change R ≤ Real.exp t * (2-Real.sqrt 3/2 +
      Real.sqrt ((Real.log 7/2)*(1-(volume (E t)).toReal/(Real.exp t)^2/Real.pi))) at h₂
    rw [hdiv] at h₂
    exact ⟨by simpa only [mul_comm] using h₁,h₂⟩
  have hL : Tendsto (fun t => 2*Real.exp t) (𝓝[>] T) (𝓝 (2*Real.exp T)) :=
    ((continuous_const.mul Real.continuous_exp).continuousAt :
      ContinuousAt (fun t => (2:ℝ)*Real.exp t) T).tendsto.mono_left nhdsWithin_le_nhds
  have hR₁ : R≤2*Real.exp T := le_of_tendsto_of_tendsto tendsto_const_nhds hL (by
    filter_upwards [self_mem_nhdsWithin] with t ht
    exact (hAt t ht).1)
  have hF' : Tendsto F (𝓝[>] T) (𝓝 (F T)) :=
    hF.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
  have hR₂ : R≤F T := le_of_tendsto_of_tendsto tendsto_const_nhds hF' (by
      filter_upwards [self_mem_nhdsWithin] with t ht
      exact (hAt t ht).2)
  refine ⟨c,hc.trans (closedBall_subset_closedBall hR₁),?_⟩
  exact hc.trans (closedBall_subset_closedBall hR₂)

end Lemniscate22
#print axioms Lemniscate22.polynomial_connected_level_radii
