import WitnessEndpoint
import Certificate22Grouped
import WitnessGroupedJoin0000
import WitnessGroupedJoin0005
import WitnessGroupedJoin0011
import WitnessGroupedJoin0017
import WitnessGroupedJoin0024
import WitnessGroupedJoin0034
import WitnessGroupedJoin0041
import WitnessGroupedJoin0052
import WitnessGroupedJoin0061
import WitnessGroupedJoin0065
import WitnessGroupedJoin0074
import WitnessGroupedJoin0076
import WitnessGroupedJoin0081
import WitnessGroupedJoin0087
import WitnessGroupedJoin0092
import WitnessGroupedJoin0099
import WitnessGroupedJoin0106
import WitnessGroupedJoin0109
import WitnessGroupedJoin0116
import WitnessGroupedJoin0123
import WitnessGroupedJoin0130
import WitnessGroupedJoin0137
import WitnessGroupedJoin0144
import WitnessGroupedJoin0147
import WitnessGroupedJoin0153
import WitnessGroupedJoin0158
import WitnessGroupedJoin0163
import WitnessGroupedJoin0171
import WitnessGroupedJoin0181
import WitnessGroupedJoin0191
import WitnessGroupedJoin0197
import WitnessGroupedJoin0205
import WitnessGroupedJoin0210
import WitnessGroupedJoin0221
import WitnessGroupedJoin0227
import WitnessGroupedJoin0236
import WitnessGroupedJoin0245
import WitnessGroupedJoin0255
import WitnessGroupedJoin0257
import WitnessLemma22Part0030
import WitnessLemma22Part0046
import WitnessLemma22Part0067
import WitnessLemma22Part0095
import WitnessLemma22Part0132
import WitnessLemma22Part0166
import WitnessLemma22Part0188
import WitnessLemma22Part0204

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace Lemniscate22
theorem verified_timearea_Join0025 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0025.AllLeaves (TimeAreaData Y) ⟨(143/640),(97/400),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0017 tree_Join0024 ⟨(143/640),(97/400),(1/100),(1/2)⟩ ⟨(143/640),(1491/6400),(1/100),(1/2)⟩ ⟨(1491/6400),(97/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0017 h) (verified_timearea_Join0024 h)

theorem verified_timearea_Join0026 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0026.AllLeaves (TimeAreaData Y) ⟨(327/1600),(97/400),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0011 tree_Join0025 ⟨(327/1600),(97/400),(1/100),(1/2)⟩ ⟨(327/1600),(143/640),(1/100),(1/2)⟩ ⟨(143/640),(97/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0011 h) (verified_timearea_Join0025 h)

theorem verified_timearea_Join0027 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0027.AllLeaves (TimeAreaData Y) ⟨(133/800),(97/400),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0005 tree_Join0026 ⟨(133/800),(97/400),(1/100),(1/2)⟩ ⟨(133/800),(327/1600),(1/100),(1/2)⟩ ⟨(327/1600),(97/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0005 h) (verified_timearea_Join0026 h)

theorem verified_timearea_Join0028 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0028.AllLeaves (TimeAreaData Y) ⟨(9/100),(97/400),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0000 tree_Join0027 ⟨(9/100),(97/400),(1/100),(1/2)⟩ ⟨(9/100),(133/800),(1/100),(1/2)⟩ ⟨(133/800),(97/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0000 h) (verified_timearea_Join0027 h)

theorem verified_timearea_Join0042 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0042.AllLeaves (TimeAreaData Y) ⟨(97/400),(1613/6400),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0034 tree_Join0041 ⟨(97/400),(1613/6400),(51/200),(1/2)⟩ ⟨(97/400),(633/2560),(51/200),(1/2)⟩ ⟨(633/2560),(1613/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0034 h) (verified_timearea_Join0041 h)

theorem verified_timearea_Join0043 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0043.AllLeaves (TimeAreaData Y) ⟨(97/400),(1613/6400),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0030 tree_Join0042 ⟨(97/400),(1613/6400),(1/100),(1/2)⟩ ⟨(97/400),(1613/6400),(1/100),(51/200)⟩ ⟨(97/400),(1613/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0030 h) (verified_timearea_Join0042 h)

