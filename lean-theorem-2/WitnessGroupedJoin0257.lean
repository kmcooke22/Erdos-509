import WitnessEndpoint
import GroupedJoin0257
import WitnessLemma22Part0258
import WitnessLemma22Part0259
import WitnessLemma22Part0260

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0256 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0256.AllLeaves (TimeAreaData Y) ⟨(219/400),(499/800),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0258 tree_Lemma22Part0259 ⟨(219/400),(499/800),(1/100),(1/2)⟩ ⟨(219/400),(937/1600),(1/100),(1/2)⟩ ⟨(937/1600),(499/800),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0258 h) (verified_timearea_Lemma22Part0259 h)

theorem verified_timearea_Join0257 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0257.AllLeaves (TimeAreaData Y) ⟨(219/400),(7/10),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0256 tree_Lemma22Part0260 ⟨(219/400),(7/10),(1/100),(1/2)⟩ ⟨(219/400),(499/800),(1/100),(1/2)⟩ ⟨(499/800),(7/10),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0256 h) (verified_timearea_Lemma22Part0260 h)

end Lemniscate22
