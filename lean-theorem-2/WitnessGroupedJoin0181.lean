import WitnessEndpoint
import GroupedJoin0181
import WitnessLemma22Part0178
import WitnessLemma22Part0179
import WitnessLemma22Part0180
import WitnessLemma22Part0181
import WitnessLemma22Part0182
import WitnessLemma22Part0183
import WitnessLemma22Part0184
import WitnessLemma22Part0185
import WitnessLemma22Part0186
import WitnessLemma22Part0187

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0173 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0173.AllLeaves (TimeAreaData Y) ⟨(151/512),(959/3200),(51/200),(151/400)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0178 tree_Lemma22Part0179 ⟨(151/512),(959/3200),(51/200),(151/400)⟩ ⟨(151/512),(7611/25600),(51/200),(151/400)⟩ ⟨(7611/25600),(959/3200),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0178 h) (verified_timearea_Lemma22Part0179 h)

theorem verified_timearea_Join0174 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0174.AllLeaves (TimeAreaData Y) ⟨(151/512),(7611/25600),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0180 tree_Lemma22Part0181 ⟨(151/512),(7611/25600),(151/400),(351/800)⟩ ⟨(151/512),(15161/51200),(151/400),(351/800)⟩ ⟨(15161/51200),(7611/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0180 h) (verified_timearea_Lemma22Part0181 h)

theorem verified_timearea_Join0175 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0175.AllLeaves (TimeAreaData Y) ⟨(151/512),(7611/25600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0182 tree_Lemma22Part0183 ⟨(151/512),(7611/25600),(351/800),(1/2)⟩ ⟨(151/512),(15161/51200),(351/800),(1/2)⟩ ⟨(15161/51200),(7611/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0182 h) (verified_timearea_Lemma22Part0183 h)

theorem verified_timearea_Join0176 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0176.AllLeaves (TimeAreaData Y) ⟨(151/512),(7611/25600),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0174 tree_Join0175 ⟨(151/512),(7611/25600),(151/400),(1/2)⟩ ⟨(151/512),(7611/25600),(151/400),(351/800)⟩ ⟨(151/512),(7611/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0174 h) (verified_timearea_Join0175 h)

theorem verified_timearea_Join0177 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0177.AllLeaves (TimeAreaData Y) ⟨(7611/25600),(959/3200),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0184 tree_Lemma22Part0185 ⟨(7611/25600),(959/3200),(151/400),(351/800)⟩ ⟨(7611/25600),(15283/51200),(151/400),(351/800)⟩ ⟨(15283/51200),(959/3200),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0184 h) (verified_timearea_Lemma22Part0185 h)

theorem verified_timearea_Join0178 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0178.AllLeaves (TimeAreaData Y) ⟨(7611/25600),(959/3200),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0186 tree_Lemma22Part0187 ⟨(7611/25600),(959/3200),(351/800),(1/2)⟩ ⟨(7611/25600),(15283/51200),(351/800),(1/2)⟩ ⟨(15283/51200),(959/3200),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0186 h) (verified_timearea_Lemma22Part0187 h)

theorem verified_timearea_Join0179 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0179.AllLeaves (TimeAreaData Y) ⟨(7611/25600),(959/3200),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0177 tree_Join0178 ⟨(7611/25600),(959/3200),(151/400),(1/2)⟩ ⟨(7611/25600),(959/3200),(151/400),(351/800)⟩ ⟨(7611/25600),(959/3200),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0177 h) (verified_timearea_Join0178 h)

theorem verified_timearea_Join0180 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0180.AllLeaves (TimeAreaData Y) ⟨(151/512),(959/3200),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0176 tree_Join0179 ⟨(151/512),(959/3200),(151/400),(1/2)⟩ ⟨(151/512),(7611/25600),(151/400),(1/2)⟩ ⟨(7611/25600),(959/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0176 h) (verified_timearea_Join0179 h)

theorem verified_timearea_Join0181 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0181.AllLeaves (TimeAreaData Y) ⟨(151/512),(959/3200),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0173 tree_Join0180 ⟨(151/512),(959/3200),(51/200),(1/2)⟩ ⟨(151/512),(959/3200),(51/200),(151/400)⟩ ⟨(151/512),(959/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0173 h) (verified_timearea_Join0180 h)

end Lemniscate22
