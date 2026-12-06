import WitnessEndpoint
import GroupedJoin0227
import WitnessLemma22Part0225
import WitnessLemma22Part0226
import WitnessLemma22Part0227
import WitnessLemma22Part0228
import WitnessLemma22Part0229
import WitnessLemma22Part0230
import WitnessLemma22Part0231

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0222 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0222.AllLeaves (TimeAreaData Y) ⟨(2101/6400),(4263/12800),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0227 tree_Lemma22Part0228 ⟨(2101/6400),(4263/12800),(151/400),(1/2)⟩ ⟨(2101/6400),(1693/5120),(151/400),(1/2)⟩ ⟨(1693/5120),(4263/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0227 h) (verified_timearea_Lemma22Part0228 h)

theorem verified_timearea_Join0223 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0223.AllLeaves (TimeAreaData Y) ⟨(2101/6400),(4263/12800),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0226 tree_Join0222 ⟨(2101/6400),(4263/12800),(51/200),(1/2)⟩ ⟨(2101/6400),(4263/12800),(51/200),(151/400)⟩ ⟨(2101/6400),(4263/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0226 h) (verified_timearea_Join0222 h)

theorem verified_timearea_Join0224 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0224.AllLeaves (TimeAreaData Y) ⟨(4263/12800),(1081/3200),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0230 tree_Lemma22Part0231 ⟨(4263/12800),(1081/3200),(151/400),(1/2)⟩ ⟨(4263/12800),(8587/25600),(151/400),(1/2)⟩ ⟨(8587/25600),(1081/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0230 h) (verified_timearea_Lemma22Part0231 h)

theorem verified_timearea_Join0225 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0225.AllLeaves (TimeAreaData Y) ⟨(4263/12800),(1081/3200),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0229 tree_Join0224 ⟨(4263/12800),(1081/3200),(51/200),(1/2)⟩ ⟨(4263/12800),(1081/3200),(51/200),(151/400)⟩ ⟨(4263/12800),(1081/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0229 h) (verified_timearea_Join0224 h)

theorem verified_timearea_Join0226 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0226.AllLeaves (TimeAreaData Y) ⟨(2101/6400),(1081/3200),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0223 tree_Join0225 ⟨(2101/6400),(1081/3200),(51/200),(1/2)⟩ ⟨(2101/6400),(4263/12800),(51/200),(1/2)⟩ ⟨(4263/12800),(1081/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0223 h) (verified_timearea_Join0225 h)

theorem verified_timearea_Join0227 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0227.AllLeaves (TimeAreaData Y) ⟨(2101/6400),(1081/3200),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0225 tree_Join0226 ⟨(2101/6400),(1081/3200),(1/100),(1/2)⟩ ⟨(2101/6400),(1081/3200),(1/100),(51/200)⟩ ⟨(2101/6400),(1081/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0225 h) (verified_timearea_Join0226 h)

end Lemniscate22
