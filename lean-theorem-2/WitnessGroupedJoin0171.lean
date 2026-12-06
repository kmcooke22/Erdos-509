import WitnessEndpoint
import GroupedJoin0171
import WitnessLemma22Part0169
import WitnessLemma22Part0170
import WitnessLemma22Part0171
import WitnessLemma22Part0172
import WitnessLemma22Part0173
import WitnessLemma22Part0174
import WitnessLemma22Part0175
import WitnessLemma22Part0176
import WitnessLemma22Part0177

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0164 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0164.AllLeaves (TimeAreaData Y) ⟨(1857/6400),(7489/25600),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0169 tree_Lemma22Part0170 ⟨(1857/6400),(7489/25600),(151/400),(351/800)⟩ ⟨(1857/6400),(14917/51200),(151/400),(351/800)⟩ ⟨(14917/51200),(7489/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0169 h) (verified_timearea_Lemma22Part0170 h)

theorem verified_timearea_Join0165 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0165.AllLeaves (TimeAreaData Y) ⟨(1857/6400),(14917/51200),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0171 tree_Lemma22Part0172 ⟨(1857/6400),(14917/51200),(351/800),(1/2)⟩ ⟨(1857/6400),(14917/51200),(351/800),(751/1600)⟩ ⟨(1857/6400),(14917/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0171 h) (verified_timearea_Lemma22Part0172 h)

theorem verified_timearea_Join0166 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0166.AllLeaves (TimeAreaData Y) ⟨(1857/6400),(7489/25600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0165 tree_Lemma22Part0173 ⟨(1857/6400),(7489/25600),(351/800),(1/2)⟩ ⟨(1857/6400),(14917/51200),(351/800),(1/2)⟩ ⟨(14917/51200),(7489/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0165 h) (verified_timearea_Lemma22Part0173 h)

theorem verified_timearea_Join0167 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0167.AllLeaves (TimeAreaData Y) ⟨(1857/6400),(7489/25600),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0164 tree_Join0166 ⟨(1857/6400),(7489/25600),(151/400),(1/2)⟩ ⟨(1857/6400),(7489/25600),(151/400),(351/800)⟩ ⟨(1857/6400),(7489/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0164 h) (verified_timearea_Join0166 h)

theorem verified_timearea_Join0168 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0168.AllLeaves (TimeAreaData Y) ⟨(7489/25600),(151/512),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0174 tree_Lemma22Part0175 ⟨(7489/25600),(151/512),(151/400),(351/800)⟩ ⟨(7489/25600),(15039/51200),(151/400),(351/800)⟩ ⟨(15039/51200),(151/512),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0174 h) (verified_timearea_Lemma22Part0175 h)

theorem verified_timearea_Join0169 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0169.AllLeaves (TimeAreaData Y) ⟨(7489/25600),(151/512),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0176 tree_Lemma22Part0177 ⟨(7489/25600),(151/512),(351/800),(1/2)⟩ ⟨(7489/25600),(15039/51200),(351/800),(1/2)⟩ ⟨(15039/51200),(151/512),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0176 h) (verified_timearea_Lemma22Part0177 h)

theorem verified_timearea_Join0170 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0170.AllLeaves (TimeAreaData Y) ⟨(7489/25600),(151/512),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0168 tree_Join0169 ⟨(7489/25600),(151/512),(151/400),(1/2)⟩ ⟨(7489/25600),(151/512),(151/400),(351/800)⟩ ⟨(7489/25600),(151/512),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0168 h) (verified_timearea_Join0169 h)

theorem verified_timearea_Join0171 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0171.AllLeaves (TimeAreaData Y) ⟨(1857/6400),(151/512),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0167 tree_Join0170 ⟨(1857/6400),(151/512),(151/400),(1/2)⟩ ⟨(1857/6400),(7489/25600),(151/400),(1/2)⟩ ⟨(7489/25600),(151/512),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0167 h) (verified_timearea_Join0170 h)

end Lemniscate22
