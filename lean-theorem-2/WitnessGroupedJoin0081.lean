import WitnessEndpoint
import GroupedJoin0081
import WitnessLemma22Part0082
import WitnessLemma22Part0083
import WitnessLemma22Part0084
import WitnessLemma22Part0085
import WitnessLemma22Part0086
import WitnessLemma22Part0087

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0077 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0077.AllLeaves (TimeAreaData Y) ⟨(3409/12800),(6879/25600),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0082 tree_Lemma22Part0083 ⟨(3409/12800),(6879/25600),(151/400),(351/800)⟩ ⟨(3409/12800),(13697/51200),(151/400),(351/800)⟩ ⟨(13697/51200),(6879/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0082 h) (verified_timearea_Lemma22Part0083 h)

theorem verified_timearea_Join0078 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0078.AllLeaves (TimeAreaData Y) ⟨(3409/12800),(13697/51200),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0084 tree_Lemma22Part0085 ⟨(3409/12800),(13697/51200),(351/800),(1/2)⟩ ⟨(3409/12800),(13697/51200),(351/800),(751/1600)⟩ ⟨(3409/12800),(13697/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0084 h) (verified_timearea_Lemma22Part0085 h)

theorem verified_timearea_Join0079 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0079.AllLeaves (TimeAreaData Y) ⟨(13697/51200),(6879/25600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0086 tree_Lemma22Part0087 ⟨(13697/51200),(6879/25600),(351/800),(1/2)⟩ ⟨(13697/51200),(6879/25600),(351/800),(751/1600)⟩ ⟨(13697/51200),(6879/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0086 h) (verified_timearea_Lemma22Part0087 h)

theorem verified_timearea_Join0080 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0080.AllLeaves (TimeAreaData Y) ⟨(3409/12800),(6879/25600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0078 tree_Join0079 ⟨(3409/12800),(6879/25600),(351/800),(1/2)⟩ ⟨(3409/12800),(13697/51200),(351/800),(1/2)⟩ ⟨(13697/51200),(6879/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0078 h) (verified_timearea_Join0079 h)

theorem verified_timearea_Join0081 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0081.AllLeaves (TimeAreaData Y) ⟨(3409/12800),(6879/25600),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0077 tree_Join0080 ⟨(3409/12800),(6879/25600),(151/400),(1/2)⟩ ⟨(3409/12800),(6879/25600),(151/400),(351/800)⟩ ⟨(3409/12800),(6879/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0077 h) (verified_timearea_Join0080 h)

end Lemniscate22
