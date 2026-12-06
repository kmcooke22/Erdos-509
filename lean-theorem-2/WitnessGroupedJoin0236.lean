import WitnessEndpoint
import GroupedJoin0236
import WitnessLemma22Part0232
import WitnessLemma22Part0233
import WitnessLemma22Part0234
import WitnessLemma22Part0235
import WitnessLemma22Part0236
import WitnessLemma22Part0237
import WitnessLemma22Part0238
import WitnessLemma22Part0239
import WitnessLemma22Part0240

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0229 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0229.AllLeaves (TimeAreaData Y) ⟨(1081/3200),(877/2560),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0234 tree_Lemma22Part0235 ⟨(1081/3200),(877/2560),(151/400),(1/2)⟩ ⟨(1081/3200),(8709/25600),(151/400),(1/2)⟩ ⟨(8709/25600),(877/2560),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0234 h) (verified_timearea_Lemma22Part0235 h)

theorem verified_timearea_Join0230 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0230.AllLeaves (TimeAreaData Y) ⟨(1081/3200),(877/2560),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0233 tree_Join0229 ⟨(1081/3200),(877/2560),(51/200),(1/2)⟩ ⟨(1081/3200),(877/2560),(51/200),(151/400)⟩ ⟨(1081/3200),(877/2560),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0233 h) (verified_timearea_Join0229 h)

theorem verified_timearea_Join0231 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0231.AllLeaves (TimeAreaData Y) ⟨(877/2560),(2223/6400),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0236 tree_Lemma22Part0237 ⟨(877/2560),(2223/6400),(51/200),(1/2)⟩ ⟨(877/2560),(2223/6400),(51/200),(151/400)⟩ ⟨(877/2560),(2223/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0236 h) (verified_timearea_Lemma22Part0237 h)

theorem verified_timearea_Join0232 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0232.AllLeaves (TimeAreaData Y) ⟨(1081/3200),(2223/6400),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0230 tree_Join0231 ⟨(1081/3200),(2223/6400),(51/200),(1/2)⟩ ⟨(1081/3200),(877/2560),(51/200),(1/2)⟩ ⟨(877/2560),(2223/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0230 h) (verified_timearea_Join0231 h)

theorem verified_timearea_Join0233 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0233.AllLeaves (TimeAreaData Y) ⟨(1081/3200),(2223/6400),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0232 tree_Join0232 ⟨(1081/3200),(2223/6400),(1/100),(1/2)⟩ ⟨(1081/3200),(2223/6400),(1/100),(51/200)⟩ ⟨(1081/3200),(2223/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0232 h) (verified_timearea_Join0232 h)

theorem verified_timearea_Join0234 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0234.AllLeaves (TimeAreaData Y) ⟨(2223/6400),(571/1600),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0239 tree_Lemma22Part0240 ⟨(2223/6400),(571/1600),(51/200),(1/2)⟩ ⟨(2223/6400),(4507/12800),(51/200),(1/2)⟩ ⟨(4507/12800),(571/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0239 h) (verified_timearea_Lemma22Part0240 h)

theorem verified_timearea_Join0235 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0235.AllLeaves (TimeAreaData Y) ⟨(2223/6400),(571/1600),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0238 tree_Join0234 ⟨(2223/6400),(571/1600),(1/100),(1/2)⟩ ⟨(2223/6400),(571/1600),(1/100),(51/200)⟩ ⟨(2223/6400),(571/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0238 h) (verified_timearea_Join0234 h)

theorem verified_timearea_Join0236 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0236.AllLeaves (TimeAreaData Y) ⟨(1081/3200),(571/1600),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0233 tree_Join0235 ⟨(1081/3200),(571/1600),(1/100),(1/2)⟩ ⟨(1081/3200),(2223/6400),(1/100),(1/2)⟩ ⟨(2223/6400),(571/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0233 h) (verified_timearea_Join0235 h)

end Lemniscate22
