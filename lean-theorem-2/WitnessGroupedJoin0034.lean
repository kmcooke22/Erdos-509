import WitnessEndpoint
import GroupedJoin0034
import WitnessLemma22Part0031
import WitnessLemma22Part0032
import WitnessLemma22Part0033
import WitnessLemma22Part0034
import WitnessLemma22Part0035
import WitnessLemma22Part0036
import WitnessLemma22Part0037

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0029 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0029.AllLeaves (TimeAreaData Y) ⟨(97/400),(633/2560),(51/200),(151/400)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0031 tree_Lemma22Part0032 ⟨(97/400),(633/2560),(51/200),(151/400)⟩ ⟨(97/400),(6269/25600),(51/200),(151/400)⟩ ⟨(6269/25600),(633/2560),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0031 h) (verified_timearea_Lemma22Part0032 h)

theorem verified_timearea_Join0030 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0030.AllLeaves (TimeAreaData Y) ⟨(97/400),(6269/25600),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0033 tree_Lemma22Part0034 ⟨(97/400),(6269/25600),(151/400),(1/2)⟩ ⟨(97/400),(6269/25600),(151/400),(351/800)⟩ ⟨(97/400),(6269/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0033 h) (verified_timearea_Lemma22Part0034 h)

theorem verified_timearea_Join0031 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0031.AllLeaves (TimeAreaData Y) ⟨(6269/25600),(633/2560),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0036 tree_Lemma22Part0037 ⟨(6269/25600),(633/2560),(351/800),(1/2)⟩ ⟨(6269/25600),(12599/51200),(351/800),(1/2)⟩ ⟨(12599/51200),(633/2560),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0036 h) (verified_timearea_Lemma22Part0037 h)

theorem verified_timearea_Join0032 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0032.AllLeaves (TimeAreaData Y) ⟨(6269/25600),(633/2560),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0035 tree_Join0031 ⟨(6269/25600),(633/2560),(151/400),(1/2)⟩ ⟨(6269/25600),(633/2560),(151/400),(351/800)⟩ ⟨(6269/25600),(633/2560),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0035 h) (verified_timearea_Join0031 h)

theorem verified_timearea_Join0033 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0033.AllLeaves (TimeAreaData Y) ⟨(97/400),(633/2560),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0030 tree_Join0032 ⟨(97/400),(633/2560),(151/400),(1/2)⟩ ⟨(97/400),(6269/25600),(151/400),(1/2)⟩ ⟨(6269/25600),(633/2560),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0030 h) (verified_timearea_Join0032 h)

theorem verified_timearea_Join0034 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0034.AllLeaves (TimeAreaData Y) ⟨(97/400),(633/2560),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0029 tree_Join0033 ⟨(97/400),(633/2560),(51/200),(1/2)⟩ ⟨(97/400),(633/2560),(51/200),(151/400)⟩ ⟨(97/400),(633/2560),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0029 h) (verified_timearea_Join0033 h)

end Lemniscate22
