import WitnessEndpoint
import GroupedJoin0041
import WitnessLemma22Part0038
import WitnessLemma22Part0039
import WitnessLemma22Part0040
import WitnessLemma22Part0041
import WitnessLemma22Part0042
import WitnessLemma22Part0043
import WitnessLemma22Part0044
import WitnessLemma22Part0045

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0035 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0035.AllLeaves (TimeAreaData Y) ⟨(633/2560),(1613/6400),(51/200),(151/400)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0038 tree_Lemma22Part0039 ⟨(633/2560),(1613/6400),(51/200),(151/400)⟩ ⟨(633/2560),(6391/25600),(51/200),(151/400)⟩ ⟨(6391/25600),(1613/6400),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0038 h) (verified_timearea_Lemma22Part0039 h)

theorem verified_timearea_Join0036 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0036.AllLeaves (TimeAreaData Y) ⟨(633/2560),(6391/25600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0041 tree_Lemma22Part0042 ⟨(633/2560),(6391/25600),(351/800),(1/2)⟩ ⟨(633/2560),(12721/51200),(351/800),(1/2)⟩ ⟨(12721/51200),(6391/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0041 h) (verified_timearea_Lemma22Part0042 h)

theorem verified_timearea_Join0037 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0037.AllLeaves (TimeAreaData Y) ⟨(633/2560),(6391/25600),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0040 tree_Join0036 ⟨(633/2560),(6391/25600),(151/400),(1/2)⟩ ⟨(633/2560),(6391/25600),(151/400),(351/800)⟩ ⟨(633/2560),(6391/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0040 h) (verified_timearea_Join0036 h)

theorem verified_timearea_Join0038 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0038.AllLeaves (TimeAreaData Y) ⟨(6391/25600),(1613/6400),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0044 tree_Lemma22Part0045 ⟨(6391/25600),(1613/6400),(351/800),(1/2)⟩ ⟨(6391/25600),(12843/51200),(351/800),(1/2)⟩ ⟨(12843/51200),(1613/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0044 h) (verified_timearea_Lemma22Part0045 h)

theorem verified_timearea_Join0039 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0039.AllLeaves (TimeAreaData Y) ⟨(6391/25600),(1613/6400),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0043 tree_Join0038 ⟨(6391/25600),(1613/6400),(151/400),(1/2)⟩ ⟨(6391/25600),(1613/6400),(151/400),(351/800)⟩ ⟨(6391/25600),(1613/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0043 h) (verified_timearea_Join0038 h)

theorem verified_timearea_Join0040 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0040.AllLeaves (TimeAreaData Y) ⟨(633/2560),(1613/6400),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0037 tree_Join0039 ⟨(633/2560),(1613/6400),(151/400),(1/2)⟩ ⟨(633/2560),(6391/25600),(151/400),(1/2)⟩ ⟨(6391/25600),(1613/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0037 h) (verified_timearea_Join0039 h)

theorem verified_timearea_Join0041 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0041.AllLeaves (TimeAreaData Y) ⟨(633/2560),(1613/6400),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0035 tree_Join0040 ⟨(633/2560),(1613/6400),(51/200),(1/2)⟩ ⟨(633/2560),(1613/6400),(51/200),(151/400)⟩ ⟨(633/2560),(1613/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0035 h) (verified_timearea_Join0040 h)

end Lemniscate22
