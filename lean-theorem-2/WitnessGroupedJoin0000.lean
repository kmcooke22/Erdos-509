import WitnessEndpoint
import GroupedJoin0000
import WitnessLemma22Part0000
import WitnessLemma22Part0001

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0000 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0000.AllLeaves (TimeAreaData Y) ⟨(9/100),(133/800),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0000 tree_Lemma22Part0001 ⟨(9/100),(133/800),(1/100),(1/2)⟩ ⟨(9/100),(41/320),(1/100),(1/2)⟩ ⟨(41/320),(133/800),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0000 h) (verified_timearea_Lemma22Part0001 h)

end Lemniscate22
