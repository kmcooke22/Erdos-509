import WitnessEndpoint
import GroupedJoin0153
import WitnessLemma22Part0153
import WitnessLemma22Part0154
import WitnessLemma22Part0155
import WitnessLemma22Part0156
import WitnessLemma22Part0157
import WitnessLemma22Part0158
import WitnessLemma22Part0159

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0148 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0148.AllLeaves (TimeAreaData Y) ⟨(3653/12800),(7367/25600),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0153 tree_Lemma22Part0154 ⟨(3653/12800),(7367/25600),(151/400),(351/800)⟩ ⟨(3653/12800),(14673/51200),(151/400),(351/800)⟩ ⟨(14673/51200),(7367/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0153 h) (verified_timearea_Lemma22Part0154 h)

theorem verified_timearea_Join0149 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0149.AllLeaves (TimeAreaData Y) ⟨(3653/12800),(14673/51200),(751/1600),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0156 tree_Lemma22Part0157 ⟨(3653/12800),(14673/51200),(751/1600),(1/2)⟩ ⟨(3653/12800),(5857/20480),(751/1600),(1/2)⟩ ⟨(5857/20480),(14673/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0156 h) (verified_timearea_Lemma22Part0157 h)

theorem verified_timearea_Join0150 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0150.AllLeaves (TimeAreaData Y) ⟨(3653/12800),(14673/51200),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0155 tree_Join0149 ⟨(3653/12800),(14673/51200),(351/800),(1/2)⟩ ⟨(3653/12800),(14673/51200),(351/800),(751/1600)⟩ ⟨(3653/12800),(14673/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0155 h) (verified_timearea_Join0149 h)

theorem verified_timearea_Join0151 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0151.AllLeaves (TimeAreaData Y) ⟨(14673/51200),(7367/25600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0158 tree_Lemma22Part0159 ⟨(14673/51200),(7367/25600),(351/800),(1/2)⟩ ⟨(14673/51200),(7367/25600),(351/800),(751/1600)⟩ ⟨(14673/51200),(7367/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0158 h) (verified_timearea_Lemma22Part0159 h)

theorem verified_timearea_Join0152 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0152.AllLeaves (TimeAreaData Y) ⟨(3653/12800),(7367/25600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0150 tree_Join0151 ⟨(3653/12800),(7367/25600),(351/800),(1/2)⟩ ⟨(3653/12800),(14673/51200),(351/800),(1/2)⟩ ⟨(14673/51200),(7367/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0150 h) (verified_timearea_Join0151 h)

theorem verified_timearea_Join0153 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0153.AllLeaves (TimeAreaData Y) ⟨(3653/12800),(7367/25600),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0148 tree_Join0152 ⟨(3653/12800),(7367/25600),(151/400),(1/2)⟩ ⟨(3653/12800),(7367/25600),(151/400),(351/800)⟩ ⟨(3653/12800),(7367/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0148 h) (verified_timearea_Join0152 h)

end Lemniscate22
