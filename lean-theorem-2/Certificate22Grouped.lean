import ReplayJoin
import GroupedJoin0000
import GroupedJoin0005
import GroupedJoin0011
import GroupedJoin0017
import GroupedJoin0024
import GroupedJoin0034
import GroupedJoin0041
import GroupedJoin0052
import GroupedJoin0061
import GroupedJoin0065
import GroupedJoin0074
import GroupedJoin0076
import GroupedJoin0081
import GroupedJoin0087
import GroupedJoin0092
import GroupedJoin0099
import GroupedJoin0106
import GroupedJoin0109
import GroupedJoin0116
import GroupedJoin0123
import GroupedJoin0130
import GroupedJoin0137
import GroupedJoin0144
import GroupedJoin0147
import GroupedJoin0153
import GroupedJoin0158
import GroupedJoin0163
import GroupedJoin0171
import GroupedJoin0181
import GroupedJoin0191
import GroupedJoin0197
import GroupedJoin0205
import GroupedJoin0210
import GroupedJoin0221
import GroupedJoin0227
import GroupedJoin0236
import GroupedJoin0245
import GroupedJoin0255
import GroupedJoin0257
import Lemma22Part0030
import Lemma22Part0046
import Lemma22Part0067
import Lemma22Part0095
import Lemma22Part0132
import Lemma22Part0166
import Lemma22Part0188
import Lemma22Part0204
import EndpointEnclosures
import LocalReplaySound

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0025 : Replay CertLeaf := .splitT tree_Join0017 tree_Join0024
theorem checked_Join0025 : tree_Join0025.check rationalOk ⟨(143/640),(97/400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0017 tree_Join0024 ⟨(143/640),(97/400),(1/100),(1/2)⟩ ⟨(143/640),(1491/6400),(1/100),(1/2)⟩ ⟨(1491/6400),(97/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0017 checked_Join0024
def tree_Join0026 : Replay CertLeaf := .splitT tree_Join0011 tree_Join0025
theorem checked_Join0026 : tree_Join0026.check rationalOk ⟨(327/1600),(97/400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0011 tree_Join0025 ⟨(327/1600),(97/400),(1/100),(1/2)⟩ ⟨(327/1600),(143/640),(1/100),(1/2)⟩ ⟨(143/640),(97/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0011 checked_Join0025
def tree_Join0027 : Replay CertLeaf := .splitT tree_Join0005 tree_Join0026
theorem checked_Join0027 : tree_Join0027.check rationalOk ⟨(133/800),(97/400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0005 tree_Join0026 ⟨(133/800),(97/400),(1/100),(1/2)⟩ ⟨(133/800),(327/1600),(1/100),(1/2)⟩ ⟨(327/1600),(97/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0005 checked_Join0026
def tree_Join0028 : Replay CertLeaf := .splitT tree_Join0000 tree_Join0027
theorem checked_Join0028 : tree_Join0028.check rationalOk ⟨(9/100),(97/400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0000 tree_Join0027 ⟨(9/100),(97/400),(1/100),(1/2)⟩ ⟨(9/100),(133/800),(1/100),(1/2)⟩ ⟨(133/800),(97/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0000 checked_Join0027
def tree_Join0042 : Replay CertLeaf := .splitT tree_Join0034 tree_Join0041
theorem checked_Join0042 : tree_Join0042.check rationalOk ⟨(97/400),(1613/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0034 tree_Join0041 ⟨(97/400),(1613/6400),(51/200),(1/2)⟩ ⟨(97/400),(633/2560),(51/200),(1/2)⟩ ⟨(633/2560),(1613/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0034 checked_Join0041
def tree_Join0043 : Replay CertLeaf := .splitM tree_Lemma22Part0030 tree_Join0042
theorem checked_Join0043 : tree_Join0043.check rationalOk ⟨(97/400),(1613/6400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0030 tree_Join0042 ⟨(97/400),(1613/6400),(1/100),(1/2)⟩ ⟨(97/400),(1613/6400),(1/100),(51/200)⟩ ⟨(97/400),(1613/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0030 checked_Join0042
def tree_Join0062 : Replay CertLeaf := .splitT tree_Join0052 tree_Join0061
theorem checked_Join0062 : tree_Join0062.check rationalOk ⟨(1613/6400),(837/3200),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0052 tree_Join0061 ⟨(1613/6400),(837/3200),(51/200),(1/2)⟩ ⟨(1613/6400),(3287/12800),(51/200),(1/2)⟩ ⟨(3287/12800),(837/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0052 checked_Join0061
def tree_Join0063 : Replay CertLeaf := .splitM tree_Lemma22Part0046 tree_Join0062
theorem checked_Join0063 : tree_Join0063.check rationalOk ⟨(1613/6400),(837/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0046 tree_Join0062 ⟨(1613/6400),(837/3200),(1/100),(1/2)⟩ ⟨(1613/6400),(837/3200),(1/100),(51/200)⟩ ⟨(1613/6400),(837/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0046 checked_Join0062
def tree_Join0064 : Replay CertLeaf := .splitT tree_Join0043 tree_Join0063
theorem checked_Join0064 : tree_Join0064.check rationalOk ⟨(97/400),(837/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0043 tree_Join0063 ⟨(97/400),(837/3200),(1/100),(1/2)⟩ ⟨(97/400),(1613/6400),(1/100),(1/2)⟩ ⟨(1613/6400),(837/3200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0043 checked_Join0063
def tree_Join0075 : Replay CertLeaf := .splitM tree_Join0065 tree_Join0074
theorem checked_Join0075 : tree_Join0075.check rationalOk ⟨(837/3200),(3409/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0065 tree_Join0074 ⟨(837/3200),(3409/12800),(51/200),(1/2)⟩ ⟨(837/3200),(3409/12800),(51/200),(151/400)⟩ ⟨(837/3200),(3409/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0065 checked_Join0074
def tree_Join0088 : Replay CertLeaf := .splitT tree_Join0081 tree_Join0087
theorem checked_Join0088 : tree_Join0088.check rationalOk ⟨(3409/12800),(347/1280),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0081 tree_Join0087 ⟨(3409/12800),(347/1280),(151/400),(1/2)⟩ ⟨(3409/12800),(6879/25600),(151/400),(1/2)⟩ ⟨(6879/25600),(347/1280),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0081 checked_Join0087
def tree_Join0089 : Replay CertLeaf := .splitM tree_Join0076 tree_Join0088
theorem checked_Join0089 : tree_Join0089.check rationalOk ⟨(3409/12800),(347/1280),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0076 tree_Join0088 ⟨(3409/12800),(347/1280),(51/200),(1/2)⟩ ⟨(3409/12800),(347/1280),(51/200),(151/400)⟩ ⟨(3409/12800),(347/1280),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0076 checked_Join0088
def tree_Join0090 : Replay CertLeaf := .splitT tree_Join0075 tree_Join0089
theorem checked_Join0090 : tree_Join0090.check rationalOk ⟨(837/3200),(347/1280),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0075 tree_Join0089 ⟨(837/3200),(347/1280),(51/200),(1/2)⟩ ⟨(837/3200),(3409/12800),(51/200),(1/2)⟩ ⟨(3409/12800),(347/1280),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0075 checked_Join0089
def tree_Join0091 : Replay CertLeaf := .splitM tree_Lemma22Part0067 tree_Join0090
theorem checked_Join0091 : tree_Join0091.check rationalOk ⟨(837/3200),(347/1280),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0067 tree_Join0090 ⟨(837/3200),(347/1280),(1/100),(1/2)⟩ ⟨(837/3200),(347/1280),(1/100),(51/200)⟩ ⟨(837/3200),(347/1280),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0067 checked_Join0090
def tree_Join0107 : Replay CertLeaf := .splitT tree_Join0099 tree_Join0106
theorem checked_Join0107 : tree_Join0107.check rationalOk ⟨(347/1280),(3531/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0099 tree_Join0106 ⟨(347/1280),(3531/12800),(151/400),(1/2)⟩ ⟨(347/1280),(7001/25600),(151/400),(1/2)⟩ ⟨(7001/25600),(3531/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0099 checked_Join0106
def tree_Join0108 : Replay CertLeaf := .splitM tree_Join0092 tree_Join0107
theorem checked_Join0108 : tree_Join0108.check rationalOk ⟨(347/1280),(3531/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0092 tree_Join0107 ⟨(347/1280),(3531/12800),(51/200),(1/2)⟩ ⟨(347/1280),(3531/12800),(51/200),(151/400)⟩ ⟨(347/1280),(3531/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0092 checked_Join0107
def tree_Join0124 : Replay CertLeaf := .splitT tree_Join0116 tree_Join0123
theorem checked_Join0124 : tree_Join0124.check rationalOk ⟨(3531/12800),(449/1600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0116 tree_Join0123 ⟨(3531/12800),(449/1600),(151/400),(1/2)⟩ ⟨(3531/12800),(7123/25600),(151/400),(1/2)⟩ ⟨(7123/25600),(449/1600),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0116 checked_Join0123
def tree_Join0125 : Replay CertLeaf := .splitM tree_Join0109 tree_Join0124
theorem checked_Join0125 : tree_Join0125.check rationalOk ⟨(3531/12800),(449/1600),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0109 tree_Join0124 ⟨(3531/12800),(449/1600),(51/200),(1/2)⟩ ⟨(3531/12800),(449/1600),(51/200),(151/400)⟩ ⟨(3531/12800),(449/1600),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0109 checked_Join0124
def tree_Join0126 : Replay CertLeaf := .splitT tree_Join0108 tree_Join0125
theorem checked_Join0126 : tree_Join0126.check rationalOk ⟨(347/1280),(449/1600),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0108 tree_Join0125 ⟨(347/1280),(449/1600),(51/200),(1/2)⟩ ⟨(347/1280),(3531/12800),(51/200),(1/2)⟩ ⟨(3531/12800),(449/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0108 checked_Join0125
def tree_Join0127 : Replay CertLeaf := .splitM tree_Lemma22Part0095 tree_Join0126
theorem checked_Join0127 : tree_Join0127.check rationalOk ⟨(347/1280),(449/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0095 tree_Join0126 ⟨(347/1280),(449/1600),(1/100),(1/2)⟩ ⟨(347/1280),(449/1600),(1/100),(51/200)⟩ ⟨(347/1280),(449/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0095 checked_Join0126
def tree_Join0128 : Replay CertLeaf := .splitT tree_Join0091 tree_Join0127
theorem checked_Join0128 : tree_Join0128.check rationalOk ⟨(837/3200),(449/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0091 tree_Join0127 ⟨(837/3200),(449/1600),(1/100),(1/2)⟩ ⟨(837/3200),(347/1280),(1/100),(1/2)⟩ ⟨(347/1280),(449/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0091 checked_Join0127
def tree_Join0129 : Replay CertLeaf := .splitT tree_Join0064 tree_Join0128
theorem checked_Join0129 : tree_Join0129.check rationalOk ⟨(97/400),(449/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0064 tree_Join0128 ⟨(97/400),(449/1600),(1/100),(1/2)⟩ ⟨(97/400),(837/3200),(1/100),(1/2)⟩ ⟨(837/3200),(449/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0064 checked_Join0128
def tree_Join0145 : Replay CertLeaf := .splitT tree_Join0137 tree_Join0144
theorem checked_Join0145 : tree_Join0145.check rationalOk ⟨(449/1600),(3653/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0137 tree_Join0144 ⟨(449/1600),(3653/12800),(151/400),(1/2)⟩ ⟨(449/1600),(1449/5120),(151/400),(1/2)⟩ ⟨(1449/5120),(3653/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0137 checked_Join0144
def tree_Join0146 : Replay CertLeaf := .splitM tree_Join0130 tree_Join0145
theorem checked_Join0146 : tree_Join0146.check rationalOk ⟨(449/1600),(3653/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0130 tree_Join0145 ⟨(449/1600),(3653/12800),(51/200),(1/2)⟩ ⟨(449/1600),(3653/12800),(51/200),(151/400)⟩ ⟨(449/1600),(3653/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0130 checked_Join0145
def tree_Join0159 : Replay CertLeaf := .splitT tree_Join0153 tree_Join0158
theorem checked_Join0159 : tree_Join0159.check rationalOk ⟨(3653/12800),(1857/6400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0153 tree_Join0158 ⟨(3653/12800),(1857/6400),(151/400),(1/2)⟩ ⟨(3653/12800),(7367/25600),(151/400),(1/2)⟩ ⟨(7367/25600),(1857/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0153 checked_Join0158
def tree_Join0160 : Replay CertLeaf := .splitM tree_Join0147 tree_Join0159
theorem checked_Join0160 : tree_Join0160.check rationalOk ⟨(3653/12800),(1857/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0147 tree_Join0159 ⟨(3653/12800),(1857/6400),(51/200),(1/2)⟩ ⟨(3653/12800),(1857/6400),(51/200),(151/400)⟩ ⟨(3653/12800),(1857/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0147 checked_Join0159
def tree_Join0161 : Replay CertLeaf := .splitT tree_Join0146 tree_Join0160
theorem checked_Join0161 : tree_Join0161.check rationalOk ⟨(449/1600),(1857/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0146 tree_Join0160 ⟨(449/1600),(1857/6400),(51/200),(1/2)⟩ ⟨(449/1600),(3653/12800),(51/200),(1/2)⟩ ⟨(3653/12800),(1857/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0146 checked_Join0160
def tree_Join0162 : Replay CertLeaf := .splitM tree_Lemma22Part0132 tree_Join0161
theorem checked_Join0162 : tree_Join0162.check rationalOk ⟨(449/1600),(1857/6400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0132 tree_Join0161 ⟨(449/1600),(1857/6400),(1/100),(1/2)⟩ ⟨(449/1600),(1857/6400),(1/100),(51/200)⟩ ⟨(449/1600),(1857/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0132 checked_Join0161
def tree_Join0172 : Replay CertLeaf := .splitM tree_Join0163 tree_Join0171
theorem checked_Join0172 : tree_Join0172.check rationalOk ⟨(1857/6400),(151/512),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0163 tree_Join0171 ⟨(1857/6400),(151/512),(51/200),(1/2)⟩ ⟨(1857/6400),(151/512),(51/200),(151/400)⟩ ⟨(1857/6400),(151/512),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0163 checked_Join0171
def tree_Join0182 : Replay CertLeaf := .splitT tree_Join0172 tree_Join0181
theorem checked_Join0182 : tree_Join0182.check rationalOk ⟨(1857/6400),(959/3200),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0172 tree_Join0181 ⟨(1857/6400),(959/3200),(51/200),(1/2)⟩ ⟨(1857/6400),(151/512),(51/200),(1/2)⟩ ⟨(151/512),(959/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0172 checked_Join0181
def tree_Join0183 : Replay CertLeaf := .splitM tree_Lemma22Part0166 tree_Join0182
theorem checked_Join0183 : tree_Join0183.check rationalOk ⟨(1857/6400),(959/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0166 tree_Join0182 ⟨(1857/6400),(959/3200),(1/100),(1/2)⟩ ⟨(1857/6400),(959/3200),(1/100),(51/200)⟩ ⟨(1857/6400),(959/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0166 checked_Join0182
def tree_Join0184 : Replay CertLeaf := .splitT tree_Join0162 tree_Join0183
theorem checked_Join0184 : tree_Join0184.check rationalOk ⟨(449/1600),(959/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0162 tree_Join0183 ⟨(449/1600),(959/3200),(1/100),(1/2)⟩ ⟨(449/1600),(1857/6400),(1/100),(1/2)⟩ ⟨(1857/6400),(959/3200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0162 checked_Join0183
def tree_Join0198 : Replay CertLeaf := .splitT tree_Join0191 tree_Join0197
theorem checked_Join0198 : tree_Join0198.check rationalOk ⟨(959/3200),(1979/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0191 tree_Join0197 ⟨(959/3200),(1979/6400),(51/200),(1/2)⟩ ⟨(959/3200),(3897/12800),(51/200),(1/2)⟩ ⟨(3897/12800),(1979/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0191 checked_Join0197
def tree_Join0199 : Replay CertLeaf := .splitM tree_Lemma22Part0188 tree_Join0198
theorem checked_Join0199 : tree_Join0199.check rationalOk ⟨(959/3200),(1979/6400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0188 tree_Join0198 ⟨(959/3200),(1979/6400),(1/100),(1/2)⟩ ⟨(959/3200),(1979/6400),(1/100),(51/200)⟩ ⟨(959/3200),(1979/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0188 checked_Join0198
def tree_Join0211 : Replay CertLeaf := .splitT tree_Join0205 tree_Join0210
theorem checked_Join0211 : tree_Join0211.check rationalOk ⟨(1979/6400),(51/160),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0205 tree_Join0210 ⟨(1979/6400),(51/160),(51/200),(1/2)⟩ ⟨(1979/6400),(4019/12800),(51/200),(1/2)⟩ ⟨(4019/12800),(51/160),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0205 checked_Join0210
def tree_Join0212 : Replay CertLeaf := .splitM tree_Lemma22Part0204 tree_Join0211
theorem checked_Join0212 : tree_Join0212.check rationalOk ⟨(1979/6400),(51/160),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0204 tree_Join0211 ⟨(1979/6400),(51/160),(1/100),(1/2)⟩ ⟨(1979/6400),(51/160),(1/100),(51/200)⟩ ⟨(1979/6400),(51/160),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0204 checked_Join0211
def tree_Join0213 : Replay CertLeaf := .splitT tree_Join0199 tree_Join0212
theorem checked_Join0213 : tree_Join0213.check rationalOk ⟨(959/3200),(51/160),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0199 tree_Join0212 ⟨(959/3200),(51/160),(1/100),(1/2)⟩ ⟨(959/3200),(1979/6400),(1/100),(1/2)⟩ ⟨(1979/6400),(51/160),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0199 checked_Join0212
def tree_Join0214 : Replay CertLeaf := .splitT tree_Join0184 tree_Join0213
theorem checked_Join0214 : tree_Join0214.check rationalOk ⟨(449/1600),(51/160),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0184 tree_Join0213 ⟨(449/1600),(51/160),(1/100),(1/2)⟩ ⟨(449/1600),(959/3200),(1/100),(1/2)⟩ ⟨(959/3200),(51/160),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0184 checked_Join0213
def tree_Join0215 : Replay CertLeaf := .splitT tree_Join0129 tree_Join0214
theorem checked_Join0215 : tree_Join0215.check rationalOk ⟨(97/400),(51/160),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0129 tree_Join0214 ⟨(97/400),(51/160),(1/100),(1/2)⟩ ⟨(97/400),(449/1600),(1/100),(1/2)⟩ ⟨(449/1600),(51/160),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0129 checked_Join0214
def tree_Join0228 : Replay CertLeaf := .splitT tree_Join0221 tree_Join0227
theorem checked_Join0228 : tree_Join0228.check rationalOk ⟨(51/160),(1081/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0221 tree_Join0227 ⟨(51/160),(1081/3200),(1/100),(1/2)⟩ ⟨(51/160),(2101/6400),(1/100),(1/2)⟩ ⟨(2101/6400),(1081/3200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0221 checked_Join0227
def tree_Join0237 : Replay CertLeaf := .splitT tree_Join0228 tree_Join0236
theorem checked_Join0237 : tree_Join0237.check rationalOk ⟨(51/160),(571/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0228 tree_Join0236 ⟨(51/160),(571/1600),(1/100),(1/2)⟩ ⟨(51/160),(1081/3200),(1/100),(1/2)⟩ ⟨(1081/3200),(571/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0228 checked_Join0236
def tree_Join0246 : Replay CertLeaf := .splitT tree_Join0237 tree_Join0245
theorem checked_Join0246 : tree_Join0246.check rationalOk ⟨(51/160),(79/200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0237 tree_Join0245 ⟨(51/160),(79/200),(1/100),(1/2)⟩ ⟨(51/160),(571/1600),(1/100),(1/2)⟩ ⟨(571/1600),(79/200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0237 checked_Join0245
def tree_Join0247 : Replay CertLeaf := .splitT tree_Join0215 tree_Join0246
theorem checked_Join0247 : tree_Join0247.check rationalOk ⟨(97/400),(79/200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0215 tree_Join0246 ⟨(97/400),(79/200),(1/100),(1/2)⟩ ⟨(97/400),(51/160),(1/100),(1/2)⟩ ⟨(51/160),(79/200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0215 checked_Join0246
def tree_Join0248 : Replay CertLeaf := .splitT tree_Join0028 tree_Join0247
theorem checked_Join0248 : tree_Join0248.check rationalOk ⟨(9/100),(79/200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0028 tree_Join0247 ⟨(9/100),(79/200),(1/100),(1/2)⟩ ⟨(9/100),(97/400),(1/100),(1/2)⟩ ⟨(97/400),(79/200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0028 checked_Join0247
def tree_Join0258 : Replay CertLeaf := .splitT tree_Join0255 tree_Join0257
theorem checked_Join0258 : tree_Join0258.check rationalOk ⟨(79/200),(7/10),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0255 tree_Join0257 ⟨(79/200),(7/10),(1/100),(1/2)⟩ ⟨(79/200),(219/400),(1/100),(1/2)⟩ ⟨(219/400),(7/10),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0255 checked_Join0257
def tree_Join0259 : Replay CertLeaf := .splitT tree_Join0248 tree_Join0258
theorem checked_Join0259 : tree_Join0259.check rationalOk ⟨(9/100),(7/10),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0248 tree_Join0258 ⟨(9/100),(7/10),(1/100),(1/2)⟩ ⟨(9/100),(79/200),(1/100),(1/2)⟩ ⟨(79/200),(7/10),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0248 checked_Join0258

def certificate22 : Replay CertLeaf := tree_Join0259
def rectangle22 : Rectangle := ⟨(9/100),(7/10),(1/100),(1/2)⟩

theorem certificate22_rational_checks : certificate22.check rationalOk rectangle22 = true :=
  checked_Join0259

/-- After the actual leaf enclosures are proved, the checked tree
excludes every point of the rectangle. -/
theorem rectangle22_from_enclosures (Y : ℝ → ℝ) (mono : Monotone Y)
    (cert : certificate22.AllLeaves (fun b d => BoxData Y baseUp gainUp b d.1) rectangle22) :
    ∀ t m, rectangle22.Contains t m →
      ¬ CandidateAt (Real.exp t) (widthA t m) (widthB t m) (Y (t/m)) (Y (t/(1-m)))
        (2-Real.sqrt (3/4)) (Real.log 7/2) := by
  apply Replay.sound_local rationalOk (fun b d => BoxData Y baseUp gainUp b d.1)
    _ ?_ certificate22 rectangle22 cert certificate22_rational_checks
  intro b d bd h t m inside
  exact arithmetic_sound d.2 (boxData_encloses Y mono bd inside) h

end Lemniscate22
#print axioms Lemniscate22.certificate22_rational_checks
#print axioms Lemniscate22.rectangle22_from_enclosures
