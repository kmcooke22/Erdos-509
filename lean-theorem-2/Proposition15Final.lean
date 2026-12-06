import WitnessCertificate22Grouped
import Proposition15Bridge
import DefinedLensClock
namespace Lemniscate22
noncomputable section

/-- No time and branch-mass pair meets (5), with the normalized lens clock
written using its angular parameter. No numerical enclosure hypotheses. -/
theorem proposition15_angular {t m : ℝ} (t0 : 0<t) (m0 : 0<m) (m1 : m≤1/2)
    (hab : 1<widthA t m+widthB t m)
    (h1 : (bound22:ℝ)<2*Real.exp t)
    (h2 : mergerQ22 definedY t m≤(Real.exp t)^2)
    (h3 : (bound22:ℝ)<Real.exp t*((2-Real.sqrt (3/4))+
      Real.sqrt ((Real.log 7/2)*(1-mergerQ22 definedY t m/(Real.exp t)^2)))) : False := by
  have c := merger_candidate_from_minimum hab h1 h2 h3
  have b := merger_candidate_lies_in_rectangle t0 m0 m1 hab c
  exact rectangle22_certified_of_lens_clock definedY_has_lens_clock_bounds _ _ b c

end
end Lemniscate22
#print axioms Lemniscate22.proposition15_angular
