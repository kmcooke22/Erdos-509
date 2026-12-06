import WitnessEndpoint
import GroupedJoin0191
import WitnessLemma22Part0189
import WitnessLemma22Part0190
import WitnessLemma22Part0191
import WitnessLemma22Part0192
import WitnessLemma22Part0193
import WitnessLemma22Part0194
import WitnessLemma22Part0195
import WitnessLemma22Part0196

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0185 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0185.AllLeaves (TimeAreaData Y) ⟨(959/3200),(7733/25600),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0190 tree_Lemma22Part0191 ⟨(959/3200),(7733/25600),(151/400),(351/800)⟩ ⟨(959/3200),(3081/10240),(151/400),(351/800)⟩ ⟨(3081/10240),(7733/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0190 h) (verified_timearea_Lemma22Part0191 h)

theorem verified_timearea_Join0186 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0186.AllLeaves (TimeAreaData Y) ⟨(959/3200),(7733/25600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0192 tree_Lemma22Part0193 ⟨(959/3200),(7733/25600),(351/800),(1/2)⟩ ⟨(959/3200),(3081/10240),(351/800),(1/2)⟩ ⟨(3081/10240),(7733/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0192 h) (verified_timearea_Lemma22Part0193 h)

theorem verified_timearea_Join0187 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0187.AllLeaves (TimeAreaData Y) ⟨(959/3200),(7733/25600),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0185 tree_Join0186 ⟨(959/3200),(7733/25600),(151/400),(1/2)⟩ ⟨(959/3200),(7733/25600),(151/400),(351/800)⟩ ⟨(959/3200),(7733/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0185 h) (verified_timearea_Join0186 h)

theorem verified_timearea_Join0188 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0188.AllLeaves (TimeAreaData Y) ⟨(7733/25600),(3897/12800),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0195 tree_Lemma22Part0196 ⟨(7733/25600),(3897/12800),(351/800),(1/2)⟩ ⟨(7733/25600),(15527/51200),(351/800),(1/2)⟩ ⟨(15527/51200),(3897/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0195 h) (verified_timearea_Lemma22Part0196 h)

theorem verified_timearea_Join0189 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0189.AllLeaves (TimeAreaData Y) ⟨(7733/25600),(3897/12800),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0194 tree_Join0188 ⟨(7733/25600),(3897/12800),(151/400),(1/2)⟩ ⟨(7733/25600),(3897/12800),(151/400),(351/800)⟩ ⟨(7733/25600),(3897/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0194 h) (verified_timearea_Join0188 h)

theorem verified_timearea_Join0190 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0190.AllLeaves (TimeAreaData Y) ⟨(959/3200),(3897/12800),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0187 tree_Join0189 ⟨(959/3200),(3897/12800),(151/400),(1/2)⟩ ⟨(959/3200),(7733/25600),(151/400),(1/2)⟩ ⟨(7733/25600),(3897/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0187 h) (verified_timearea_Join0189 h)

theorem verified_timearea_Join0191 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0191.AllLeaves (TimeAreaData Y) ⟨(959/3200),(3897/12800),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0189 tree_Join0190 ⟨(959/3200),(3897/12800),(51/200),(1/2)⟩ ⟨(959/3200),(3897/12800),(51/200),(151/400)⟩ ⟨(959/3200),(3897/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0189 h) (verified_timearea_Join0190 h)

end Lemniscate22
