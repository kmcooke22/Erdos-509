import WitnessEndpoint
import GroupedJoin0210
import WitnessLemma22Part0212
import WitnessLemma22Part0213
import WitnessLemma22Part0214
import WitnessLemma22Part0215
import WitnessLemma22Part0216
import WitnessLemma22Part0217

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0206 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0206.AllLeaves (TimeAreaData Y) ⟨(4019/12800),(8099/25600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0214 tree_Lemma22Part0215 ⟨(4019/12800),(8099/25600),(351/800),(1/2)⟩ ⟨(4019/12800),(16137/51200),(351/800),(1/2)⟩ ⟨(16137/51200),(8099/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0214 h) (verified_timearea_Lemma22Part0215 h)

theorem verified_timearea_Join0207 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0207.AllLeaves (TimeAreaData Y) ⟨(4019/12800),(8099/25600),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0213 tree_Join0206 ⟨(4019/12800),(8099/25600),(151/400),(1/2)⟩ ⟨(4019/12800),(8099/25600),(151/400),(351/800)⟩ ⟨(4019/12800),(8099/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0213 h) (verified_timearea_Join0206 h)

theorem verified_timearea_Join0208 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0208.AllLeaves (TimeAreaData Y) ⟨(8099/25600),(51/160),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0216 tree_Lemma22Part0217 ⟨(8099/25600),(51/160),(151/400),(1/2)⟩ ⟨(8099/25600),(51/160),(151/400),(351/800)⟩ ⟨(8099/25600),(51/160),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0216 h) (verified_timearea_Lemma22Part0217 h)

theorem verified_timearea_Join0209 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0209.AllLeaves (TimeAreaData Y) ⟨(4019/12800),(51/160),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0207 tree_Join0208 ⟨(4019/12800),(51/160),(151/400),(1/2)⟩ ⟨(4019/12800),(8099/25600),(151/400),(1/2)⟩ ⟨(8099/25600),(51/160),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0207 h) (verified_timearea_Join0208 h)

theorem verified_timearea_Join0210 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0210.AllLeaves (TimeAreaData Y) ⟨(4019/12800),(51/160),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0212 tree_Join0209 ⟨(4019/12800),(51/160),(51/200),(1/2)⟩ ⟨(4019/12800),(51/160),(51/200),(151/400)⟩ ⟨(4019/12800),(51/160),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0212 h) (verified_timearea_Join0209 h)

end Lemniscate22
