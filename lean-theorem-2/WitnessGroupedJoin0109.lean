import WitnessEndpoint
import GroupedJoin0109
import WitnessLemma22Part0114
import WitnessLemma22Part0115

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0109 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0109.AllLeaves (TimeAreaData Y) ⟨(3531/12800),(449/1600),(51/200),(151/400)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0114 tree_Lemma22Part0115 ⟨(3531/12800),(449/1600),(51/200),(151/400)⟩ ⟨(3531/12800),(7123/25600),(51/200),(151/400)⟩ ⟨(7123/25600),(449/1600),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0114 h) (verified_timearea_Lemma22Part0115 h)

end Lemniscate22
