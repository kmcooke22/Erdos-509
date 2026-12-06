import WitnessEndpoint
import GroupedJoin0163
import WitnessLemma22Part0167
import WitnessLemma22Part0168

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0163 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0163.AllLeaves (TimeAreaData Y) ⟨(1857/6400),(151/512),(51/200),(151/400)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0167 tree_Lemma22Part0168 ⟨(1857/6400),(151/512),(51/200),(151/400)⟩ ⟨(1857/6400),(7489/25600),(51/200),(151/400)⟩ ⟨(7489/25600),(151/512),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0167 h) (verified_timearea_Lemma22Part0168 h)

end Lemniscate22
