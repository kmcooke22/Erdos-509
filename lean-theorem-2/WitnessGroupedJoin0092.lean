import WitnessEndpoint
import GroupedJoin0092
import WitnessLemma22Part0096
import WitnessLemma22Part0097

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0092 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0092.AllLeaves (TimeAreaData Y) ⟨(347/1280),(3531/12800),(51/200),(151/400)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0096 tree_Lemma22Part0097 ⟨(347/1280),(3531/12800),(51/200),(151/400)⟩ ⟨(347/1280),(7001/25600),(51/200),(151/400)⟩ ⟨(7001/25600),(3531/12800),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0096 h) (verified_timearea_Lemma22Part0097 h)

end Lemniscate22
