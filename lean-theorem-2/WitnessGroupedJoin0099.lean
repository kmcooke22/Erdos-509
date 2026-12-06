import WitnessEndpoint
import GroupedJoin0099
import WitnessLemma22Part0098
import WitnessLemma22Part0099
import WitnessLemma22Part0100
import WitnessLemma22Part0101
import WitnessLemma22Part0102
import WitnessLemma22Part0103
import WitnessLemma22Part0104
import WitnessLemma22Part0105

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0093 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0093.AllLeaves (TimeAreaData Y) ⟨(347/1280),(7001/25600),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0098 tree_Lemma22Part0099 ⟨(347/1280),(7001/25600),(151/400),(351/800)⟩ ⟨(347/1280),(13941/51200),(151/400),(351/800)⟩ ⟨(13941/51200),(7001/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0098 h) (verified_timearea_Lemma22Part0099 h)

theorem verified_timearea_Join0094 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0094.AllLeaves (TimeAreaData Y) ⟨(347/1280),(13941/51200),(751/1600),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0101 tree_Lemma22Part0102 ⟨(347/1280),(13941/51200),(751/1600),(1/2)⟩ ⟨(347/1280),(27821/102400),(751/1600),(1/2)⟩ ⟨(27821/102400),(13941/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0101 h) (verified_timearea_Lemma22Part0102 h)

theorem verified_timearea_Join0095 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0095.AllLeaves (TimeAreaData Y) ⟨(347/1280),(13941/51200),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0100 tree_Join0094 ⟨(347/1280),(13941/51200),(351/800),(1/2)⟩ ⟨(347/1280),(13941/51200),(351/800),(751/1600)⟩ ⟨(347/1280),(13941/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0100 h) (verified_timearea_Join0094 h)

theorem verified_timearea_Join0096 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0096.AllLeaves (TimeAreaData Y) ⟨(13941/51200),(7001/25600),(751/1600),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0104 tree_Lemma22Part0105 ⟨(13941/51200),(7001/25600),(751/1600),(1/2)⟩ ⟨(13941/51200),(27943/102400),(751/1600),(1/2)⟩ ⟨(27943/102400),(7001/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0104 h) (verified_timearea_Lemma22Part0105 h)

theorem verified_timearea_Join0097 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0097.AllLeaves (TimeAreaData Y) ⟨(13941/51200),(7001/25600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0103 tree_Join0096 ⟨(13941/51200),(7001/25600),(351/800),(1/2)⟩ ⟨(13941/51200),(7001/25600),(351/800),(751/1600)⟩ ⟨(13941/51200),(7001/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0103 h) (verified_timearea_Join0096 h)

theorem verified_timearea_Join0098 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0098.AllLeaves (TimeAreaData Y) ⟨(347/1280),(7001/25600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0095 tree_Join0097 ⟨(347/1280),(7001/25600),(351/800),(1/2)⟩ ⟨(347/1280),(13941/51200),(351/800),(1/2)⟩ ⟨(13941/51200),(7001/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0095 h) (verified_timearea_Join0097 h)

theorem verified_timearea_Join0099 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0099.AllLeaves (TimeAreaData Y) ⟨(347/1280),(7001/25600),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0093 tree_Join0098 ⟨(347/1280),(7001/25600),(151/400),(1/2)⟩ ⟨(347/1280),(7001/25600),(151/400),(351/800)⟩ ⟨(347/1280),(7001/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0093 h) (verified_timearea_Join0098 h)

end Lemniscate22
