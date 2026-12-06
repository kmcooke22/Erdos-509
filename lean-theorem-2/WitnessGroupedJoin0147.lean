import WitnessEndpoint
import GroupedJoin0147
import WitnessLemma22Part0151
import WitnessLemma22Part0152

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0147 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0147.AllLeaves (TimeAreaData Y) ⟨(3653/12800),(1857/6400),(51/200),(151/400)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0151 tree_Lemma22Part0152 ⟨(3653/12800),(1857/6400),(51/200),(151/400)⟩ ⟨(3653/12800),(7367/25600),(51/200),(151/400)⟩ ⟨(7367/25600),(1857/6400),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0151 h) (verified_timearea_Lemma22Part0152 h)

end Lemniscate22
