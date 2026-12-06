import WitnessEndpoint
import GroupedJoin0158
import WitnessLemma22Part0160
import WitnessLemma22Part0161
import WitnessLemma22Part0162
import WitnessLemma22Part0163
import WitnessLemma22Part0164
import WitnessLemma22Part0165

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0154 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0154.AllLeaves (TimeAreaData Y) ⟨(7367/25600),(1857/6400),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0160 tree_Lemma22Part0161 ⟨(7367/25600),(1857/6400),(151/400),(351/800)⟩ ⟨(7367/25600),(2959/10240),(151/400),(351/800)⟩ ⟨(2959/10240),(1857/6400),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0160 h) (verified_timearea_Lemma22Part0161 h)

theorem verified_timearea_Join0155 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0155.AllLeaves (TimeAreaData Y) ⟨(7367/25600),(2959/10240),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0162 tree_Lemma22Part0163 ⟨(7367/25600),(2959/10240),(351/800),(1/2)⟩ ⟨(7367/25600),(2959/10240),(351/800),(751/1600)⟩ ⟨(7367/25600),(2959/10240),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0162 h) (verified_timearea_Lemma22Part0163 h)

theorem verified_timearea_Join0156 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0156.AllLeaves (TimeAreaData Y) ⟨(2959/10240),(1857/6400),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0164 tree_Lemma22Part0165 ⟨(2959/10240),(1857/6400),(351/800),(1/2)⟩ ⟨(2959/10240),(1857/6400),(351/800),(751/1600)⟩ ⟨(2959/10240),(1857/6400),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0164 h) (verified_timearea_Lemma22Part0165 h)

theorem verified_timearea_Join0157 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0157.AllLeaves (TimeAreaData Y) ⟨(7367/25600),(1857/6400),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0155 tree_Join0156 ⟨(7367/25600),(1857/6400),(351/800),(1/2)⟩ ⟨(7367/25600),(2959/10240),(351/800),(1/2)⟩ ⟨(2959/10240),(1857/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0155 h) (verified_timearea_Join0156 h)

theorem verified_timearea_Join0158 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0158.AllLeaves (TimeAreaData Y) ⟨(7367/25600),(1857/6400),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0154 tree_Join0157 ⟨(7367/25600),(1857/6400),(151/400),(1/2)⟩ ⟨(7367/25600),(1857/6400),(151/400),(351/800)⟩ ⟨(7367/25600),(1857/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0154 h) (verified_timearea_Join0157 h)

end Lemniscate22
