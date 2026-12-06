import WitnessEndpoint
import GroupedJoin0087
import WitnessLemma22Part0088
import WitnessLemma22Part0089
import WitnessLemma22Part0090
import WitnessLemma22Part0091
import WitnessLemma22Part0092
import WitnessLemma22Part0093
import WitnessLemma22Part0094

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0082 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0082.AllLeaves (TimeAreaData Y) ⟨(6879/25600),(347/1280),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0088 tree_Lemma22Part0089 ⟨(6879/25600),(347/1280),(151/400),(351/800)⟩ ⟨(6879/25600),(13819/51200),(151/400),(351/800)⟩ ⟨(13819/51200),(347/1280),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0088 h) (verified_timearea_Lemma22Part0089 h)

theorem verified_timearea_Join0083 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0083.AllLeaves (TimeAreaData Y) ⟨(6879/25600),(13819/51200),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0090 tree_Lemma22Part0091 ⟨(6879/25600),(13819/51200),(351/800),(1/2)⟩ ⟨(6879/25600),(13819/51200),(351/800),(751/1600)⟩ ⟨(6879/25600),(13819/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0090 h) (verified_timearea_Lemma22Part0091 h)

theorem verified_timearea_Join0084 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0084.AllLeaves (TimeAreaData Y) ⟨(13819/51200),(347/1280),(751/1600),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0093 tree_Lemma22Part0094 ⟨(13819/51200),(347/1280),(751/1600),(1/2)⟩ ⟨(13819/51200),(27699/102400),(751/1600),(1/2)⟩ ⟨(27699/102400),(347/1280),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0093 h) (verified_timearea_Lemma22Part0094 h)

theorem verified_timearea_Join0085 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0085.AllLeaves (TimeAreaData Y) ⟨(13819/51200),(347/1280),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0092 tree_Join0084 ⟨(13819/51200),(347/1280),(351/800),(1/2)⟩ ⟨(13819/51200),(347/1280),(351/800),(751/1600)⟩ ⟨(13819/51200),(347/1280),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0092 h) (verified_timearea_Join0084 h)

theorem verified_timearea_Join0086 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0086.AllLeaves (TimeAreaData Y) ⟨(6879/25600),(347/1280),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0083 tree_Join0085 ⟨(6879/25600),(347/1280),(351/800),(1/2)⟩ ⟨(6879/25600),(13819/51200),(351/800),(1/2)⟩ ⟨(13819/51200),(347/1280),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0083 h) (verified_timearea_Join0085 h)

theorem verified_timearea_Join0087 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0087.AllLeaves (TimeAreaData Y) ⟨(6879/25600),(347/1280),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0082 tree_Join0086 ⟨(6879/25600),(347/1280),(151/400),(1/2)⟩ ⟨(6879/25600),(347/1280),(151/400),(351/800)⟩ ⟨(6879/25600),(347/1280),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0082 h) (verified_timearea_Join0086 h)

end Lemniscate22
