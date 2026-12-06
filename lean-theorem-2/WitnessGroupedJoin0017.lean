import WitnessEndpoint
import GroupedJoin0017
import WitnessLemma22Part0015
import WitnessLemma22Part0016
import WitnessLemma22Part0017
import WitnessLemma22Part0018
import WitnessLemma22Part0019
import WitnessLemma22Part0020
import WitnessLemma22Part0021

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0012 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0012.AllLeaves (TimeAreaData Y) ⟨(143/640),(2921/12800),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0017 tree_Lemma22Part0018 ⟨(143/640),(2921/12800),(151/400),(1/2)⟩ ⟨(143/640),(5781/25600),(151/400),(1/2)⟩ ⟨(5781/25600),(2921/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0017 h) (verified_timearea_Lemma22Part0018 h)

theorem verified_timearea_Join0013 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0013.AllLeaves (TimeAreaData Y) ⟨(143/640),(2921/12800),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0016 tree_Join0012 ⟨(143/640),(2921/12800),(51/200),(1/2)⟩ ⟨(143/640),(2921/12800),(51/200),(151/400)⟩ ⟨(143/640),(2921/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0016 h) (verified_timearea_Join0012 h)

theorem verified_timearea_Join0014 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0014.AllLeaves (TimeAreaData Y) ⟨(2921/12800),(1491/6400),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0020 tree_Lemma22Part0021 ⟨(2921/12800),(1491/6400),(151/400),(1/2)⟩ ⟨(2921/12800),(5903/25600),(151/400),(1/2)⟩ ⟨(5903/25600),(1491/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0020 h) (verified_timearea_Lemma22Part0021 h)

theorem verified_timearea_Join0015 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0015.AllLeaves (TimeAreaData Y) ⟨(2921/12800),(1491/6400),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0019 tree_Join0014 ⟨(2921/12800),(1491/6400),(51/200),(1/2)⟩ ⟨(2921/12800),(1491/6400),(51/200),(151/400)⟩ ⟨(2921/12800),(1491/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0019 h) (verified_timearea_Join0014 h)

theorem verified_timearea_Join0016 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0016.AllLeaves (TimeAreaData Y) ⟨(143/640),(1491/6400),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0013 tree_Join0015 ⟨(143/640),(1491/6400),(51/200),(1/2)⟩ ⟨(143/640),(2921/12800),(51/200),(1/2)⟩ ⟨(2921/12800),(1491/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0013 h) (verified_timearea_Join0015 h)

theorem verified_timearea_Join0017 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0017.AllLeaves (TimeAreaData Y) ⟨(143/640),(1491/6400),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0015 tree_Join0016 ⟨(143/640),(1491/6400),(1/100),(1/2)⟩ ⟨(143/640),(1491/6400),(1/100),(51/200)⟩ ⟨(143/640),(1491/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0015 h) (verified_timearea_Join0016 h)

end Lemniscate22
