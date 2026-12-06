import WitnessEndpoint
import GroupedJoin0123
import WitnessLemma22Part0124
import WitnessLemma22Part0125
import WitnessLemma22Part0126
import WitnessLemma22Part0127
import WitnessLemma22Part0128
import WitnessLemma22Part0129
import WitnessLemma22Part0130
import WitnessLemma22Part0131

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0117 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0117.AllLeaves (TimeAreaData Y) ⟨(7123/25600),(449/1600),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0124 tree_Lemma22Part0125 ⟨(7123/25600),(449/1600),(151/400),(351/800)⟩ ⟨(7123/25600),(14307/51200),(151/400),(351/800)⟩ ⟨(14307/51200),(449/1600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0124 h) (verified_timearea_Lemma22Part0125 h)

theorem verified_timearea_Join0118 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0118.AllLeaves (TimeAreaData Y) ⟨(7123/25600),(14307/51200),(751/1600),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0127 tree_Lemma22Part0128 ⟨(7123/25600),(14307/51200),(751/1600),(1/2)⟩ ⟨(7123/25600),(28553/102400),(751/1600),(1/2)⟩ ⟨(28553/102400),(14307/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0127 h) (verified_timearea_Lemma22Part0128 h)

theorem verified_timearea_Join0119 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0119.AllLeaves (TimeAreaData Y) ⟨(7123/25600),(14307/51200),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0126 tree_Join0118 ⟨(7123/25600),(14307/51200),(351/800),(1/2)⟩ ⟨(7123/25600),(14307/51200),(351/800),(751/1600)⟩ ⟨(7123/25600),(14307/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0126 h) (verified_timearea_Join0118 h)

theorem verified_timearea_Join0120 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0120.AllLeaves (TimeAreaData Y) ⟨(14307/51200),(449/1600),(751/1600),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0130 tree_Lemma22Part0131 ⟨(14307/51200),(449/1600),(751/1600),(1/2)⟩ ⟨(14307/51200),(1147/4096),(751/1600),(1/2)⟩ ⟨(1147/4096),(449/1600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0130 h) (verified_timearea_Lemma22Part0131 h)

theorem verified_timearea_Join0121 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0121.AllLeaves (TimeAreaData Y) ⟨(14307/51200),(449/1600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0129 tree_Join0120 ⟨(14307/51200),(449/1600),(351/800),(1/2)⟩ ⟨(14307/51200),(449/1600),(351/800),(751/1600)⟩ ⟨(14307/51200),(449/1600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0129 h) (verified_timearea_Join0120 h)

theorem verified_timearea_Join0122 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0122.AllLeaves (TimeAreaData Y) ⟨(7123/25600),(449/1600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0119 tree_Join0121 ⟨(7123/25600),(449/1600),(351/800),(1/2)⟩ ⟨(7123/25600),(14307/51200),(351/800),(1/2)⟩ ⟨(14307/51200),(449/1600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0119 h) (verified_timearea_Join0121 h)

theorem verified_timearea_Join0123 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0123.AllLeaves (TimeAreaData Y) ⟨(7123/25600),(449/1600),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0117 tree_Join0122 ⟨(7123/25600),(449/1600),(151/400),(1/2)⟩ ⟨(7123/25600),(449/1600),(151/400),(351/800)⟩ ⟨(7123/25600),(449/1600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0117 h) (verified_timearea_Join0122 h)

end Lemniscate22
