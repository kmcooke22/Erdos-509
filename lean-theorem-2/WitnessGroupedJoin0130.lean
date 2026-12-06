import WitnessEndpoint
import GroupedJoin0130
import WitnessLemma22Part0133
import WitnessLemma22Part0134

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0130 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0130.AllLeaves (TimeAreaData Y) ⟨(449/1600),(3653/12800),(51/200),(151/400)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0133 tree_Lemma22Part0134 ⟨(449/1600),(3653/12800),(51/200),(151/400)⟩ ⟨(449/1600),(1449/5120),(51/200),(151/400)⟩ ⟨(1449/5120),(3653/12800),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0133 h) (verified_timearea_Lemma22Part0134 h)

end Lemniscate22
