import LemniscateTheoremTwoConditional
import ExteriorSharpDistortionProof
import Proposition15Final

namespace Lemniscate22
open Set

/-- The manuscript's Proposition 15 as consumed by the last-merger proof. -/
theorem proposition15_verified : LemniscateProp15 := by
  intro t m ht hm hm₂ hWidths hRadius hArea hSharp
  exact proposition15_angular ht hm hm₂ hWidths hRadius hArea hSharp

/-- Theorem 2(a), including actual finite-cover attainment at the bound. -/
theorem theorem2a_exact_22 : Theorem2a :=
  theorem2a_from_distortion_and_certificate exterior_sharp_distortion_verified proposition15_verified

/-- Theorem 2(b), the capacity-scaled bound for compact planar sets. -/
theorem theorem2b_exact_22 {K : Set ℂ} (hK : IsCompact K) :
    diskCoverContent K ≤ (11/5:ℝ)*Complex.logCapacity K :=
  theorem2b_from_distortion_and_certificate
    exterior_sharp_distortion_verified proposition15_verified hK

end Lemniscate22

#print axioms Lemniscate22.proposition15_verified
#print axioms Lemniscate22.theorem2a_exact_22
#print axioms Lemniscate22.theorem2b_exact_22
