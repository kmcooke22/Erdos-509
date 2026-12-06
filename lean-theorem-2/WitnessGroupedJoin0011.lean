import WitnessEndpoint
import GroupedJoin0011
import WitnessLemma22Part0008
import WitnessLemma22Part0009
import WitnessLemma22Part0010
import WitnessLemma22Part0011
import WitnessLemma22Part0012
import WitnessLemma22Part0013
import WitnessLemma22Part0014

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0006 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0006.AllLeaves (TimeAreaData Y) ⟨(327/1600),(1369/6400),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0009 tree_Lemma22Part0010 ⟨(327/1600),(1369/6400),(51/200),(1/2)⟩ ⟨(327/1600),(2677/12800),(51/200),(1/2)⟩ ⟨(2677/12800),(1369/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0009 h) (verified_timearea_Lemma22Part0010 h)

theorem verified_timearea_Join0007 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0007.AllLeaves (TimeAreaData Y) ⟨(327/1600),(1369/6400),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0008 tree_Join0006 ⟨(327/1600),(1369/6400),(1/100),(1/2)⟩ ⟨(327/1600),(1369/6400),(1/100),(51/200)⟩ ⟨(327/1600),(1369/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0008 h) (verified_timearea_Join0006 h)

theorem verified_timearea_Join0008 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0008.AllLeaves (TimeAreaData Y) ⟨(2799/12800),(143/640),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0013 tree_Lemma22Part0014 ⟨(2799/12800),(143/640),(51/200),(1/2)⟩ ⟨(2799/12800),(143/640),(51/200),(151/400)⟩ ⟨(2799/12800),(143/640),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0013 h) (verified_timearea_Lemma22Part0014 h)

theorem verified_timearea_Join0009 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0009.AllLeaves (TimeAreaData Y) ⟨(1369/6400),(143/640),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0012 tree_Join0008 ⟨(1369/6400),(143/640),(51/200),(1/2)⟩ ⟨(1369/6400),(2799/12800),(51/200),(1/2)⟩ ⟨(2799/12800),(143/640),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0012 h) (verified_timearea_Join0008 h)

theorem verified_timearea_Join0010 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0010.AllLeaves (TimeAreaData Y) ⟨(1369/6400),(143/640),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0011 tree_Join0009 ⟨(1369/6400),(143/640),(1/100),(1/2)⟩ ⟨(1369/6400),(143/640),(1/100),(51/200)⟩ ⟨(1369/6400),(143/640),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0011 h) (verified_timearea_Join0009 h)

theorem verified_timearea_Join0011 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0011.AllLeaves (TimeAreaData Y) ⟨(327/1600),(143/640),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0007 tree_Join0010 ⟨(327/1600),(143/640),(1/100),(1/2)⟩ ⟨(327/1600),(1369/6400),(1/100),(1/2)⟩ ⟨(1369/6400),(143/640),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0007 h) (verified_timearea_Join0010 h)

end Lemniscate22
