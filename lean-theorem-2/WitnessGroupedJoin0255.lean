import WitnessEndpoint
import GroupedJoin0255
import WitnessLemma22Part0250
import WitnessLemma22Part0251
import WitnessLemma22Part0252
import WitnessLemma22Part0253
import WitnessLemma22Part0254
import WitnessLemma22Part0255
import WitnessLemma22Part0256
import WitnessLemma22Part0257

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0249 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0249.AllLeaves (TimeAreaData Y) ⟨(79/200),(53/128),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0250 tree_Lemma22Part0251 ⟨(79/200),(53/128),(1/100),(1/2)⟩ ⟨(79/200),(2589/6400),(1/100),(1/2)⟩ ⟨(2589/6400),(53/128),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0250 h) (verified_timearea_Lemma22Part0251 h)

theorem verified_timearea_Join0250 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0250.AllLeaves (TimeAreaData Y) ⟨(53/128),(693/1600),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0252 tree_Lemma22Part0253 ⟨(53/128),(693/1600),(1/100),(1/2)⟩ ⟨(53/128),(2711/6400),(1/100),(1/2)⟩ ⟨(2711/6400),(693/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0252 h) (verified_timearea_Lemma22Part0253 h)

theorem verified_timearea_Join0251 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0251.AllLeaves (TimeAreaData Y) ⟨(79/200),(693/1600),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0249 tree_Join0250 ⟨(79/200),(693/1600),(1/100),(1/2)⟩ ⟨(79/200),(53/128),(1/100),(1/2)⟩ ⟨(53/128),(693/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0249 h) (verified_timearea_Join0250 h)

theorem verified_timearea_Join0252 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0252.AllLeaves (TimeAreaData Y) ⟨(693/1600),(377/800),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0254 tree_Lemma22Part0255 ⟨(693/1600),(377/800),(1/100),(1/2)⟩ ⟨(693/1600),(1447/3200),(1/100),(1/2)⟩ ⟨(1447/3200),(377/800),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0254 h) (verified_timearea_Lemma22Part0255 h)

theorem verified_timearea_Join0253 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0253.AllLeaves (TimeAreaData Y) ⟨(79/200),(377/800),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0251 tree_Join0252 ⟨(79/200),(377/800),(1/100),(1/2)⟩ ⟨(79/200),(693/1600),(1/100),(1/2)⟩ ⟨(693/1600),(377/800),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0251 h) (verified_timearea_Join0252 h)

theorem verified_timearea_Join0254 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0254.AllLeaves (TimeAreaData Y) ⟨(377/800),(219/400),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Lemma22Part0256 tree_Lemma22Part0257 ⟨(377/800),(219/400),(1/100),(1/2)⟩ ⟨(377/800),(163/320),(1/100),(1/2)⟩ ⟨(163/320),(219/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0256 h) (verified_timearea_Lemma22Part0257 h)

theorem verified_timearea_Join0255 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0255.AllLeaves (TimeAreaData Y) ⟨(79/200),(219/400),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0253 tree_Join0254 ⟨(79/200),(219/400),(1/100),(1/2)⟩ ⟨(79/200),(377/800),(1/100),(1/2)⟩ ⟨(377/800),(219/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0253 h) (verified_timearea_Join0254 h)

end Lemniscate22
