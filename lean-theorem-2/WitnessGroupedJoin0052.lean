import WitnessEndpoint
import GroupedJoin0052
import WitnessLemma22Part0047
import WitnessLemma22Part0048
import WitnessLemma22Part0049
import WitnessLemma22Part0050
import WitnessLemma22Part0051
import WitnessLemma22Part0052
import WitnessLemma22Part0053
import WitnessLemma22Part0054
import WitnessLemma22Part0055
import WitnessLemma22Part0056

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0044 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0044.AllLeaves (TimeAreaData Y) ⟨(1613/6400),(3287/12800),(51/200),(151/400)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0047 tree_Lemma22Part0048 ⟨(1613/6400),(3287/12800),(51/200),(151/400)⟩ ⟨(1613/6400),(6513/25600),(51/200),(151/400)⟩ ⟨(6513/25600),(3287/12800),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0047 h) (verified_timearea_Lemma22Part0048 h)

theorem verified_timearea_Join0045 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0045.AllLeaves (TimeAreaData Y) ⟨(1613/6400),(6513/25600),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0049 tree_Lemma22Part0050 ⟨(1613/6400),(6513/25600),(151/400),(351/800)⟩ ⟨(1613/6400),(2593/10240),(151/400),(351/800)⟩ ⟨(2593/10240),(6513/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0049 h) (verified_timearea_Lemma22Part0050 h)

theorem verified_timearea_Join0046 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0046.AllLeaves (TimeAreaData Y) ⟨(1613/6400),(6513/25600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0051 tree_Lemma22Part0052 ⟨(1613/6400),(6513/25600),(351/800),(1/2)⟩ ⟨(1613/6400),(2593/10240),(351/800),(1/2)⟩ ⟨(2593/10240),(6513/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0051 h) (verified_timearea_Lemma22Part0052 h)

theorem verified_timearea_Join0047 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0047.AllLeaves (TimeAreaData Y) ⟨(1613/6400),(6513/25600),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0045 tree_Join0046 ⟨(1613/6400),(6513/25600),(151/400),(1/2)⟩ ⟨(1613/6400),(6513/25600),(151/400),(351/800)⟩ ⟨(1613/6400),(6513/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0045 h) (verified_timearea_Join0046 h)

theorem verified_timearea_Join0048 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0048.AllLeaves (TimeAreaData Y) ⟨(6513/25600),(3287/12800),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0053 tree_Lemma22Part0054 ⟨(6513/25600),(3287/12800),(151/400),(351/800)⟩ ⟨(6513/25600),(13087/51200),(151/400),(351/800)⟩ ⟨(13087/51200),(3287/12800),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0053 h) (verified_timearea_Lemma22Part0054 h)

theorem verified_timearea_Join0049 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0049.AllLeaves (TimeAreaData Y) ⟨(6513/25600),(3287/12800),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0055 tree_Lemma22Part0056 ⟨(6513/25600),(3287/12800),(351/800),(1/2)⟩ ⟨(6513/25600),(13087/51200),(351/800),(1/2)⟩ ⟨(13087/51200),(3287/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0055 h) (verified_timearea_Lemma22Part0056 h)

theorem verified_timearea_Join0050 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0050.AllLeaves (TimeAreaData Y) ⟨(6513/25600),(3287/12800),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0048 tree_Join0049 ⟨(6513/25600),(3287/12800),(151/400),(1/2)⟩ ⟨(6513/25600),(3287/12800),(151/400),(351/800)⟩ ⟨(6513/25600),(3287/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0048 h) (verified_timearea_Join0049 h)

theorem verified_timearea_Join0051 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0051.AllLeaves (TimeAreaData Y) ⟨(1613/6400),(3287/12800),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0047 tree_Join0050 ⟨(1613/6400),(3287/12800),(151/400),(1/2)⟩ ⟨(1613/6400),(6513/25600),(151/400),(1/2)⟩ ⟨(6513/25600),(3287/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0047 h) (verified_timearea_Join0050 h)

theorem verified_timearea_Join0052 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0052.AllLeaves (TimeAreaData Y) ⟨(1613/6400),(3287/12800),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0044 tree_Join0051 ⟨(1613/6400),(3287/12800),(51/200),(1/2)⟩ ⟨(1613/6400),(3287/12800),(51/200),(151/400)⟩ ⟨(1613/6400),(3287/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0044 h) (verified_timearea_Join0051 h)

end Lemniscate22
