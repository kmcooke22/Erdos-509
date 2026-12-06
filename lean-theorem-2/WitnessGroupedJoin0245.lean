import WitnessEndpoint
import GroupedJoin0245
import WitnessLemma22Part0241
import WitnessLemma22Part0242
import WitnessLemma22Part0243
import WitnessLemma22Part0244
import WitnessLemma22Part0245
import WitnessLemma22Part0246
import WitnessLemma22Part0247
import WitnessLemma22Part0248
import WitnessLemma22Part0249

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0238 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0238.AllLeaves (TimeAreaData Y) ⟨(571/1600),(469/1280),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0242 tree_Lemma22Part0243 ⟨(571/1600),(469/1280),(51/200),(1/2)⟩ ⟨(571/1600),(4629/12800),(51/200),(1/2)⟩ ⟨(4629/12800),(469/1280),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0242 h) (verified_timearea_Lemma22Part0243 h)

theorem verified_timearea_Join0239 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0239.AllLeaves (TimeAreaData Y) ⟨(571/1600),(469/1280),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0241 tree_Join0238 ⟨(571/1600),(469/1280),(1/100),(1/2)⟩ ⟨(571/1600),(469/1280),(1/100),(51/200)⟩ ⟨(571/1600),(469/1280),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0241 h) (verified_timearea_Join0238 h)

theorem verified_timearea_Join0240 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0240.AllLeaves (TimeAreaData Y) ⟨(469/1280),(1203/3200),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0245 tree_Lemma22Part0246 ⟨(469/1280),(1203/3200),(51/200),(1/2)⟩ ⟨(469/1280),(4751/12800),(51/200),(1/2)⟩ ⟨(4751/12800),(1203/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0245 h) (verified_timearea_Lemma22Part0246 h)

theorem verified_timearea_Join0241 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0241.AllLeaves (TimeAreaData Y) ⟨(469/1280),(1203/3200),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0244 tree_Join0240 ⟨(469/1280),(1203/3200),(1/100),(1/2)⟩ ⟨(469/1280),(1203/3200),(1/100),(51/200)⟩ ⟨(469/1280),(1203/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0244 h) (verified_timearea_Join0240 h)

theorem verified_timearea_Join0242 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0242.AllLeaves (TimeAreaData Y) ⟨(571/1600),(1203/3200),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0239 tree_Join0241 ⟨(571/1600),(1203/3200),(1/100),(1/2)⟩ ⟨(571/1600),(469/1280),(1/100),(1/2)⟩ ⟨(469/1280),(1203/3200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0239 h) (verified_timearea_Join0241 h)

theorem verified_timearea_Join0243 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0243.AllLeaves (TimeAreaData Y) ⟨(1203/3200),(2467/6400),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0247 tree_Lemma22Part0248 ⟨(1203/3200),(2467/6400),(1/100),(1/2)⟩ ⟨(1203/3200),(2467/6400),(1/100),(51/200)⟩ ⟨(1203/3200),(2467/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0247 h) (verified_timearea_Lemma22Part0248 h)

theorem verified_timearea_Join0244 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0244.AllLeaves (TimeAreaData Y) ⟨(1203/3200),(79/200),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0243 tree_Lemma22Part0249 ⟨(1203/3200),(79/200),(1/100),(1/2)⟩ ⟨(1203/3200),(2467/6400),(1/100),(1/2)⟩ ⟨(2467/6400),(79/200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0243 h) (verified_timearea_Lemma22Part0249 h)

theorem verified_timearea_Join0245 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0245.AllLeaves (TimeAreaData Y) ⟨(571/1600),(79/200),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0242 tree_Join0244 ⟨(571/1600),(79/200),(1/100),(1/2)⟩ ⟨(571/1600),(1203/3200),(1/100),(1/2)⟩ ⟨(1203/3200),(79/200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0242 h) (verified_timearea_Join0244 h)

end Lemniscate22
