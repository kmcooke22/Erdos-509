import WitnessEndpoint
import GroupedJoin0106
import WitnessLemma22Part0106
import WitnessLemma22Part0107
import WitnessLemma22Part0108
import WitnessLemma22Part0109
import WitnessLemma22Part0110
import WitnessLemma22Part0111
import WitnessLemma22Part0112
import WitnessLemma22Part0113

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0100 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0100.AllLeaves (TimeAreaData Y) ⟨(7001/25600),(3531/12800),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0106 tree_Lemma22Part0107 ⟨(7001/25600),(3531/12800),(151/400),(351/800)⟩ ⟨(7001/25600),(14063/51200),(151/400),(351/800)⟩ ⟨(14063/51200),(3531/12800),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0106 h) (verified_timearea_Lemma22Part0107 h)

theorem verified_timearea_Join0101 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0101.AllLeaves (TimeAreaData Y) ⟨(7001/25600),(14063/51200),(751/1600),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0109 tree_Lemma22Part0110 ⟨(7001/25600),(14063/51200),(751/1600),(1/2)⟩ ⟨(7001/25600),(5613/20480),(751/1600),(1/2)⟩ ⟨(5613/20480),(14063/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0109 h) (verified_timearea_Lemma22Part0110 h)

theorem verified_timearea_Join0102 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0102.AllLeaves (TimeAreaData Y) ⟨(7001/25600),(14063/51200),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0108 tree_Join0101 ⟨(7001/25600),(14063/51200),(351/800),(1/2)⟩ ⟨(7001/25600),(14063/51200),(351/800),(751/1600)⟩ ⟨(7001/25600),(14063/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0108 h) (verified_timearea_Join0101 h)

theorem verified_timearea_Join0103 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0103.AllLeaves (TimeAreaData Y) ⟨(14063/51200),(3531/12800),(751/1600),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0112 tree_Lemma22Part0113 ⟨(14063/51200),(3531/12800),(751/1600),(1/2)⟩ ⟨(14063/51200),(28187/102400),(751/1600),(1/2)⟩ ⟨(28187/102400),(3531/12800),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0112 h) (verified_timearea_Lemma22Part0113 h)

theorem verified_timearea_Join0104 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0104.AllLeaves (TimeAreaData Y) ⟨(14063/51200),(3531/12800),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0111 tree_Join0103 ⟨(14063/51200),(3531/12800),(351/800),(1/2)⟩ ⟨(14063/51200),(3531/12800),(351/800),(751/1600)⟩ ⟨(14063/51200),(3531/12800),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0111 h) (verified_timearea_Join0103 h)

theorem verified_timearea_Join0105 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0105.AllLeaves (TimeAreaData Y) ⟨(7001/25600),(3531/12800),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0102 tree_Join0104 ⟨(7001/25600),(3531/12800),(351/800),(1/2)⟩ ⟨(7001/25600),(14063/51200),(351/800),(1/2)⟩ ⟨(14063/51200),(3531/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0102 h) (verified_timearea_Join0104 h)

theorem verified_timearea_Join0106 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0106.AllLeaves (TimeAreaData Y) ⟨(7001/25600),(3531/12800),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0100 tree_Join0105 ⟨(7001/25600),(3531/12800),(151/400),(1/2)⟩ ⟨(7001/25600),(3531/12800),(151/400),(351/800)⟩ ⟨(7001/25600),(3531/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0100 h) (verified_timearea_Join0105 h)

end Lemniscate22
