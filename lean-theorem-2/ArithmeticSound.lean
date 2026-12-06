import ArithmeticLeaf

namespace Lemniscate22
noncomputable section

def CandidateAt (c a b u v base gain : ℝ) : Prop :=
  ∃ x : ℝ,
    1-b ≤ x ∧ x ≤ a ∧ (bound22 : ℝ) < 2*c ∧
    let Q := (bound22 : ℝ)^2 * branchCost u v x
    Q ≤ c^2 ∧ (bound22 : ℝ) < c*(base+Real.sqrt (gain*(1-Q/c^2)))

structure Encloses (baseUp gainUp : ℚ) (w : Bounds)
    (c a b u v base gain : ℝ) : Prop where
  cPos : 0 < c
  cBound : c ≤ w.cUp
  aBound : a ≤ w.aUp
  bBound : b ≤ w.bUp
  uBound : (w.uLo : ℝ) ≤ u
  vBound : (w.vLo : ℝ) ≤ v
  baseBound : base ≤ baseUp
  gainPos : 0 ≤ gain
  gainBound : gain ≤ gainUp

private theorem areaCheck_sound {w : Bounds} {u v x : ℝ} (h : areaCheck w)
    (hu : (w.uLo : ℝ) ≤ u) (hv : (w.vLo : ℝ) ≤ v)
    (hl : (1:ℝ)-(w.bUp : ℝ) ≤ x) (hr : x ≤ (w.aUp : ℝ)) :
    (w.areaLo : ℝ) ≤ (bound22 : ℝ)^2*branchCost u v x := by
  have a : (w.areaLo : ℝ) ≤ (ratArea w : ℝ) := by exact_mod_cast h.2.2.2
  rw [ratArea_cast] at a
  have u0 : 0 ≤ (w.uLo : ℝ) := by exact_mod_cast h.1
  have v0 : 0 ≤ (w.vLo : ℝ) := by exact_mod_cast h.2.1
  exact a.trans (mul_le_mul_of_nonneg_left (box_cost_lower u0 v0 hu hv hl hr) (sq_nonneg _))

/-- The real implication for each of the four rational discard tests.
This still requires all six real bounds and both constants to be justified. -/
theorem arithmetic_sound {baseUp gainUp : ℚ} {w : Bounds} (kind : Fin 4)
    {c a b u v base gain : ℝ} (e : Encloses baseUp gainUp w c a b u v base gain)
    (hk : checkArithmetic baseUp gainUp w kind = true) :
    ¬ CandidateAt c a b u v base gain := by
  have h : arith baseUp gainUp w kind := of_decide_eq_true hk
  rintro ⟨x,hL,hR,hC,hA,hRad⟩
  let Q := (bound22 : ℝ)^2*branchCost u v x
  change Q ≤ c^2 at hA
  change (bound22 : ℝ)<c*(base+Real.sqrt (gain*(1-Q/c^2))) at hRad
  have lx : (1:ℝ)-(w.bUp : ℝ) ≤ x := by linarith [e.bBound]
  have rx : x ≤ (w.aUp : ℝ) := hR.trans e.aBound
  have cw : 0 < (w.cUp : ℝ) := e.cPos.trans_le e.cBound
  fin_cases kind
  · have H : 2*(w.cUp : ℝ) ≤ (bound22 : ℝ) := by exact_mod_cast h
    linarith [e.cBound]
  · have H : (w.aUp : ℝ) < 1-(w.bUp : ℝ) := by exact_mod_cast h
    exact (not_lt_of_ge (lx.trans rx)) H
  · change areaCheck w ∧ w.cUp^2 < w.areaLo at h
    have H : (w.cUp : ℝ)^2 < (w.areaLo : ℝ) := by exact_mod_cast h.2
    exact (not_lt_of_ge (((areaCheck_sound h.1 e.uBound e.vBound lx rx).trans hA).trans
      ((sq_le_sq₀ e.cPos.le cw.le).2 e.cBound))) H
  · change areaCheck w ∧ radiusCheck baseUp gainUp w at h
    have L0 : 0 ≤ (w.areaLo : ℝ) := by exact_mod_cast h.1.2.2.1
    have LQ : (w.areaLo : ℝ) ≤ Q := areaCheck_sound h.1 e.uBound e.vBound lx rx
    let s := (bound22 : ℝ)/(w.cUp : ℝ) - (baseUp : ℝ)
    have s0 : 0 ≤ s := by
      change 0 ≤ (bound22 : ℝ)/(w.cUp : ℝ) - (baseUp : ℝ)
      exact_mod_cast h.2.2.1
    have s2 : (gainUp : ℝ)*(1-(w.areaLo : ℝ)/(w.cUp : ℝ)^2) ≤ s^2 := by
      change (gainUp : ℝ)*(1-(w.areaLo : ℝ)/(w.cUp : ℝ)^2) ≤
        ((bound22 : ℝ)/(w.cUp : ℝ)-(baseUp : ℝ))^2
      exact_mod_cast h.2.2.2
    have Bs : (baseUp : ℝ)+s=(bound22 : ℝ)/(w.cUp : ℝ) := by unfold s; ring
    have prod : (w.cUp : ℝ)*((baseUp : ℝ)+s) ≤ (bound22 : ℝ) := by
      rw [Bs,mul_div_cancel₀ _ cw.ne']
    have ns : 0 ≤ (baseUp : ℝ)+s := by rw [Bs]; exact div_nonneg (by norm_num [bound22]) cw.le
    have d0 : 0 ≤ 1-Q/c^2 :=
      sub_nonneg.mpr ((div_le_one (sq_pos_of_pos e.cPos)).mpr hA)
    exact (radius_box_discard L0 LQ e.cPos e.cBound d0 le_rfl
      e.baseBound e.gainPos e.gainBound s0 s2 prod ns) hRad

end
end Lemniscate22
#print axioms Lemniscate22.arithmetic_sound
