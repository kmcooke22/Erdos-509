import ReplayJoin
import Lemma22Part0057
import Lemma22Part0058
import Lemma22Part0059
import Lemma22Part0060
import Lemma22Part0061
import Lemma22Part0062
import Lemma22Part0063
import Lemma22Part0064
import Lemma22Part0065
import Lemma22Part0066

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0053 : Replay CertLeaf := .splitT tree_Lemma22Part0057 tree_Lemma22Part0058
theorem checked_Join0053 : tree_Join0053.check rationalOk ⟨(3287/12800),(837/3200),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0057 tree_Lemma22Part0058 ⟨(3287/12800),(837/3200),(51/200),(151/400)⟩ ⟨(3287/12800),(1327/5120),(51/200),(151/400)⟩ ⟨(1327/5120),(837/3200),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0057 checked_Lemma22Part0058
def tree_Join0054 : Replay CertLeaf := .splitT tree_Lemma22Part0059 tree_Lemma22Part0060
theorem checked_Join0054 : tree_Join0054.check rationalOk ⟨(3287/12800),(1327/5120),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0059 tree_Lemma22Part0060 ⟨(3287/12800),(1327/5120),(151/400),(351/800)⟩ ⟨(3287/12800),(13209/51200),(151/400),(351/800)⟩ ⟨(13209/51200),(1327/5120),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0059 checked_Lemma22Part0060
def tree_Join0055 : Replay CertLeaf := .splitT tree_Lemma22Part0061 tree_Lemma22Part0062
theorem checked_Join0055 : tree_Join0055.check rationalOk ⟨(3287/12800),(1327/5120),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0061 tree_Lemma22Part0062 ⟨(3287/12800),(1327/5120),(351/800),(1/2)⟩ ⟨(3287/12800),(13209/51200),(351/800),(1/2)⟩ ⟨(13209/51200),(1327/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0061 checked_Lemma22Part0062
def tree_Join0056 : Replay CertLeaf := .splitM tree_Join0054 tree_Join0055
theorem checked_Join0056 : tree_Join0056.check rationalOk ⟨(3287/12800),(1327/5120),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0054 tree_Join0055 ⟨(3287/12800),(1327/5120),(151/400),(1/2)⟩ ⟨(3287/12800),(1327/5120),(151/400),(351/800)⟩ ⟨(3287/12800),(1327/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0054 checked_Join0055
def tree_Join0057 : Replay CertLeaf := .splitT tree_Lemma22Part0063 tree_Lemma22Part0064
theorem checked_Join0057 : tree_Join0057.check rationalOk ⟨(1327/5120),(837/3200),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0063 tree_Lemma22Part0064 ⟨(1327/5120),(837/3200),(151/400),(351/800)⟩ ⟨(1327/5120),(13331/51200),(151/400),(351/800)⟩ ⟨(13331/51200),(837/3200),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0063 checked_Lemma22Part0064
def tree_Join0058 : Replay CertLeaf := .splitT tree_Lemma22Part0065 tree_Lemma22Part0066
theorem checked_Join0058 : tree_Join0058.check rationalOk ⟨(1327/5120),(837/3200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0065 tree_Lemma22Part0066 ⟨(1327/5120),(837/3200),(351/800),(1/2)⟩ ⟨(1327/5120),(13331/51200),(351/800),(1/2)⟩ ⟨(13331/51200),(837/3200),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0065 checked_Lemma22Part0066
def tree_Join0059 : Replay CertLeaf := .splitM tree_Join0057 tree_Join0058
theorem checked_Join0059 : tree_Join0059.check rationalOk ⟨(1327/5120),(837/3200),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0057 tree_Join0058 ⟨(1327/5120),(837/3200),(151/400),(1/2)⟩ ⟨(1327/5120),(837/3200),(151/400),(351/800)⟩ ⟨(1327/5120),(837/3200),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0057 checked_Join0058
def tree_Join0060 : Replay CertLeaf := .splitT tree_Join0056 tree_Join0059
theorem checked_Join0060 : tree_Join0060.check rationalOk ⟨(3287/12800),(837/3200),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0056 tree_Join0059 ⟨(3287/12800),(837/3200),(151/400),(1/2)⟩ ⟨(3287/12800),(1327/5120),(151/400),(1/2)⟩ ⟨(1327/5120),(837/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0056 checked_Join0059
def tree_Join0061 : Replay CertLeaf := .splitM tree_Join0053 tree_Join0060
theorem checked_Join0061 : tree_Join0061.check rationalOk ⟨(3287/12800),(837/3200),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0053 tree_Join0060 ⟨(3287/12800),(837/3200),(51/200),(1/2)⟩ ⟨(3287/12800),(837/3200),(51/200),(151/400)⟩ ⟨(3287/12800),(837/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0053 checked_Join0060
end Lemniscate22
#print axioms Lemniscate22.checked_Join0061
