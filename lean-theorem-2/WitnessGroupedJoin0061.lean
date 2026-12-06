import WitnessEndpoint
import GroupedJoin0061
import WitnessLemma22Part0057
import WitnessLemma22Part0058
import WitnessLemma22Part0059
import WitnessLemma22Part0060
import WitnessLemma22Part0061
import WitnessLemma22Part0062
import WitnessLemma22Part0063
import WitnessLemma22Part0064
import WitnessLemma22Part0065
import WitnessLemma22Part0066

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0053 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0053.AllLeaves (TimeAreaData Y) ⟨(3287/12800),(837/3200),(51/200),(151/400)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0057 tree_Lemma22Part0058 ⟨(3287/12800),(837/3200),(51/200),(151/400)⟩ ⟨(3287/12800),(1327/5120),(51/200),(151/400)⟩ ⟨(1327/5120),(837/3200),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0057 h) (verified_timearea_Lemma22Part0058 h)

theorem verified_timearea_Join0054 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0054.AllLeaves (TimeAreaData Y) ⟨(3287/12800),(1327/5120),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0059 tree_Lemma22Part0060 ⟨(3287/12800),(1327/5120),(151/400),(351/800)⟩ ⟨(3287/12800),(13209/51200),(151/400),(351/800)⟩ ⟨(13209/51200),(1327/5120),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0059 h) (verified_timearea_Lemma22Part0060 h)

theorem verified_timearea_Join0055 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0055.AllLeaves (TimeAreaData Y) ⟨(3287/12800),(1327/5120),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0061 tree_Lemma22Part0062 ⟨(3287/12800),(1327/5120),(351/800),(1/2)⟩ ⟨(3287/12800),(13209/51200),(351/800),(1/2)⟩ ⟨(13209/51200),(1327/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0061 h) (verified_timearea_Lemma22Part0062 h)

theorem verified_timearea_Join0056 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0056.AllLeaves (TimeAreaData Y) ⟨(3287/12800),(1327/5120),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0054 tree_Join0055 ⟨(3287/12800),(1327/5120),(151/400),(1/2)⟩ ⟨(3287/12800),(1327/5120),(151/400),(351/800)⟩ ⟨(3287/12800),(1327/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0054 h) (verified_timearea_Join0055 h)

theorem verified_timearea_Join0057 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0057.AllLeaves (TimeAreaData Y) ⟨(1327/5120),(837/3200),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0063 tree_Lemma22Part0064 ⟨(1327/5120),(837/3200),(151/400),(351/800)⟩ ⟨(1327/5120),(13331/51200),(151/400),(351/800)⟩ ⟨(13331/51200),(837/3200),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0063 h) (verified_timearea_Lemma22Part0064 h)

theorem verified_timearea_Join0058 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0058.AllLeaves (TimeAreaData Y) ⟨(1327/5120),(837/3200),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0065 tree_Lemma22Part0066 ⟨(1327/5120),(837/3200),(351/800),(1/2)⟩ ⟨(1327/5120),(13331/51200),(351/800),(1/2)⟩ ⟨(13331/51200),(837/3200),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0065 h) (verified_timearea_Lemma22Part0066 h)

theorem verified_timearea_Join0059 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0059.AllLeaves (TimeAreaData Y) ⟨(1327/5120),(837/3200),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0057 tree_Join0058 ⟨(1327/5120),(837/3200),(151/400),(1/2)⟩ ⟨(1327/5120),(837/3200),(151/400),(351/800)⟩ ⟨(1327/5120),(837/3200),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0057 h) (verified_timearea_Join0058 h)

theorem verified_timearea_Join0060 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0060.AllLeaves (TimeAreaData Y) ⟨(3287/12800),(837/3200),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0056 tree_Join0059 ⟨(3287/12800),(837/3200),(151/400),(1/2)⟩ ⟨(3287/12800),(1327/5120),(151/400),(1/2)⟩ ⟨(1327/5120),(837/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0056 h) (verified_timearea_Join0059 h)

theorem verified_timearea_Join0061 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0061.AllLeaves (TimeAreaData Y) ⟨(3287/12800),(837/3200),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0053 tree_Join0060 ⟨(3287/12800),(837/3200),(51/200),(1/2)⟩ ⟨(3287/12800),(837/3200),(51/200),(151/400)⟩ ⟨(3287/12800),(837/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0053 h) (verified_timearea_Join0060 h)

end Lemniscate22
