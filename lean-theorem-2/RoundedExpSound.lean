import RoundedExp

set_option maxHeartbeats 1200000
namespace Lemniscate22

theorem down_mono : Monotone down := by
  intro a b hab
  unfold down
  apply div_le_div_of_nonneg_right _ grid_pos.le
  exact_mod_cast Int.floor_mono (mul_le_mul_of_nonneg_right hab grid_pos.le)

theorem down_one : down 1 = 1 := by
  have g : grid=((10^15:ℤ):ℚ) := by norm_num [grid]
  rw [down,one_mul,g,Int.floor_intCast]
  norm_num

theorem reduced_lo_ge_one {x : ℚ} (hx : 0 ≤ x) : 1 ≤ (reduced x).1 := by
  have h : 1 ≤ expPolyQ 19 x := by
    have a := expPoly_one_le (x:=(x:ℝ)) (by exact_mod_cast hx) (by decide : 0<19)
    rw [← cast_expPolyQ] at a
    exact_mod_cast a
  change 1 ≤ down (expPolyQ 19 x)
  simpa only [down_one] using down_mono h

private theorem half_cert (fuel : ℕ) (x : ℚ) (h0 : 0≤x)
    (h : x ≤ (2:ℚ)^fuel/2) :
    0 ≤ (halveDecision fuel x).2 ∧ (halveDecision fuel x).2 ≤ 1/2 ∧
      x = 2^(halveDecision fuel x).1*(halveDecision fuel x).2 := by
  induction fuel generalizing x with
  | zero =>
      simp only [halveDecision,pow_zero,one_mul]
      exact ⟨h0,by simpa using h,trivial⟩
  | succ n ih =>
      by_cases zx : x≤1/2
      · have Z : halveDecision (n+1) x = (0,x) := by
          unfold halveDecision
          rw [if_pos zx]
        rw [Z]
        simp only [pow_zero,one_mul]
        exact ⟨h0,zx,trivial⟩
      · have h' : x/2 ≤ (2:ℚ)^n/2 := by rw [pow_succ] at h; linarith
        obtain ⟨a,b,c⟩ := ih (x/2) (by positivity) h'
        simp only [halveDecision,zx,if_false,pow_succ]
        exact ⟨a,b, by linarith only [c]⟩

private theorem square_sound (n : ℕ) (z : ℝ) (w : ℚ×ℚ)
    (h0 : 1≤w.1) (hl : (w.1:ℝ)≤Real.exp z) (hu : Real.exp z≤(w.2:ℝ)) :
    1≤(repeatedSquare n w).1 ∧
    ((repeatedSquare n w).1:ℝ)≤Real.exp ((2:ℝ)^n*z) ∧
    Real.exp ((2:ℝ)^n*z)≤((repeatedSquare n w).2:ℝ) := by
  induction n generalizing z w with
  | zero => simpa [repeatedSquare] using And.intro h0 (And.intro hl hu)
  | succ n ih =>
      let S : ℚ×ℚ := (down (w.1^2),up (w.2^2))
      have hl0 : (0:ℝ) ≤ (w.1:ℝ) := by exact_mod_cast (zero_le_one.trans h0)
      have hc1 : (1:ℚ)≤w.1^2 := by nlinarith [sq_nonneg (w.1-1)]
      have gz : 1≤S.1 := by simpa [S,down_one] using down_mono hc1
      have exp2 : Real.exp (2*z)=(Real.exp z)^2 := by
        rw [two_mul,Real.exp_add,pow_two]
      have hlo : (S.1:ℝ)≤Real.exp (2*z) := by
        have hQ := down_le (w.1^(2:ℕ))
        have h : (S.1:ℝ)≤(w.1:ℝ)^2 := by
          simpa only [S,Rat.cast_pow] using (Rat.cast_le.mpr hQ)
        rw [exp2]
        exact h.trans (pow_le_pow_left₀ hl0 hl _)
      have hup : Real.exp (2*z)≤(S.2:ℝ) := by
        have hQ := le_up (w.2^(2:ℕ))
        have h : (w.2:ℝ)^2≤(S.2:ℝ) := by
          simpa only [S,Rat.cast_pow] using (Rat.cast_le.mpr hQ)
        rw [exp2]
        exact (pow_le_pow_left₀ (Real.exp_pos _).le hu _).trans h
      have out := ih (2*z) S gz hlo hup
      simpa [repeatedSquare,S,pow_succ,mul_assoc] using out

