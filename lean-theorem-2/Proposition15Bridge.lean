import Rectangle22FinalBridge
import MergerTimeBound
import MergerScalarMinimum
namespace Lemniscate22
noncomputable section

theorem merger_candidate_from_minimum {Y : ℝ → ℝ} {t m : ℝ}
    (hs : 1<widthA t m+widthB t m)
    (h1 : (bound22:ℝ)<2*Real.exp t)
    (h2 : mergerQ22 Y t m ≤ (Real.exp t)^2)
    (h3 : (bound22:ℝ)<Real.exp t*((2-Real.sqrt (3/4))+
      Real.sqrt ((Real.log 7/2)*(1-mergerQ22 Y t m/(Real.exp t)^2)))) :
    CandidateAt (Real.exp t) (widthA t m) (widthB t m)
      (Y (t/m)) (Y (t/(1-m))) (2-Real.sqrt (3/4)) (Real.log 7/2) := by
  refine ⟨mergerMinimizer Y t m, ?_, ?_,h1,h2,h3⟩
  · exact le_max_left _ _
  · exact max_le (by linarith) (min_le_left _ _)

theorem merger_candidate_lies_in_rectangle {Y : ℝ → ℝ} {t m : ℝ}
    (t0 : 0<t) (m0 : 0<m) (mh : m≤1/2)
    (hs : 1<widthA t m+widthB t m)
    (H : CandidateAt (Real.exp t) (widthA t m) (widthB t m)
      (Y (t/m)) (Y (t/(1-m))) (2-Real.sqrt (3/4)) (Real.log 7/2)) :
    rectangle22.Contains t m := by
  obtain ⟨x,l,r,c,P⟩ := H
  have t1 := merger_time_upper t0 m0 (by linarith) hs
  have bounds := time_bounds c t1
  have ml : (1/100:ℝ)<m := by
    by_contra! h
    exact (not_lt_of_ge hs.le) (by
      have D := small_mass_impossible bounds.1.le bounds.2.le m0 h
      exact D)
  change (((9/100:ℚ):ℝ)≤t ∧ t≤((7/10:ℚ):ℝ) ∧ ((1/100:ℚ):ℝ)≤m ∧ m≤((1/2:ℚ):ℝ))
  push_cast
  exact ⟨bounds.1.le,bounds.2.le,ml.le,mh⟩

end
end Lemniscate22
#print axioms Lemniscate22.merger_candidate_from_minimum
#print axioms Lemniscate22.merger_candidate_lies_in_rectangle
