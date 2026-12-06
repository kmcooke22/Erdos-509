import WitnessEndpoint
import GroupedJoin0144
import WitnessLemma22Part0143
import WitnessLemma22Part0144
import WitnessLemma22Part0145
import WitnessLemma22Part0146
import WitnessLemma22Part0147
import WitnessLemma22Part0148
import WitnessLemma22Part0149
import WitnessLemma22Part0150

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0138 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0138.AllLeaves (TimeAreaData Y) ⟨(1449/5120),(3653/12800),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0143 tree_Lemma22Part0144 ⟨(1449/5120),(3653/12800),(151/400),(351/800)⟩ ⟨(1449/5120),(14551/51200),(151/400),(351/800)⟩ ⟨(14551/51200),(3653/12800),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0143 h) (verified_timearea_Lemma22Part0144 h)

theorem verified_timearea_Join0139 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0139.AllLeaves (TimeAreaData Y) ⟨(1449/5120),(14551/51200),(751/1600),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0146 tree_Lemma22Part0147 ⟨(1449/5120),(14551/51200),(751/1600),(1/2)⟩ ⟨(1449/5120),(29041/102400),(751/1600),(1/2)⟩ ⟨(29041/102400),(14551/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0146 h) (verified_timearea_Lemma22Part0147 h)

theorem verified_timearea_Join0140 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0140.AllLeaves (TimeAreaData Y) ⟨(1449/5120),(14551/51200),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0145 tree_Join0139 ⟨(1449/5120),(14551/51200),(351/800),(1/2)⟩ ⟨(1449/5120),(14551/51200),(351/800),(751/1600)⟩ ⟨(1449/5120),(14551/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0145 h) (verified_timearea_Join0139 h)

theorem verified_timearea_Join0141 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0141.AllLeaves (TimeAreaData Y) ⟨(14551/51200),(3653/12800),(751/1600),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0149 tree_Lemma22Part0150 ⟨(14551/51200),(3653/12800),(751/1600),(1/2)⟩ ⟨(14551/51200),(29163/102400),(751/1600),(1/2)⟩ ⟨(29163/102400),(3653/12800),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0149 h) (verified_timearea_Lemma22Part0150 h)

theorem verified_timearea_Join0142 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0142.AllLeaves (TimeAreaData Y) ⟨(14551/51200),(3653/12800),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0148 tree_Join0141 ⟨(14551/51200),(3653/12800),(351/800),(1/2)⟩ ⟨(14551/51200),(3653/12800),(351/800),(751/1600)⟩ ⟨(14551/51200),(3653/12800),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0148 h) (verified_timearea_Join0141 h)

theorem verified_timearea_Join0143 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0143.AllLeaves (TimeAreaData Y) ⟨(1449/5120),(3653/12800),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0140 tree_Join0142 ⟨(1449/5120),(3653/12800),(351/800),(1/2)⟩ ⟨(1449/5120),(14551/51200),(351/800),(1/2)⟩ ⟨(14551/51200),(3653/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0140 h) (verified_timearea_Join0142 h)

theorem verified_timearea_Join0144 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0144.AllLeaves (TimeAreaData Y) ⟨(1449/5120),(3653/12800),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0138 tree_Join0143 ⟨(1449/5120),(3653/12800),(151/400),(1/2)⟩ ⟨(1449/5120),(3653/12800),(151/400),(351/800)⟩ ⟨(1449/5120),(3653/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0138 h) (verified_timearea_Join0143 h)

end Lemniscate22
