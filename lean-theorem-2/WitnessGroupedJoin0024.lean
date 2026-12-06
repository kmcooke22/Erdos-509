import WitnessEndpoint
import GroupedJoin0024
import WitnessLemma22Part0022
import WitnessLemma22Part0023
import WitnessLemma22Part0024
import WitnessLemma22Part0025
import WitnessLemma22Part0026
import WitnessLemma22Part0027
import WitnessLemma22Part0028
import WitnessLemma22Part0029

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0018 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0018.AllLeaves (TimeAreaData Y) ⟨(1491/6400),(3043/12800),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0024 tree_Lemma22Part0025 ⟨(1491/6400),(3043/12800),(151/400),(1/2)⟩ ⟨(1491/6400),(241/1024),(151/400),(1/2)⟩ ⟨(241/1024),(3043/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0024 h) (verified_timearea_Lemma22Part0025 h)

theorem verified_timearea_Join0019 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0019.AllLeaves (TimeAreaData Y) ⟨(1491/6400),(3043/12800),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0023 tree_Join0018 ⟨(1491/6400),(3043/12800),(51/200),(1/2)⟩ ⟨(1491/6400),(3043/12800),(51/200),(151/400)⟩ ⟨(1491/6400),(3043/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0023 h) (verified_timearea_Join0018 h)

theorem verified_timearea_Join0020 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0020.AllLeaves (TimeAreaData Y) ⟨(6147/25600),(97/400),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0028 tree_Lemma22Part0029 ⟨(6147/25600),(97/400),(151/400),(1/2)⟩ ⟨(6147/25600),(97/400),(151/400),(351/800)⟩ ⟨(6147/25600),(97/400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0028 h) (verified_timearea_Lemma22Part0029 h)

theorem verified_timearea_Join0021 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0021.AllLeaves (TimeAreaData Y) ⟨(3043/12800),(97/400),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0027 tree_Join0020 ⟨(3043/12800),(97/400),(151/400),(1/2)⟩ ⟨(3043/12800),(6147/25600),(151/400),(1/2)⟩ ⟨(6147/25600),(97/400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0027 h) (verified_timearea_Join0020 h)

theorem verified_timearea_Join0022 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0022.AllLeaves (TimeAreaData Y) ⟨(3043/12800),(97/400),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0026 tree_Join0021 ⟨(3043/12800),(97/400),(51/200),(1/2)⟩ ⟨(3043/12800),(97/400),(51/200),(151/400)⟩ ⟨(3043/12800),(97/400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0026 h) (verified_timearea_Join0021 h)

theorem verified_timearea_Join0023 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0023.AllLeaves (TimeAreaData Y) ⟨(1491/6400),(97/400),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0019 tree_Join0022 ⟨(1491/6400),(97/400),(51/200),(1/2)⟩ ⟨(1491/6400),(3043/12800),(51/200),(1/2)⟩ ⟨(3043/12800),(97/400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0019 h) (verified_timearea_Join0022 h)

theorem verified_timearea_Join0024 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0024.AllLeaves (TimeAreaData Y) ⟨(1491/6400),(97/400),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0022 tree_Join0023 ⟨(1491/6400),(97/400),(1/100),(1/2)⟩ ⟨(1491/6400),(97/400),(1/100),(51/200)⟩ ⟨(1491/6400),(97/400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0022 h) (verified_timearea_Join0023 h)

end Lemniscate22
