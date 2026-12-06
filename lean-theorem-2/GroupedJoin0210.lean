import ReplayJoin
import Lemma22Part0212
import Lemma22Part0213
import Lemma22Part0214
import Lemma22Part0215
import Lemma22Part0216
import Lemma22Part0217

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0206 : Replay CertLeaf := .splitT tree_Lemma22Part0214 tree_Lemma22Part0215
theorem checked_Join0206 : tree_Join0206.check rationalOk ⟨(4019/12800),(8099/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0214 tree_Lemma22Part0215 ⟨(4019/12800),(8099/25600),(351/800),(1/2)⟩ ⟨(4019/12800),(16137/51200),(351/800),(1/2)⟩ ⟨(16137/51200),(8099/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0214 checked_Lemma22Part0215
def tree_Join0207 : Replay CertLeaf := .splitM tree_Lemma22Part0213 tree_Join0206
theorem checked_Join0207 : tree_Join0207.check rationalOk ⟨(4019/12800),(8099/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0213 tree_Join0206 ⟨(4019/12800),(8099/25600),(151/400),(1/2)⟩ ⟨(4019/12800),(8099/25600),(151/400),(351/800)⟩ ⟨(4019/12800),(8099/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0213 checked_Join0206
def tree_Join0208 : Replay CertLeaf := .splitM tree_Lemma22Part0216 tree_Lemma22Part0217
theorem checked_Join0208 : tree_Join0208.check rationalOk ⟨(8099/25600),(51/160),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0216 tree_Lemma22Part0217 ⟨(8099/25600),(51/160),(151/400),(1/2)⟩ ⟨(8099/25600),(51/160),(151/400),(351/800)⟩ ⟨(8099/25600),(51/160),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0216 checked_Lemma22Part0217
def tree_Join0209 : Replay CertLeaf := .splitT tree_Join0207 tree_Join0208
theorem checked_Join0209 : tree_Join0209.check rationalOk ⟨(4019/12800),(51/160),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0207 tree_Join0208 ⟨(4019/12800),(51/160),(151/400),(1/2)⟩ ⟨(4019/12800),(8099/25600),(151/400),(1/2)⟩ ⟨(8099/25600),(51/160),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0207 checked_Join0208
def tree_Join0210 : Replay CertLeaf := .splitM tree_Lemma22Part0212 tree_Join0209
theorem checked_Join0210 : tree_Join0210.check rationalOk ⟨(4019/12800),(51/160),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0212 tree_Join0209 ⟨(4019/12800),(51/160),(51/200),(1/2)⟩ ⟨(4019/12800),(51/160),(51/200),(151/400)⟩ ⟨(4019/12800),(51/160),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0212 checked_Join0209
end Lemniscate22
#print axioms Lemniscate22.checked_Join0210
