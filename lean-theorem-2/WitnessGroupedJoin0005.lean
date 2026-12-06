import WitnessEndpoint
import GroupedJoin0005
import WitnessLemma22Part0002
import WitnessLemma22Part0003
import WitnessLemma22Part0004
import WitnessLemma22Part0005
import WitnessLemma22Part0006
import WitnessLemma22Part0007

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0001 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0001.AllLeaves (TimeAreaData Y) ⟨(133/800),(593/3200),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0002 tree_Lemma22Part0003 ⟨(133/800),(593/3200),(1/100),(1/2)⟩ ⟨(133/800),(45/256),(1/100),(1/2)⟩ ⟨(45/256),(593/3200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0002 h) (verified_timearea_Lemma22Part0003 h)

theorem verified_timearea_Join0002 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0002.AllLeaves (TimeAreaData Y) ⟨(1247/6400),(327/1600),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0006 tree_Lemma22Part0007 ⟨(1247/6400),(327/1600),(51/200),(1/2)⟩ ⟨(1247/6400),(511/2560),(51/200),(1/2)⟩ ⟨(511/2560),(327/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0006 h) (verified_timearea_Lemma22Part0007 h)

theorem verified_timearea_Join0003 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0003.AllLeaves (TimeAreaData Y) ⟨(1247/6400),(327/1600),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0005 tree_Join0002 ⟨(1247/6400),(327/1600),(1/100),(1/2)⟩ ⟨(1247/6400),(327/1600),(1/100),(51/200)⟩ ⟨(1247/6400),(327/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0005 h) (verified_timearea_Join0002 h)

theorem verified_timearea_Join0004 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0004.AllLeaves (TimeAreaData Y) ⟨(593/3200),(327/1600),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0004 tree_Join0003 ⟨(593/3200),(327/1600),(1/100),(1/2)⟩ ⟨(593/3200),(1247/6400),(1/100),(1/2)⟩ ⟨(1247/6400),(327/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0004 h) (verified_timearea_Join0003 h)

theorem verified_timearea_Join0005 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0005.AllLeaves (TimeAreaData Y) ⟨(133/800),(327/1600),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0001 tree_Join0004 ⟨(133/800),(327/1600),(1/100),(1/2)⟩ ⟨(133/800),(593/3200),(1/100),(1/2)⟩ ⟨(593/3200),(327/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0001 h) (verified_timearea_Join0004 h)

end Lemniscate22