theorem verified_timearea_Join0062 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0062.AllLeaves (TimeAreaData Y) ⟨(1613/6400),(837/3200),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0052 tree_Join0061 ⟨(1613/6400),(837/3200),(51/200),(1/2)⟩ ⟨(1613/6400),(3287/12800),(51/200),(1/2)⟩ ⟨(3287/12800),(837/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0052 h) (verified_timearea_Join0061 h)

theorem verified_timearea_Join0063 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0063.AllLeaves (TimeAreaData Y) ⟨(1613/6400),(837/3200),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0046 tree_Join0062 ⟨(1613/6400),(837/3200),(1/100),(1/2)⟩ ⟨(1613/6400),(837/3200),(1/100),(51/200)⟩ ⟨(1613/6400),(837/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0046 h) (verified_timearea_Join0062 h)

theorem verified_timearea_Join0064 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0064.AllLeaves (TimeAreaData Y) ⟨(97/400),(837/3200),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0043 tree_Join0063 ⟨(97/400),(837/3200),(1/100),(1/2)⟩ ⟨(97/400),(1613/6400),(1/100),(1/2)⟩ ⟨(1613/6400),(837/3200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0043 h) (verified_timearea_Join0063 h)

theorem verified_timearea_Join0075 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0075.AllLeaves (TimeAreaData Y) ⟨(837/3200),(3409/12800),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0065 tree_Join0074 ⟨(837/3200),(3409/12800),(51/200),(1/2)⟩ ⟨(837/3200),(3409/12800),(51/200),(151/400)⟩ ⟨(837/3200),(3409/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0065 h) (verified_timearea_Join0074 h)

theorem verified_timearea_Join0088 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0088.AllLeaves (TimeAreaData Y) ⟨(3409/12800),(347/1280),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0081 tree_Join0087 ⟨(3409/12800),(347/1280),(151/400),(1/2)⟩ ⟨(3409/12800),(6879/25600),(151/400),(1/2)⟩ ⟨(6879/25600),(347/1280),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0081 h) (verified_timearea_Join0087 h)

theorem verified_timearea_Join0089 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0089.AllLeaves (TimeAreaData Y) ⟨(3409/12800),(347/1280),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0076 tree_Join0088 ⟨(3409/12800),(347/1280),(51/200),(1/2)⟩ ⟨(3409/12800),(347/1280),(51/200),(151/400)⟩ ⟨(3409/12800),(347/1280),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0076 h) (verified_timearea_Join0088 h)

theorem verified_timearea_Join0090 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0090.AllLeaves (TimeAreaData Y) ⟨(837/3200),(347/1280),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0075 tree_Join0089 ⟨(837/3200),(347/1280),(51/200),(1/2)⟩ ⟨(837/3200),(3409/12800),(51/200),(1/2)⟩ ⟨(3409/12800),(347/1280),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0075 h) (verified_timearea_Join0089 h)

theorem verified_timearea_Join0091 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0091.AllLeaves (TimeAreaData Y) ⟨(837/3200),(347/1280),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0067 tree_Join0090 ⟨(837/3200),(347/1280),(1/100),(1/2)⟩ ⟨(837/3200),(347/1280),(1/100),(51/200)⟩ ⟨(837/3200),(347/1280),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0067 h) (verified_timearea_Join0090 h)

theorem verified_timearea_Join0107 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0107.AllLeaves (TimeAreaData Y) ⟨(347/1280),(3531/12800),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0099 tree_Join0106 ⟨(347/1280),(3531/12800),(151/400),(1/2)⟩ ⟨(347/1280),(7001/25600),(151/400),(1/2)⟩ ⟨(7001/25600),(3531/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0099 h) (verified_timearea_Join0106 h)

theorem verified_timearea_Join0108 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0108.AllLeaves (TimeAreaData Y) ⟨(347/1280),(3531/12800),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0092 tree_Join0107 ⟨(347/1280),(3531/12800),(51/200),(1/2)⟩ ⟨(347/1280),(3531/12800),(51/200),(151/400)⟩ ⟨(347/1280),(3531/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0092 h) (verified_timearea_Join0107 h)

theorem verified_timearea_Join0124 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0124.AllLeaves (TimeAreaData Y) ⟨(3531/12800),(449/1600),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0116 tree_Join0123 ⟨(3531/12800),(449/1600),(151/400),(1/2)⟩ ⟨(3531/12800),(7123/25600),(151/400),(1/2)⟩ ⟨(7123/25600),(449/1600),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0116 h) (verified_timearea_Join0123 h)

