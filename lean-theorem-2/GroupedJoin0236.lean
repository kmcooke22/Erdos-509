import ReplayJoin
import Lemma22Part0232
import Lemma22Part0233
import Lemma22Part0234
import Lemma22Part0235
import Lemma22Part0236
import Lemma22Part0237
import Lemma22Part0238
import Lemma22Part0239
import Lemma22Part0240

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0229 : Replay CertLeaf := .splitT tree_Lemma22Part0234 tree_Lemma22Part0235
theorem checked_Join0229 : tree_Join0229.check rationalOk ⟨(1081/3200),(877/2560),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0234 tree_Lemma22Part0235 ⟨(1081/3200),(877/2560),(151/400),(1/2)⟩ ⟨(1081/3200),(8709/25600),(151/400),(1/2)⟩ ⟨(8709/25600),(877/2560),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0234 checked_Lemma22Part0235
def tree_Join0230 : Replay CertLeaf := .splitM tree_Lemma22Part0233 tree_Join0229
theorem checked_Join0230 : tree_Join0230.check rationalOk ⟨(1081/3200),(877/2560),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0233 tree_Join0229 ⟨(1081/3200),(877/2560),(51/200),(1/2)⟩ ⟨(1081/3200),(877/2560),(51/200),(151/400)⟩ ⟨(1081/3200),(877/2560),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0233 checked_Join0229
def tree_Join0231 : Replay CertLeaf := .splitM tree_Lemma22Part0236 tree_Lemma22Part0237
theorem checked_Join0231 : tree_Join0231.check rationalOk ⟨(877/2560),(2223/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0236 tree_Lemma22Part0237 ⟨(877/2560),(2223/6400),(51/200),(1/2)⟩ ⟨(877/2560),(2223/6400),(51/200),(151/400)⟩ ⟨(877/2560),(2223/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0236 checked_Lemma22Part0237
def tree_Join0232 : Replay CertLeaf := .splitT tree_Join0230 tree_Join0231
theorem checked_Join0232 : tree_Join0232.check rationalOk ⟨(1081/3200),(2223/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0230 tree_Join0231 ⟨(1081/3200),(2223/6400),(51/200),(1/2)⟩ ⟨(1081/3200),(877/2560),(51/200),(1/2)⟩ ⟨(877/2560),(2223/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0230 checked_Join0231
def tree_Join0233 : Replay CertLeaf := .splitM tree_Lemma22Part0232 tree_Join0232
theorem checked_Join0233 : tree_Join0233.check rationalOk ⟨(1081/3200),(2223/6400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0232 tree_Join0232 ⟨(1081/3200),(2223/6400),(1/100),(1/2)⟩ ⟨(1081/3200),(2223/6400),(1/100),(51/200)⟩ ⟨(1081/3200),(2223/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0232 checked_Join0232
def tree_Join0234 : Replay CertLeaf := .splitT tree_Lemma22Part0239 tree_Lemma22Part0240
theorem checked_Join0234 : tree_Join0234.check rationalOk ⟨(2223/6400),(571/1600),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0239 tree_Lemma22Part0240 ⟨(2223/6400),(571/1600),(51/200),(1/2)⟩ ⟨(2223/6400),(4507/12800),(51/200),(1/2)⟩ ⟨(4507/12800),(571/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0239 checked_Lemma22Part0240
def tree_Join0235 : Replay CertLeaf := .splitM tree_Lemma22Part0238 tree_Join0234
theorem checked_Join0235 : tree_Join0235.check rationalOk ⟨(2223/6400),(571/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0238 tree_Join0234 ⟨(2223/6400),(571/1600),(1/100),(1/2)⟩ ⟨(2223/6400),(571/1600),(1/100),(51/200)⟩ ⟨(2223/6400),(571/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0238 checked_Join0234
def tree_Join0236 : Replay CertLeaf := .splitT tree_Join0233 tree_Join0235
theorem checked_Join0236 : tree_Join0236.check rationalOk ⟨(1081/3200),(571/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0233 tree_Join0235 ⟨(1081/3200),(571/1600),(1/100),(1/2)⟩ ⟨(1081/3200),(2223/6400),(1/100),(1/2)⟩ ⟨(2223/6400),(571/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0233 checked_Join0235
end Lemniscate22
#print axioms Lemniscate22.checked_Join0236
