import WitnessEndpoint
import GroupedJoin0197
import WitnessLemma22Part0197
import WitnessLemma22Part0198
import WitnessLemma22Part0199
import WitnessLemma22Part0200
import WitnessLemma22Part0201
import WitnessLemma22Part0202
import WitnessLemma22Part0203

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0192 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0192.AllLeaves (TimeAreaData Y) ⟨(3897/12800),(1571/5120),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0199 tree_Lemma22Part0200 ⟨(3897/12800),(1571/5120),(351/800),(1/2)⟩ ⟨(3897/12800),(15649/51200),(351/800),(1/2)⟩ ⟨(15649/51200),(1571/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0199 h) (verified_timearea_Lemma22Part0200 h)

theorem verified_timearea_Join0193 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0193.AllLeaves (TimeAreaData Y) ⟨(3897/12800),(1571/5120),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0198 tree_Join0192 ⟨(3897/12800),(1571/5120),(151/400),(1/2)⟩ ⟨(3897/12800),(1571/5120),(151/400),(351/800)⟩ ⟨(3897/12800),(1571/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0198 h) (verified_timearea_Join0192 h)

theorem verified_timearea_Join0194 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0194.AllLeaves (TimeAreaData Y) ⟨(1571/5120),(1979/6400),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0202 tree_Lemma22Part0203 ⟨(1571/5120),(1979/6400),(351/800),(1/2)⟩ ⟨(1571/5120),(15771/51200),(351/800),(1/2)⟩ ⟨(15771/51200),(1979/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0202 h) (verified_timearea_Lemma22Part0203 h)

theorem verified_timearea_Join0195 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0195.AllLeaves (TimeAreaData Y) ⟨(1571/5120),(1979/6400),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0201 tree_Join0194 ⟨(1571/5120),(1979/6400),(151/400),(1/2)⟩ ⟨(1571/5120),(1979/6400),(151/400),(351/800)⟩ ⟨(1571/5120),(1979/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0201 h) (verified_timearea_Join0194 h)

theorem verified_timearea_Join0196 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0196.AllLeaves (TimeAreaData Y) ⟨(3897/12800),(1979/6400),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0193 tree_Join0195 ⟨(3897/12800),(1979/6400),(151/400),(1/2)⟩ ⟨(3897/12800),(1571/5120),(151/400),(1/2)⟩ ⟨(1571/5120),(1979/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0193 h) (verified_timearea_Join0195 h)

theorem verified_timearea_Join0197 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0197.AllLeaves (TimeAreaData Y) ⟨(3897/12800),(1979/6400),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0197 tree_Join0196 ⟨(3897/12800),(1979/6400),(51/200),(1/2)⟩ ⟨(3897/12800),(1979/6400),(51/200),(151/400)⟩ ⟨(3897/12800),(1979/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0197 h) (verified_timearea_Join0196 h)

end Lemniscate22