theorem verified_timearea_Join0125 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0125.AllLeaves (TimeAreaData Y) ⟨(3531/12800),(449/1600),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0109 tree_Join0124 ⟨(3531/12800),(449/1600),(51/200),(1/2)⟩ ⟨(3531/12800),(449/1600),(51/200),(151/400)⟩ ⟨(3531/12800),(449/1600),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0109 h) (verified_timearea_Join0124 h)

theorem verified_timearea_Join0126 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0126.AllLeaves (TimeAreaData Y) ⟨(347/1280),(449/1600),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0108 tree_Join0125 ⟨(347/1280),(449/1600),(51/200),(1/2)⟩ ⟨(347/1280),(3531/12800),(51/200),(1/2)⟩ ⟨(3531/12800),(449/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0108 h) (verified_timearea_Join0125 h)

theorem verified_timearea_Join0127 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0127.AllLeaves (TimeAreaData Y) ⟨(347/1280),(449/1600),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0095 tree_Join0126 ⟨(347/1280),(449/1600),(1/100),(1/2)⟩ ⟨(347/1280),(449/1600),(1/100),(51/200)⟩ ⟨(347/1280),(449/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0095 h) (verified_timearea_Join0126 h)

theorem verified_timearea_Join0128 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0128.AllLeaves (TimeAreaData Y) ⟨(837/3200),(449/1600),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0091 tree_Join0127 ⟨(837/3200),(449/1600),(1/100),(1/2)⟩ ⟨(837/3200),(347/1280),(1/100),(1/2)⟩ ⟨(347/1280),(449/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0091 h) (verified_timearea_Join0127 h)

theorem verified_timearea_Join0129 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0129.AllLeaves (TimeAreaData Y) ⟨(97/400),(449/1600),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0064 tree_Join0128 ⟨(97/400),(449/1600),(1/100),(1/2)⟩ ⟨(97/400),(837/3200),(1/100),(1/2)⟩ ⟨(837/3200),(449/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0064 h) (verified_timearea_Join0128 h)

theorem verified_timearea_Join0145 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0145.AllLeaves (TimeAreaData Y) ⟨(449/1600),(3653/12800),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0137 tree_Join0144 ⟨(449/1600),(3653/12800),(151/400),(1/2)⟩ ⟨(449/1600),(1449/5120),(151/400),(1/2)⟩ ⟨(1449/5120),(3653/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0137 h) (verified_timearea_Join0144 h)

theorem verified_timearea_Join0146 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0146.AllLeaves (TimeAreaData Y) ⟨(449/1600),(3653/12800),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0130 tree_Join0145 ⟨(449/1600),(3653/12800),(51/200),(1/2)⟩ ⟨(449/1600),(3653/12800),(51/200),(151/400)⟩ ⟨(449/1600),(3653/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0130 h) (verified_timearea_Join0145 h)

theorem verified_timearea_Join0159 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0159.AllLeaves (TimeAreaData Y) ⟨(3653/12800),(1857/6400),(151/400),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0153 tree_Join0158 ⟨(3653/12800),(1857/6400),(151/400),(1/2)⟩ ⟨(3653/12800),(7367/25600),(151/400),(1/2)⟩ ⟨(7367/25600),(1857/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0153 h) (verified_timearea_Join0158 h)

theorem verified_timearea_Join0160 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0160.AllLeaves (TimeAreaData Y) ⟨(3653/12800),(1857/6400),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0147 tree_Join0159 ⟨(3653/12800),(1857/6400),(51/200),(1/2)⟩ ⟨(3653/12800),(1857/6400),(51/200),(151/400)⟩ ⟨(3653/12800),(1857/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0147 h) (verified_timearea_Join0159 h)

theorem verified_timearea_Join0161 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0161.AllLeaves (TimeAreaData Y) ⟨(449/1600),(1857/6400),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0146 tree_Join0160 ⟨(449/1600),(1857/6400),(51/200),(1/2)⟩ ⟨(449/1600),(3653/12800),(51/200),(1/2)⟩ ⟨(3653/12800),(1857/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0146 h) (verified_timearea_Join0160 h)