theorem positiveExpBounds_sound (fuel : ℕ) (x : ℚ) (h0 : 0≤x) (h : x≤(2:ℚ)^fuel/2) :
    1≤(positiveExpBounds fuel x).1 ∧
    ((positiveExpBounds fuel x).1:ℝ)≤Real.exp x ∧
    Real.exp x≤((positiveExpBounds fuel x).2:ℝ) := by
  obtain ⟨a,b,c⟩ := half_cert fuel x h0 h
  let z := halveDecision fuel x
  have eq : (x:ℝ)=(2:ℝ)^z.1*(z.2:ℝ) := by exact_mod_cast c
  obtain ⟨_,lo,hi⟩ := reduced_sound z.2 a b
  have o := square_sound z.1 (z.2:ℝ) (reduced z.2) (reduced_lo_ge_one a) lo hi
  simpa only [←eq,positiveExpBounds,z] using o

theorem expBounds_sound (fuel : ℕ) (x : ℚ) (h : |x|≤(2:ℚ)^fuel/2) :
    ((expBounds fuel x).1:ℝ)≤Real.exp x ∧
    Real.exp x≤((expBounds fuel x).2:ℝ) := by
  by_cases nx : x < 0
  · have hx := positiveExpBounds_sound fuel (-x) (by linarith) (by simpa [abs_of_neg nx] using h)
    obtain ⟨lo,hi⟩ := exp_reciprocal_enclosure
      (show (0:ℝ)<((positiveExpBounds fuel (-x)).1:ℝ) from zero_lt_one.trans_le
        (by exact_mod_cast hx.1)) hx.2.1 hx.2.2
    simp only [Rat.cast_neg,neg_neg] at lo hi
    simp only [expBounds,nx,if_true]
    refine ⟨?_,?_⟩
    · have a := down_le (1/(positiveExpBounds fuel (-x)).2)
      have ar : (down (1/(positiveExpBounds fuel (-x)).2):ℝ)≤
          ((positiveExpBounds fuel (-x)).2:ℝ)⁻¹ := by
        have castA : (down (1/(positiveExpBounds fuel (-x)).2):ℝ)≤
            ((1/(positiveExpBounds fuel (-x)).2:ℚ):ℝ) := Rat.cast_le.mpr a
        rw [Rat.cast_div,Rat.cast_one] at castA
        simpa only [one_div] using castA
      exact ar.trans lo
    · have a := le_up (1/(positiveExpBounds fuel (-x)).1)
      have ar : ((positiveExpBounds fuel (-x)).1:ℝ)⁻¹ ≤
          (up (1/(positiveExpBounds fuel (-x)).1):ℝ) := by
        have castA : ((1/(positiveExpBounds fuel (-x)).1:ℚ):ℝ)≤
            (up (1/(positiveExpBounds fuel (-x)).1):ℝ) := Rat.cast_le.mpr a
        rw [Rat.cast_div,Rat.cast_one] at castA
        simpa only [one_div] using castA
      exact hi.trans ar
  · have hx := positiveExpBounds_sound fuel x (le_of_not_gt nx)
      (by simpa [abs_of_nonneg (le_of_not_gt nx)] using h)
    simpa only [expBounds,nx,if_false] using hx.2

end Lemniscate22
#print axioms Lemniscate22.expBounds_sound
