import WitnessEndpoint
import GroupedJoin0116
import WitnessLemma22Part0116
import WitnessLemma22Part0117
import WitnessLemma22Part0118
import WitnessLemma22Part0119
import WitnessLemma22Part0120
import WitnessLemma22Part0121
import WitnessLemma22Part0122
import WitnessLemma22Part0123

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0110 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0110.AllLeaves (TimeAreaData Y) ⟨(3531/12800),(7123/25600),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0116 tree_Lemma22Part0117 ⟨(3531/12800),(7123/25600),(151/400),(351/800)⟩ ⟨(3531/12800),(2837/10240),(151/400),(351/800)⟩ ⟨(2837/10240),(7123/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0116 h) (verified_timearea_Lemma22Part0117 h)

theorem verified_timearea_Join0111 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0111.AllLeaves (TimeAreaData Y) ⟨(3531/12800),(2837/10240),(751/1600),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0119 tree_Lemma22Part0120 ⟨(3531/12800),(2837/10240),(751/1600),(1/2)⟩ ⟨(3531/12800),(28309/102400),(751/1600),(1/2)⟩ ⟨(28309/102400),(2837/10240),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0119 h) (verified_timearea_Lemma22Part0120 h)

theorem verified_timearea_Join0112 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0112.AllLeaves (TimeAreaData Y) ⟨(3531/12800),(2837/10240),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0118 tree_Join0111 ⟨(3531/12800),(2837/10240),(351/800),(1/2)⟩ ⟨(3531/12800),(2837/10240),(351/800),(751/1600)⟩ ⟨(3531/12800),(2837/10240),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0118 h) (verified_timearea_Join0111 h)

theorem verified_timearea_Join0113 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0113.AllLeaves (TimeAreaData Y) ⟨(2837/10240),(7123/25600),(751/1600),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0122 tree_Lemma22Part0123 ⟨(2837/10240),(7123/25600),(751/1600),(1/2)⟩ ⟨(2837/10240),(28431/102400),(751/1600),(1/2)⟩ ⟨(28431/102400),(7123/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0122 h) (verified_timearea_Lemma22Part0123 h)

theorem verified_timearea_Join0114 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0114.AllLeaves (TimeAreaData Y) ⟨(2837/10240),(7123/25600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0121 tree_Join0113 ⟨(2837/10240),(7123/25600),(351/800),(1/2)⟩ ⟨(2837/10240),(7123/25600),(351/800),(751/1600)⟩ ⟨(2837/10240),(7123/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0121 h) (verified_timearea_Join0113 h)

theorem verified_timearea_Join0115 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0115.AllLeaves (TimeAreaData Y) ⟨(3531/12800),(7123/25600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0112 tree_Join0114 ⟨(3531/12800),(7123/25600),(351/800),(1/2)⟩ ⟨(3531/12800),(2837/10240),(351/800),(1/2)⟩ ⟨(2837/10240),(7123/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0112 h) (verified_timearea_Join0114 h)

theorem verified_timearea_Join0116 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0116.AllLeaves (TimeAreaData Y) ⟨(3531/12800),(7123/25600),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0110 tree_Join0115 ⟨(3531/12800),(7123/25600),(151/400),(1/2)⟩ ⟨(3531/12800),(7123/25600),(151/400),(351/800)⟩ ⟨(3531/12800),(7123/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0110 h) (verified_timearea_Join0115 h)

end Lemniscate22
