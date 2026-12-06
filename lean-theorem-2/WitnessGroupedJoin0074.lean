import WitnessEndpoint
import GroupedJoin0074
import WitnessLemma22Part0070
import WitnessLemma22Part0071
import WitnessLemma22Part0072
import WitnessLemma22Part0073
import WitnessLemma22Part0074
import WitnessLemma22Part0075
import WitnessLemma22Part0076
import WitnessLemma22Part0077
import WitnessLemma22Part0078
import WitnessLemma22Part0079

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0066 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0066.AllLeaves (TimeAreaData Y) ⟨(837/3200),(6757/25600),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0070 tree_Lemma22Part0071 ⟨(837/3200),(6757/25600),(151/400),(351/800)⟩ ⟨(837/3200),(13453/51200),(151/400),(351/800)⟩ ⟨(13453/51200),(6757/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0070 h) (verified_timearea_Lemma22Part0071 h)

theorem verified_timearea_Join0067 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0067.AllLeaves (TimeAreaData Y) ⟨(837/3200),(6757/25600),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0072 tree_Lemma22Part0073 ⟨(837/3200),(6757/25600),(351/800),(1/2)⟩ ⟨(837/3200),(13453/51200),(351/800),(1/2)⟩ ⟨(13453/51200),(6757/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0072 h) (verified_timearea_Lemma22Part0073 h)

theorem verified_timearea_Join0068 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0068.AllLeaves (TimeAreaData Y) ⟨(837/3200),(6757/25600),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0066 tree_Join0067 ⟨(837/3200),(6757/25600),(151/400),(1/2)⟩ ⟨(837/3200),(6757/25600),(151/400),(351/800)⟩ ⟨(837/3200),(6757/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0066 h) (verified_timearea_Join0067 h)

theorem verified_timearea_Join0069 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0069.AllLeaves (TimeAreaData Y) ⟨(6757/25600),(3409/12800),(151/400),(351/800)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0074 tree_Lemma22Part0075 ⟨(6757/25600),(3409/12800),(151/400),(351/800)⟩ ⟨(6757/25600),(543/2048),(151/400),(351/800)⟩ ⟨(543/2048),(3409/12800),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0074 h) (verified_timearea_Lemma22Part0075 h)

theorem verified_timearea_Join0070 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0070.AllLeaves (TimeAreaData Y) ⟨(6757/25600),(543/2048),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0076 tree_Lemma22Part0077 ⟨(6757/25600),(543/2048),(351/800),(1/2)⟩ ⟨(6757/25600),(543/2048),(351/800),(751/1600)⟩ ⟨(6757/25600),(543/2048),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0076 h) (verified_timearea_Lemma22Part0077 h)

theorem verified_timearea_Join0071 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0071.AllLeaves (TimeAreaData Y) ⟨(543/2048),(3409/12800),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0078 tree_Lemma22Part0079 ⟨(543/2048),(3409/12800),(351/800),(1/2)⟩ ⟨(543/2048),(3409/12800),(351/800),(751/1600)⟩ ⟨(543/2048),(3409/12800),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0078 h) (verified_timearea_Lemma22Part0079 h)

theorem verified_timearea_Join0072 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0072.AllLeaves (TimeAreaData Y) ⟨(6757/25600),(3409/12800),(351/800),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0070 tree_Join0071 ⟨(6757/25600),(3409/12800),(351/800),(1/2)⟩ ⟨(6757/25600),(543/2048),(351/800),(1/2)⟩ ⟨(543/2048),(3409/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0070 h) (verified_timearea_Join0071 h)

theorem verified_timearea_Join0073 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0073.AllLeaves (TimeAreaData Y) ⟨(6757/25600),(3409/12800),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0069 tree_Join0072 ⟨(6757/25600),(3409/12800),(151/400),(1/2)⟩ ⟨(6757/25600),(3409/12800),(151/400),(351/800)⟩ ⟨(6757/25600),(3409/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0069 h) (verified_timearea_Join0072 h)

theorem verified_timearea_Join0074 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0074.AllLeaves (TimeAreaData Y) ⟨(837/3200),(3409/12800),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0068 tree_Join0073 ⟨(837/3200),(3409/12800),(151/400),(1/2)⟩ ⟨(837/3200),(6757/25600),(151/400),(1/2)⟩ ⟨(6757/25600),(3409/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0068 h) (verified_timearea_Join0073 h)

end Lemniscate22
