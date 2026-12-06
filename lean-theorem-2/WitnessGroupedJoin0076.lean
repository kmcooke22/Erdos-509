import WitnessEndpoint
import GroupedJoin0076
import WitnessLemma22Part0080
import WitnessLemma22Part0081

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0076 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0076.AllLeaves (TimeAreaData Y) ⟨(3409/12800),(347/1280),(51/200),(151/400)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0080 tree_Lemma22Part0081 ⟨(3409/12800),(347/1280),(51/200),(151/400)⟩ ⟨(3409/12800),(6879/25600),(51/200),(151/400)⟩ ⟨(6879/25600),(347/1280),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0080 h) (verified_timearea_Lemma22Part0081 h)

end Lemniscate22
