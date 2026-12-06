import ReplayJoin
import Lemma22Part0241
import Lemma22Part0242
import Lemma22Part0243
import Lemma22Part0244
import Lemma22Part0245
import Lemma22Part0246
import Lemma22Part0247
import Lemma22Part0248
import Lemma22Part0249

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0238 : Replay CertLeaf := .splitT tree_Lemma22Part0242 tree_Lemma22Part0243
theorem checked_Join0238 : tree_Join0238.check rationalOk ⟨(571/1600),(469/1280),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0242 tree_Lemma22Part0243 ⟨(571/1600),(469/1280),(51/200),(1/2)⟩ ⟨(571/1600),(4629/12800),(51/200),(1/2)⟩ ⟨(4629/12800),(469/1280),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0242 checked_Lemma22Part0243
def tree_Join0239 : Replay CertLeaf := .splitM tree_Lemma22Part0241 tree_Join0238
theorem checked_Join0239 : tree_Join0239.check rationalOk ⟨(571/1600),(469/1280),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0241 tree_Join0238 ⟨(571/1600),(469/1280),(1/100),(1/2)⟩ ⟨(571/1600),(469/1280),(1/100),(51/200)⟩ ⟨(571/1600),(469/1280),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0241 checked_Join0238
def tree_Join0240 : Replay CertLeaf := .splitT tree_Lemma22Part0245 tree_Lemma22Part0246
theorem checked_Join0240 : tree_Join0240.check rationalOk ⟨(469/1280),(1203/3200),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0245 tree_Lemma22Part0246 ⟨(469/1280),(1203/3200),(51/200),(1/2)⟩ ⟨(469/1280),(4751/12800),(51/200),(1/2)⟩ ⟨(4751/12800),(1203/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0245 checked_Lemma22Part0246
def tree_Join0241 : Replay CertLeaf := .splitM tree_Lemma22Part0244 tree_Join0240
theorem checked_Join0241 : tree_Join0241.check rationalOk ⟨(469/1280),(1203/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0244 tree_Join0240 ⟨(469/1280),(1203/3200),(1/100),(1/2)⟩ ⟨(469/1280),(1203/3200),(1/100),(51/200)⟩ ⟨(469/1280),(1203/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0244 checked_Join0240
def tree_Join0242 : Replay CertLeaf := .splitT tree_Join0239 tree_Join0241
theorem checked_Join0242 : tree_Join0242.check rationalOk ⟨(571/1600),(1203/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0239 tree_Join0241 ⟨(571/1600),(1203/3200),(1/100),(1/2)⟩ ⟨(571/1600),(469/1280),(1/100),(1/2)⟩ ⟨(469/1280),(1203/3200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0239 checked_Join0241
def tree_Join0243 : Replay CertLeaf := .splitM tree_Lemma22Part0247 tree_Lemma22Part0248
theorem checked_Join0243 : tree_Join0243.check rationalOk ⟨(1203/3200),(2467/6400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0247 tree_Lemma22Part0248 ⟨(1203/3200),(2467/6400),(1/100),(1/2)⟩ ⟨(1203/3200),(2467/6400),(1/100),(51/200)⟩ ⟨(1203/3200),(2467/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0247 checked_Lemma22Part0248
def tree_Join0244 : Replay CertLeaf := .splitT tree_Join0243 tree_Lemma22Part0249
theorem checked_Join0244 : tree_Join0244.check rationalOk ⟨(1203/3200),(79/200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0243 tree_Lemma22Part0249 ⟨(1203/3200),(79/200),(1/100),(1/2)⟩ ⟨(1203/3200),(2467/6400),(1/100),(1/2)⟩ ⟨(2467/6400),(79/200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0243 checked_Lemma22Part0249
def tree_Join0245 : Replay CertLeaf := .splitT tree_Join0242 tree_Join0244
theorem checked_Join0245 : tree_Join0245.check rationalOk ⟨(571/1600),(79/200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0242 tree_Join0244 ⟨(571/1600),(79/200),(1/100),(1/2)⟩ ⟨(571/1600),(1203/3200),(1/100),(1/2)⟩ ⟨(1203/3200),(79/200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0242 checked_Join0244
end Lemniscate22
#print axioms Lemniscate22.checked_Join0245