theorem verified_timearea_Join0162 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0162.AllLeaves (TimeAreaData Y) ⟨(449/1600),(1857/6400),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0132 tree_Join0161 ⟨(449/1600),(1857/6400),(1/100),(1/2)⟩ ⟨(449/1600),(1857/6400),(1/100),(51/200)⟩ ⟨(449/1600),(1857/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0132 h) (verified_timearea_Join0161 h)

theorem verified_timearea_Join0172 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0172.AllLeaves (TimeAreaData Y) ⟨(1857/6400),(151/512),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Join0163 tree_Join0171 ⟨(1857/6400),(151/512),(51/200),(1/2)⟩ ⟨(1857/6400),(151/512),(51/200),(151/400)⟩ ⟨(1857/6400),(151/512),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0163 h) (verified_timearea_Join0171 h)

theorem verified_timearea_Join0182 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0182.AllLeaves (TimeAreaData Y) ⟨(1857/6400),(959/3200),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0172 tree_Join0181 ⟨(1857/6400),(959/3200),(51/200),(1/2)⟩ ⟨(1857/6400),(151/512),(51/200),(1/2)⟩ ⟨(151/512),(959/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0172 h) (verified_timearea_Join0181 h)

theorem verified_timearea_Join0183 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0183.AllLeaves (TimeAreaData Y) ⟨(1857/6400),(959/3200),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0166 tree_Join0182 ⟨(1857/6400),(959/3200),(1/100),(1/2)⟩ ⟨(1857/6400),(959/3200),(1/100),(51/200)⟩ ⟨(1857/6400),(959/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0166 h) (verified_timearea_Join0182 h)

theorem verified_timearea_Join0184 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0184.AllLeaves (TimeAreaData Y) ⟨(449/1600),(959/3200),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0162 tree_Join0183 ⟨(449/1600),(959/3200),(1/100),(1/2)⟩ ⟨(449/1600),(1857/6400),(1/100),(1/2)⟩ ⟨(1857/6400),(959/3200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0162 h) (verified_timearea_Join0183 h)

theorem verified_timearea_Join0198 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0198.AllLeaves (TimeAreaData Y) ⟨(959/3200),(1979/6400),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0191 tree_Join0197 ⟨(959/3200),(1979/6400),(51/200),(1/2)⟩ ⟨(959/3200),(3897/12800),(51/200),(1/2)⟩ ⟨(3897/12800),(1979/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0191 h) (verified_timearea_Join0197 h)

theorem verified_timearea_Join0199 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0199.AllLeaves (TimeAreaData Y) ⟨(959/3200),(1979/6400),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0188 tree_Join0198 ⟨(959/3200),(1979/6400),(1/100),(1/2)⟩ ⟨(959/3200),(1979/6400),(1/100),(51/200)⟩ ⟨(959/3200),(1979/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0188 h) (verified_timearea_Join0198 h)

theorem verified_timearea_Join0211 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0211.AllLeaves (TimeAreaData Y) ⟨(1979/6400),(51/160),(51/200),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0205 tree_Join0210 ⟨(1979/6400),(51/160),(51/200),(1/2)⟩ ⟨(1979/6400),(4019/12800),(51/200),(1/2)⟩ ⟨(4019/12800),(51/160),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0205 h) (verified_timearea_Join0210 h)

theorem verified_timearea_Join0212 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0212.AllLeaves (TimeAreaData Y) ⟨(1979/6400),(51/160),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinM (TimeAreaData Y) tree_Lemma22Part0204 tree_Join0211 ⟨(1979/6400),(51/160),(1/100),(1/2)⟩ ⟨(1979/6400),(51/160),(1/100),(51/200)⟩ ⟨(1979/6400),(51/160),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Lemma22Part0204 h) (verified_timearea_Join0211 h)

theorem verified_timearea_Join0213 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0213.AllLeaves (TimeAreaData Y) ⟨(959/3200),(51/160),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0199 tree_Join0212 ⟨(959/3200),(51/160),(1/100),(1/2)⟩ ⟨(959/3200),(1979/6400),(1/100),(1/2)⟩ ⟨(1979/6400),(51/160),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0199 h) (verified_timearea_Join0212 h)

