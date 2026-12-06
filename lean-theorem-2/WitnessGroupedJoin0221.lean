import WitnessEndpoint
import GroupedJoin0221
import WitnessLemma22Part0218
import WitnessLemma22Part0219
import WitnessLemma22Part0220
import WitnessLemma22Part0221
import WitnessLemma22Part0222
import WitnessLemma22Part0223
import WitnessLemma22Part0224

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0216 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0216.AllLeaves (TimeAreaData Y) ⟨(51/160),(4141/12800),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0220 tree_Lemma22Part0221 ⟨(51/160),(4141/12800),(151/400),(1/2)⟩ ⟨(51/160),(8221/25600),(151/400),(1/2)⟩ ⟨(8221/25600),(4141/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0220 h) (verified_timearea_Lemma22Part0221 h)

theorem verified_timearea_Join0217 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0217.AllLeaves (TimeAreaData Y) ⟨(51/160),(4141/12800),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0219 tree_Join0216 ⟨(51/160),(4141/12800),(51/200),(1/2)⟩ ⟨(51/160),(4141/12800),(51/200),(151/400)⟩ ⟨(51/160),(4141/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0219 h) (verified_timearea_Join0216 h)

theorem verified_timearea_Join0218 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0218.AllLeaves (TimeAreaData Y) ⟨(4141/12800),(2101/6400),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0223 tree_Lemma22Part0224 ⟨(4141/12800),(2101/6400),(151/400),(1/2)⟩ ⟨(4141/12800),(8343/25600),(151/400),(1/2)⟩ ⟨(8343/25600),(2101/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0223 h) (verified_timearea_Lemma22Part0224 h)

theorem verified_timearea_Join0219 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0219.AllLeaves (TimeAreaData Y) ⟨(4141/12800),(2101/6400),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0222 tree_Join0218 ⟨(4141/12800),(2101/6400),(51/200),(1/2)⟩ ⟨(4141/12800),(2101/6400),(51/200),(151/400)⟩ ⟨(4141/12800),(2101/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0222 h) (verified_timearea_Join0218 h)

theorem verified_timearea_Join0220 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0220.AllLeaves (TimeAreaData Y) ⟨(51/160),(2101/6400),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0217 tree_Join0219 ⟨(51/160),(2101/6400),(51/200),(1/2)⟩ ⟨(51/160),(4141/12800),(51/200),(1/2)⟩ ⟨(4141/12800),(2101/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0217 h) (verified_timearea_Join0219 h)

theorem verified_timearea_Join0221 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0221.AllLeaves (TimeAreaData Y) ⟨(51/160),(2101/6400),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0218 tree_Join0220 ⟨(51/160),(2101/6400),(1/100),(1/2)⟩ ⟨(51/160),(2101/6400),(1/100),(51/200)⟩ ⟨(51/160),(2101/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0218 h) (verified_timearea_Join0220 h)

end Lemniscate22
