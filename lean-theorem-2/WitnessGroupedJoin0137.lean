import WitnessEndpoint
import GroupedJoin0137
import WitnessLemma22Part0135
import WitnessLemma22Part0136
import WitnessLemma22Part0137
import WitnessLemma22Part0138
import WitnessLemma22Part0139
import WitnessLemma22Part0140
import WitnessLemma22Part0141
import WitnessLemma22Part0142

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0131 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0131.AllLeaves (TimeAreaData Y) ⟨(449/1600),(1449/5120),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0135 tree_Lemma22Part0136 ⟨(449/1600),(1449/5120),(151/400),(351/800)⟩ ⟨(449/1600),(14429/51200),(151/400),(351/800)⟩ ⟨(14429/51200),(1449/5120),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0135 h) (verified_timearea_Lemma22Part0136 h)

theorem verified_timearea_Join0132 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0132.AllLeaves (TimeAreaData Y) ⟨(449/1600),(14429/51200),(751/1600),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0138 tree_Lemma22Part0139 ⟨(449/1600),(14429/51200),(751/1600),(1/2)⟩ ⟨(449/1600),(28797/102400),(751/1600),(1/2)⟩ ⟨(28797/102400),(14429/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0138 h) (verified_timearea_Lemma22Part0139 h)

theorem verified_timearea_Join0133 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0133.AllLeaves (TimeAreaData Y) ⟨(449/1600),(14429/51200),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0137 tree_Join0132 ⟨(449/1600),(14429/51200),(351/800),(1/2)⟩ ⟨(449/1600),(14429/51200),(351/800),(751/1600)⟩ ⟨(449/1600),(14429/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0137 h) (verified_timearea_Join0132 h)

theorem verified_timearea_Join0134 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0134.AllLeaves (TimeAreaData Y) ⟨(14429/51200),(1449/5120),(751/1600),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0141 tree_Lemma22Part0142 ⟨(14429/51200),(1449/5120),(751/1600),(1/2)⟩ ⟨(14429/51200),(28919/102400),(751/1600),(1/2)⟩ ⟨(28919/102400),(1449/5120),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0141 h) (verified_timearea_Lemma22Part0142 h)

theorem verified_timearea_Join0135 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0135.AllLeaves (TimeAreaData Y) ⟨(14429/51200),(1449/5120),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0140 tree_Join0134 ⟨(14429/51200),(1449/5120),(351/800),(1/2)⟩ ⟨(14429/51200),(1449/5120),(351/800),(751/1600)⟩ ⟨(14429/51200),(1449/5120),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0140 h) (verified_timearea_Join0134 h)

theorem verified_timearea_Join0136 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0136.AllLeaves (TimeAreaData Y) ⟨(449/1600),(1449/5120),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0133 tree_Join0135 ⟨(449/1600),(1449/5120),(351/800),(1/2)⟩ ⟨(449/1600),(14429/51200),(351/800),(1/2)⟩ ⟨(14429/51200),(1449/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0133 h) (verified_timearea_Join0135 h)

theorem verified_timearea_Join0137 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0137.AllLeaves (TimeAreaData Y) ⟨(449/1600),(1449/5120),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0131 tree_Join0136 ⟨(449/1600),(1449/5120),(151/400),(1/2)⟩ ⟨(449/1600),(1449/5120),(151/400),(351/800)⟩ ⟨(449/1600),(1449/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0131 h) (verified_timearea_Join0136 h)

end Lemniscate22