theorem verified_timearea_Join0214 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0214.AllLeaves (TimeAreaData Y) ⟨(449/1600),(51/160),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0184 tree_Join0213 ⟨(449/1600),(51/160),(1/100),(1/2)⟩ ⟨(449/1600),(959/3200),(1/100),(1/2)⟩ ⟨(959/3200),(51/160),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0184 h) (verified_timearea_Join0213 h)

theorem verified_timearea_Join0215 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0215.AllLeaves (TimeAreaData Y) ⟨(97/400),(51/160),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0129 tree_Join0214 ⟨(97/400),(51/160),(1/100),(1/2)⟩ ⟨(97/400),(449/1600),(1/100),(1/2)⟩ ⟨(449/1600),(51/160),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0129 h) (verified_timearea_Join0214 h)

theorem verified_timearea_Join0228 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0228.AllLeaves (TimeAreaData Y) ⟨(51/160),(1081/3200),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0221 tree_Join0227 ⟨(51/160),(1081/3200),(1/100),(1/2)⟩ ⟨(51/160),(2101/6400),(1/100),(1/2)⟩ ⟨(2101/6400),(1081/3200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0221 h) (verified_timearea_Join0227 h)

theorem verified_timearea_Join0237 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0237.AllLeaves (TimeAreaData Y) ⟨(51/160),(571/1600),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0228 tree_Join0236 ⟨(51/160),(571/1600),(1/100),(1/2)⟩ ⟨(51/160),(1081/3200),(1/100),(1/2)⟩ ⟨(1081/3200),(571/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0228 h) (verified_timearea_Join0236 h)

theorem verified_timearea_Join0246 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0246.AllLeaves (TimeAreaData Y) ⟨(51/160),(79/200),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0237 tree_Join0245 ⟨(51/160),(79/200),(1/100),(1/2)⟩ ⟨(51/160),(571/1600),(1/100),(1/2)⟩ ⟨(571/1600),(79/200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0237 h) (verified_timearea_Join0245 h)

theorem verified_timearea_Join0247 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0247.AllLeaves (TimeAreaData Y) ⟨(97/400),(79/200),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0215 tree_Join0246 ⟨(97/400),(79/200),(1/100),(1/2)⟩ ⟨(97/400),(51/160),(1/100),(1/2)⟩ ⟨(51/160),(79/200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0215 h) (verified_timearea_Join0246 h)

theorem verified_timearea_Join0248 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0248.AllLeaves (TimeAreaData Y) ⟨(9/100),(79/200),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0028 tree_Join0247 ⟨(9/100),(79/200),(1/100),(1/2)⟩ ⟨(9/100),(97/400),(1/100),(1/2)⟩ ⟨(97/400),(79/200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0028 h) (verified_timearea_Join0247 h)

theorem verified_timearea_Join0258 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0258.AllLeaves (TimeAreaData Y) ⟨(79/200),(7/10),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0255 tree_Join0257 ⟨(79/200),(7/10),(1/100),(1/2)⟩ ⟨(79/200),(219/400),(1/100),(1/2)⟩ ⟨(219/400),(7/10),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0255 h) (verified_timearea_Join0257 h)

theorem verified_timearea_Join0259 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Join0259.AllLeaves (TimeAreaData Y) ⟨(9/100),(7/10),(1/100),(1/2)⟩ :=
  Replay.allLeaves_joinT (TimeAreaData Y) tree_Join0248 tree_Join0258 ⟨(9/100),(7/10),(1/100),(1/2)⟩ ⟨(9/100),(79/200),(1/100),(1/2)⟩ ⟨(79/200),(7/10),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) (verified_timearea_Join0248 h) (verified_timearea_Join0258 h)

theorem certificate22_time_area_witnessed {Y : ℝ → ℝ}
    (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    certificate22.AllLeaves (TimeAreaData Y) rectangle22 := verified_timearea_Join0259 h

theorem rectangle22_certified_of_lens_clock {Y : ℝ → ℝ}
    (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    ∀ t m, rectangle22.Contains t m →
      ¬ CandidateAt (Real.exp t) (widthA t m) (widthB t m) (Y (t/m)) (Y (t/(1-m)))
        (2-Real.sqrt (3/4)) (Real.log 7/2) :=
  rectangle22_of_time_area Y h.mono (certificate22_time_area_witnessed h)

end Lemniscate22
#print axioms Lemniscate22.rectangle22_certified_of_lens_clock
