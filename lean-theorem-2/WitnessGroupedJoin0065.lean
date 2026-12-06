import WitnessEndpoint
import GroupedJoin0065
import WitnessLemma22Part0068
import WitnessLemma22Part0069

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0065 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0065.AllLeaves (TimeAreaData Y) ⟨(837/3200),(3409/12800),(51/200),(151/400)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0068 tree_Lemma22Part0069 ⟨(837/3200),(3409/12800),(51/200),(151/400)⟩ ⟨(837/3200),(6757/25600),(51/200),(151/400)⟩ ⟨(6757/25600),(3409/12800),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0068 h) (verified_timearea_Lemma22Part0069 h)

end Lemniscate22
