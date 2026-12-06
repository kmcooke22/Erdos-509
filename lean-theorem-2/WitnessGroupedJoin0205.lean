import WitnessEndpoint
import GroupedJoin0205
import WitnessLemma22Part0205
import WitnessLemma22Part0206
import WitnessLemma22Part0207
import WitnessLemma22Part0208
import WitnessLemma22Part0209
import WitnessLemma22Part0210
import WitnessLemma22Part0211

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0200 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0200.AllLeaves (TimeAreaData Y) ⟨(1979/6400),(7977/25600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0207 tree_Lemma22Part0208 ⟨(1979/6400),(7977/25600),(351/800),(1/2)⟩ ⟨(1979/6400),(15893/51200),(351/800),(1/2)⟩ ⟨(15893/51200),(7977/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0207 h) (verified_timearea_Lemma22Part0208 h)

theorem verified_timearea_Join0201 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0201.AllLeaves (TimeAreaData Y) ⟨(1979/6400),(7977/25600),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0206 tree_Join0200 ⟨(1979/6400),(7977/25600),(151/400),(1/2)⟩ ⟨(1979/6400),(7977/25600),(151/400),(351/800)⟩ ⟨(1979/6400),(7977/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0206 h) (verified_timearea_Join0200 h)

theorem verified_timearea_Join0202 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0202.AllLeaves (TimeAreaData Y) ⟨(7977/25600),(4019/12800),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0210 tree_Lemma22Part0211 ⟨(7977/25600),(4019/12800),(351/800),(1/2)⟩ ⟨(7977/25600),(3203/10240),(351/800),(1/2)⟩ ⟨(3203/10240),(4019/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0210 h) (verified_timearea_Lemma22Part0211 h)

theorem verified_timearea_Join0203 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0203.AllLeaves (TimeAreaData Y) ⟨(7977/25600),(4019/12800),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0209 tree_Join0202 ⟨(7977/25600),(4019/12800),(151/400),(1/2)⟩ ⟨(7977/25600),(4019/12800),(151/400),(351/800)⟩ ⟨(7977/25600),(4019/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0209 h) (verified_timearea_Join0202 h)

theorem verified_timearea_Join0204 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0204.AllLeaves (TimeAreaData Y) ⟨(1979/6400),(4019/12800),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0201 tree_Join0203 ⟨(1979/6400),(4019/12800),(151/400),(1/2)⟩ ⟨(1979/6400),(7977/25600),(151/400),(1/2)⟩ ⟨(7977/25600),(4019/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0201 h) (verified_timearea_Join0203 h)

theorem verified_timearea_Join0205 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0205.AllLeaves (TimeAreaData Y) ⟨(1979/6400),(4019/12800),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0205 tree_Join0204 ⟨(1979/6400),(4019/12800),(51/200),(1/2)⟩ ⟨(1979/6400),(4019/12800),(51/200),(151/400)⟩ ⟨(1979/6400),(4019/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0205 h) (verified_timearea_Join0204 h)

end Lemniscate22
