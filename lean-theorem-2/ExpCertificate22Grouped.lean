import Certificate22Grouped
import ExpAllLeaves
import ReplayJoin
import ExpGroupedJoin0000
import ExpGroupedJoin0005
import ExpGroupedJoin0011
import ExpGroupedJoin0017
import ExpGroupedJoin0024
import ExpGroupedJoin0034
import ExpGroupedJoin0041
import ExpGroupedJoin0052
import ExpGroupedJoin0061
import ExpGroupedJoin0065
import ExpGroupedJoin0074
import ExpGroupedJoin0076
import ExpGroupedJoin0081
import ExpGroupedJoin0087
import ExpGroupedJoin0092
import ExpGroupedJoin0099
import ExpGroupedJoin0106
import ExpGroupedJoin0109
import ExpGroupedJoin0116
import ExpGroupedJoin0123
import ExpGroupedJoin0130
import ExpGroupedJoin0137
import ExpGroupedJoin0144
import ExpGroupedJoin0147
import ExpGroupedJoin0153
import ExpGroupedJoin0158
import ExpGroupedJoin0163
import ExpGroupedJoin0171
import ExpGroupedJoin0181
import ExpGroupedJoin0191
import ExpGroupedJoin0197
import ExpGroupedJoin0205
import ExpGroupedJoin0210
import ExpGroupedJoin0221
import ExpGroupedJoin0227
import ExpGroupedJoin0236
import ExpGroupedJoin0245
import ExpGroupedJoin0255
import ExpGroupedJoin0257
import ExpLemma22Part0030
import ExpLemma22Part0046
import ExpLemma22Part0067
import ExpLemma22Part0095
import ExpLemma22Part0132
import ExpLemma22Part0166
import ExpLemma22Part0188
import ExpLemma22Part0204

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0025 : tree_Join0025.check expOk ⟨(143/640),(97/400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0017 tree_Join0024 ⟨(143/640),(97/400),(1/100),(1/2)⟩ ⟨(143/640),(1491/6400),(1/100),(1/2)⟩ ⟨(1491/6400),(97/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0017 exp_checked_Join0024

theorem exp_checked_Join0026 : tree_Join0026.check expOk ⟨(327/1600),(97/400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0011 tree_Join0025 ⟨(327/1600),(97/400),(1/100),(1/2)⟩ ⟨(327/1600),(143/640),(1/100),(1/2)⟩ ⟨(143/640),(97/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0011 exp_checked_Join0025

theorem exp_checked_Join0027 : tree_Join0027.check expOk ⟨(133/800),(97/400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0005 tree_Join0026 ⟨(133/800),(97/400),(1/100),(1/2)⟩ ⟨(133/800),(327/1600),(1/100),(1/2)⟩ ⟨(327/1600),(97/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0005 exp_checked_Join0026

theorem exp_checked_Join0028 : tree_Join0028.check expOk ⟨(9/100),(97/400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0000 tree_Join0027 ⟨(9/100),(97/400),(1/100),(1/2)⟩ ⟨(9/100),(133/800),(1/100),(1/2)⟩ ⟨(133/800),(97/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0000 exp_checked_Join0027

theorem exp_checked_Join0042 : tree_Join0042.check expOk ⟨(97/400),(1613/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0034 tree_Join0041 ⟨(97/400),(1613/6400),(51/200),(1/2)⟩ ⟨(97/400),(633/2560),(51/200),(1/2)⟩ ⟨(633/2560),(1613/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0034 exp_checked_Join0041

theorem exp_checked_Join0043 : tree_Join0043.check expOk ⟨(97/400),(1613/6400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0030 tree_Join0042 ⟨(97/400),(1613/6400),(1/100),(1/2)⟩ ⟨(97/400),(1613/6400),(1/100),(51/200)⟩ ⟨(97/400),(1613/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0030 exp_checked_Join0042

theorem exp_checked_Join0062 : tree_Join0062.check expOk ⟨(1613/6400),(837/3200),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0052 tree_Join0061 ⟨(1613/6400),(837/3200),(51/200),(1/2)⟩ ⟨(1613/6400),(3287/12800),(51/200),(1/2)⟩ ⟨(3287/12800),(837/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0052 exp_checked_Join0061

theorem exp_checked_Join0063 : tree_Join0063.check expOk ⟨(1613/6400),(837/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0046 tree_Join0062 ⟨(1613/6400),(837/3200),(1/100),(1/2)⟩ ⟨(1613/6400),(837/3200),(1/100),(51/200)⟩ ⟨(1613/6400),(837/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0046 exp_checked_Join0062

theorem exp_checked_Join0064 : tree_Join0064.check expOk ⟨(97/400),(837/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0043 tree_Join0063 ⟨(97/400),(837/3200),(1/100),(1/2)⟩ ⟨(97/400),(1613/6400),(1/100),(1/2)⟩ ⟨(1613/6400),(837/3200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0043 exp_checked_Join0063

theorem exp_checked_Join0075 : tree_Join0075.check expOk ⟨(837/3200),(3409/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0065 tree_Join0074 ⟨(837/3200),(3409/12800),(51/200),(1/2)⟩ ⟨(837/3200),(3409/12800),(51/200),(151/400)⟩ ⟨(837/3200),(3409/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0065 exp_checked_Join0074

theorem exp_checked_Join0088 : tree_Join0088.check expOk ⟨(3409/12800),(347/1280),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0081 tree_Join0087 ⟨(3409/12800),(347/1280),(151/400),(1/2)⟩ ⟨(3409/12800),(6879/25600),(151/400),(1/2)⟩ ⟨(6879/25600),(347/1280),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0081 exp_checked_Join0087

theorem exp_checked_Join0089 : tree_Join0089.check expOk ⟨(3409/12800),(347/1280),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0076 tree_Join0088 ⟨(3409/12800),(347/1280),(51/200),(1/2)⟩ ⟨(3409/12800),(347/1280),(51/200),(151/400)⟩ ⟨(3409/12800),(347/1280),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0076 exp_checked_Join0088

theorem exp_checked_Join0090 : tree_Join0090.check expOk ⟨(837/3200),(347/1280),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0075 tree_Join0089 ⟨(837/3200),(347/1280),(51/200),(1/2)⟩ ⟨(837/3200),(3409/12800),(51/200),(1/2)⟩ ⟨(3409/12800),(347/1280),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0075 exp_checked_Join0089

theorem exp_checked_Join0091 : tree_Join0091.check expOk ⟨(837/3200),(347/1280),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0067 tree_Join0090 ⟨(837/3200),(347/1280),(1/100),(1/2)⟩ ⟨(837/3200),(347/1280),(1/100),(51/200)⟩ ⟨(837/3200),(347/1280),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0067 exp_checked_Join0090

theorem exp_checked_Join0107 : tree_Join0107.check expOk ⟨(347/1280),(3531/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0099 tree_Join0106 ⟨(347/1280),(3531/12800),(151/400),(1/2)⟩ ⟨(347/1280),(7001/25600),(151/400),(1/2)⟩ ⟨(7001/25600),(3531/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0099 exp_checked_Join0106

theorem exp_checked_Join0108 : tree_Join0108.check expOk ⟨(347/1280),(3531/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0092 tree_Join0107 ⟨(347/1280),(3531/12800),(51/200),(1/2)⟩ ⟨(347/1280),(3531/12800),(51/200),(151/400)⟩ ⟨(347/1280),(3531/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0092 exp_checked_Join0107

theorem exp_checked_Join0124 : tree_Join0124.check expOk ⟨(3531/12800),(449/1600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0116 tree_Join0123 ⟨(3531/12800),(449/1600),(151/400),(1/2)⟩ ⟨(3531/12800),(7123/25600),(151/400),(1/2)⟩ ⟨(7123/25600),(449/1600),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0116 exp_checked_Join0123

theorem exp_checked_Join0125 : tree_Join0125.check expOk ⟨(3531/12800),(449/1600),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0109 tree_Join0124 ⟨(3531/12800),(449/1600),(51/200),(1/2)⟩ ⟨(3531/12800),(449/1600),(51/200),(151/400)⟩ ⟨(3531/12800),(449/1600),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0109 exp_checked_Join0124

theorem exp_checked_Join0126 : tree_Join0126.check expOk ⟨(347/1280),(449/1600),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0108 tree_Join0125 ⟨(347/1280),(449/1600),(51/200),(1/2)⟩ ⟨(347/1280),(3531/12800),(51/200),(1/2)⟩ ⟨(3531/12800),(449/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0108 exp_checked_Join0125

theorem exp_checked_Join0127 : tree_Join0127.check expOk ⟨(347/1280),(449/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0095 tree_Join0126 ⟨(347/1280),(449/1600),(1/100),(1/2)⟩ ⟨(347/1280),(449/1600),(1/100),(51/200)⟩ ⟨(347/1280),(449/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0095 exp_checked_Join0126

theorem exp_checked_Join0128 : tree_Join0128.check expOk ⟨(837/3200),(449/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0091 tree_Join0127 ⟨(837/3200),(449/1600),(1/100),(1/2)⟩ ⟨(837/3200),(347/1280),(1/100),(1/2)⟩ ⟨(347/1280),(449/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0091 exp_checked_Join0127

theorem exp_checked_Join0129 : tree_Join0129.check expOk ⟨(97/400),(449/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0064 tree_Join0128 ⟨(97/400),(449/1600),(1/100),(1/2)⟩ ⟨(97/400),(837/3200),(1/100),(1/2)⟩ ⟨(837/3200),(449/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0064 exp_checked_Join0128

theorem exp_checked_Join0145 : tree_Join0145.check expOk ⟨(449/1600),(3653/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0137 tree_Join0144 ⟨(449/1600),(3653/12800),(151/400),(1/2)⟩ ⟨(449/1600),(1449/5120),(151/400),(1/2)⟩ ⟨(1449/5120),(3653/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0137 exp_checked_Join0144

theorem exp_checked_Join0146 : tree_Join0146.check expOk ⟨(449/1600),(3653/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0130 tree_Join0145 ⟨(449/1600),(3653/12800),(51/200),(1/2)⟩ ⟨(449/1600),(3653/12800),(51/200),(151/400)⟩ ⟨(449/1600),(3653/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0130 exp_checked_Join0145

theorem exp_checked_Join0159 : tree_Join0159.check expOk ⟨(3653/12800),(1857/6400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0153 tree_Join0158 ⟨(3653/12800),(1857/6400),(151/400),(1/2)⟩ ⟨(3653/12800),(7367/25600),(151/400),(1/2)⟩ ⟨(7367/25600),(1857/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0153 exp_checked_Join0158

theorem exp_checked_Join0160 : tree_Join0160.check expOk ⟨(3653/12800),(1857/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0147 tree_Join0159 ⟨(3653/12800),(1857/6400),(51/200),(1/2)⟩ ⟨(3653/12800),(1857/6400),(51/200),(151/400)⟩ ⟨(3653/12800),(1857/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0147 exp_checked_Join0159

theorem exp_checked_Join0161 : tree_Join0161.check expOk ⟨(449/1600),(1857/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0146 tree_Join0160 ⟨(449/1600),(1857/6400),(51/200),(1/2)⟩ ⟨(449/1600),(3653/12800),(51/200),(1/2)⟩ ⟨(3653/12800),(1857/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0146 exp_checked_Join0160

theorem exp_checked_Join0162 : tree_Join0162.check expOk ⟨(449/1600),(1857/6400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0132 tree_Join0161 ⟨(449/1600),(1857/6400),(1/100),(1/2)⟩ ⟨(449/1600),(1857/6400),(1/100),(51/200)⟩ ⟨(449/1600),(1857/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0132 exp_checked_Join0161

theorem exp_checked_Join0172 : tree_Join0172.check expOk ⟨(1857/6400),(151/512),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0163 tree_Join0171 ⟨(1857/6400),(151/512),(51/200),(1/2)⟩ ⟨(1857/6400),(151/512),(51/200),(151/400)⟩ ⟨(1857/6400),(151/512),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0163 exp_checked_Join0171

theorem exp_checked_Join0182 : tree_Join0182.check expOk ⟨(1857/6400),(959/3200),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0172 tree_Join0181 ⟨(1857/6400),(959/3200),(51/200),(1/2)⟩ ⟨(1857/6400),(151/512),(51/200),(1/2)⟩ ⟨(151/512),(959/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0172 exp_checked_Join0181

theorem exp_checked_Join0183 : tree_Join0183.check expOk ⟨(1857/6400),(959/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0166 tree_Join0182 ⟨(1857/6400),(959/3200),(1/100),(1/2)⟩ ⟨(1857/6400),(959/3200),(1/100),(51/200)⟩ ⟨(1857/6400),(959/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0166 exp_checked_Join0182

theorem exp_checked_Join0184 : tree_Join0184.check expOk ⟨(449/1600),(959/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0162 tree_Join0183 ⟨(449/1600),(959/3200),(1/100),(1/2)⟩ ⟨(449/1600),(1857/6400),(1/100),(1/2)⟩ ⟨(1857/6400),(959/3200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0162 exp_checked_Join0183

theorem exp_checked_Join0198 : tree_Join0198.check expOk ⟨(959/3200),(1979/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0191 tree_Join0197 ⟨(959/3200),(1979/6400),(51/200),(1/2)⟩ ⟨(959/3200),(3897/12800),(51/200),(1/2)⟩ ⟨(3897/12800),(1979/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0191 exp_checked_Join0197

theorem exp_checked_Join0199 : tree_Join0199.check expOk ⟨(959/3200),(1979/6400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0188 tree_Join0198 ⟨(959/3200),(1979/6400),(1/100),(1/2)⟩ ⟨(959/3200),(1979/6400),(1/100),(51/200)⟩ ⟨(959/3200),(1979/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0188 exp_checked_Join0198

theorem exp_checked_Join0211 : tree_Join0211.check expOk ⟨(1979/6400),(51/160),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0205 tree_Join0210 ⟨(1979/6400),(51/160),(51/200),(1/2)⟩ ⟨(1979/6400),(4019/12800),(51/200),(1/2)⟩ ⟨(4019/12800),(51/160),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0205 exp_checked_Join0210

theorem exp_checked_Join0212 : tree_Join0212.check expOk ⟨(1979/6400),(51/160),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0204 tree_Join0211 ⟨(1979/6400),(51/160),(1/100),(1/2)⟩ ⟨(1979/6400),(51/160),(1/100),(51/200)⟩ ⟨(1979/6400),(51/160),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0204 exp_checked_Join0211

theorem exp_checked_Join0213 : tree_Join0213.check expOk ⟨(959/3200),(51/160),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0199 tree_Join0212 ⟨(959/3200),(51/160),(1/100),(1/2)⟩ ⟨(959/3200),(1979/6400),(1/100),(1/2)⟩ ⟨(1979/6400),(51/160),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0199 exp_checked_Join0212

theorem exp_checked_Join0214 : tree_Join0214.check expOk ⟨(449/1600),(51/160),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0184 tree_Join0213 ⟨(449/1600),(51/160),(1/100),(1/2)⟩ ⟨(449/1600),(959/3200),(1/100),(1/2)⟩ ⟨(959/3200),(51/160),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0184 exp_checked_Join0213

theorem exp_checked_Join0215 : tree_Join0215.check expOk ⟨(97/400),(51/160),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0129 tree_Join0214 ⟨(97/400),(51/160),(1/100),(1/2)⟩ ⟨(97/400),(449/1600),(1/100),(1/2)⟩ ⟨(449/1600),(51/160),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0129 exp_checked_Join0214

theorem exp_checked_Join0228 : tree_Join0228.check expOk ⟨(51/160),(1081/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0221 tree_Join0227 ⟨(51/160),(1081/3200),(1/100),(1/2)⟩ ⟨(51/160),(2101/6400),(1/100),(1/2)⟩ ⟨(2101/6400),(1081/3200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0221 exp_checked_Join0227

theorem exp_checked_Join0237 : tree_Join0237.check expOk ⟨(51/160),(571/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0228 tree_Join0236 ⟨(51/160),(571/1600),(1/100),(1/2)⟩ ⟨(51/160),(1081/3200),(1/100),(1/2)⟩ ⟨(1081/3200),(571/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0228 exp_checked_Join0236

theorem exp_checked_Join0246 : tree_Join0246.check expOk ⟨(51/160),(79/200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0237 tree_Join0245 ⟨(51/160),(79/200),(1/100),(1/2)⟩ ⟨(51/160),(571/1600),(1/100),(1/2)⟩ ⟨(571/1600),(79/200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0237 exp_checked_Join0245

theorem exp_checked_Join0247 : tree_Join0247.check expOk ⟨(97/400),(79/200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0215 tree_Join0246 ⟨(97/400),(79/200),(1/100),(1/2)⟩ ⟨(97/400),(51/160),(1/100),(1/2)⟩ ⟨(51/160),(79/200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0215 exp_checked_Join0246

theorem exp_checked_Join0248 : tree_Join0248.check expOk ⟨(9/100),(79/200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0028 tree_Join0247 ⟨(9/100),(79/200),(1/100),(1/2)⟩ ⟨(9/100),(97/400),(1/100),(1/2)⟩ ⟨(97/400),(79/200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0028 exp_checked_Join0247

theorem exp_checked_Join0258 : tree_Join0258.check expOk ⟨(79/200),(7/10),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0255 tree_Join0257 ⟨(79/200),(7/10),(1/100),(1/2)⟩ ⟨(79/200),(219/400),(1/100),(1/2)⟩ ⟨(219/400),(7/10),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0255 exp_checked_Join0257

theorem exp_checked_Join0259 : tree_Join0259.check expOk ⟨(9/100),(7/10),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0248 tree_Join0258 ⟨(9/100),(7/10),(1/100),(1/2)⟩ ⟨(9/100),(79/200),(1/100),(1/2)⟩ ⟨(79/200),(7/10),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0248 exp_checked_Join0258
theorem certificate22_exp_checks : certificate22.check expOk rectangle22 = true :=
  exp_checked_Join0259

theorem certificate22_exp_enclosures : certificate22.AllLeaves ExpData rectangle22 :=
  Replay.checked_to_AllLeaves expOk ExpData expOk_sound certificate22 rectangle22
    certificate22_exp_checks

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0025
#print axioms Lemniscate22.exp_checked_Join0026
#print axioms Lemniscate22.exp_checked_Join0027
#print axioms Lemniscate22.exp_checked_Join0028
#print axioms Lemniscate22.exp_checked_Join0042
#print axioms Lemniscate22.exp_checked_Join0043
#print axioms Lemniscate22.exp_checked_Join0062
#print axioms Lemniscate22.exp_checked_Join0063
#print axioms Lemniscate22.exp_checked_Join0064
#print axioms Lemniscate22.exp_checked_Join0075
#print axioms Lemniscate22.exp_checked_Join0088
#print axioms Lemniscate22.exp_checked_Join0089
#print axioms Lemniscate22.exp_checked_Join0090
#print axioms Lemniscate22.exp_checked_Join0091
#print axioms Lemniscate22.exp_checked_Join0107
#print axioms Lemniscate22.exp_checked_Join0108
#print axioms Lemniscate22.exp_checked_Join0124
#print axioms Lemniscate22.exp_checked_Join0125
#print axioms Lemniscate22.exp_checked_Join0126
#print axioms Lemniscate22.exp_checked_Join0127
#print axioms Lemniscate22.exp_checked_Join0128
#print axioms Lemniscate22.exp_checked_Join0129
#print axioms Lemniscate22.exp_checked_Join0145
#print axioms Lemniscate22.exp_checked_Join0146
#print axioms Lemniscate22.exp_checked_Join0159
#print axioms Lemniscate22.exp_checked_Join0160
#print axioms Lemniscate22.exp_checked_Join0161
#print axioms Lemniscate22.exp_checked_Join0162
#print axioms Lemniscate22.exp_checked_Join0172
#print axioms Lemniscate22.exp_checked_Join0182
#print axioms Lemniscate22.exp_checked_Join0183
#print axioms Lemniscate22.exp_checked_Join0184
#print axioms Lemniscate22.exp_checked_Join0198
#print axioms Lemniscate22.exp_checked_Join0199
#print axioms Lemniscate22.exp_checked_Join0211
#print axioms Lemniscate22.exp_checked_Join0212
#print axioms Lemniscate22.exp_checked_Join0213
#print axioms Lemniscate22.exp_checked_Join0214
#print axioms Lemniscate22.exp_checked_Join0215
#print axioms Lemniscate22.exp_checked_Join0228
#print axioms Lemniscate22.exp_checked_Join0237
#print axioms Lemniscate22.exp_checked_Join0246
#print axioms Lemniscate22.exp_checked_Join0247
#print axioms Lemniscate22.exp_checked_Join0248
#print axioms Lemniscate22.exp_checked_Join0258
#print axioms Lemniscate22.exp_checked_Join0259
#print axioms Lemniscate22.certificate22_exp_enclosures
