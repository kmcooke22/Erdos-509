import ReplayJoin
import Lemma22Part0205
import Lemma22Part0206
import Lemma22Part0207
import Lemma22Part0208
import Lemma22Part0209
import Lemma22Part0210
import Lemma22Part0211

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0200 : Replay CertLeaf := .splitT tree_Lemma22Part0207 tree_Lemma22Part0208
theorem checked_Join0200 : tree_Join0200.check rationalOk ⟨(1979/6400),(7977/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0207 tree_Lemma22Part0208 ⟨(1979/6400),(7977/25600),(351/800),(1/2)⟩ ⟨(1979/6400),(15893/51200),(351/800),(1/2)⟩ ⟨(15893/51200),(7977/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0207 checked_Lemma22Part0208
def tree_Join0201 : Replay CertLeaf := .splitM tree_Lemma22Part0206 tree_Join0200
theorem checked_Join0201 : tree_Join0201.check rationalOk ⟨(1979/6400),(7977/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0206 tree_Join0200 ⟨(1979/6400),(7977/25600),(151/400),(1/2)⟩ ⟨(1979/6400),(7977/25600),(151/400),(351/800)⟩ ⟨(1979/6400),(7977/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0206 checked_Join0200
def tree_Join0202 : Replay CertLeaf := .splitT tree_Lemma22Part0210 tree_Lemma22Part0211
theorem checked_Join0202 : tree_Join0202.check rationalOk ⟨(7977/25600),(4019/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0210 tree_Lemma22Part0211 ⟨(7977/25600),(4019/12800),(351/800),(1/2)⟩ ⟨(7977/25600),(3203/10240),(351/800),(1/2)⟩ ⟨(3203/10240),(4019/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0210 checked_Lemma22Part0211
def tree_Join0203 : Replay CertLeaf := .splitM tree_Lemma22Part0209 tree_Join0202
theorem checked_Join0203 : tree_Join0203.check rationalOk ⟨(7977/25600),(4019/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0209 tree_Join0202 ⟨(7977/25600),(4019/12800),(151/400),(1/2)⟩ ⟨(7977/25600),(4019/12800),(151/400),(351/800)⟩ ⟨(7977/25600),(4019/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0209 checked_Join0202
def tree_Join0204 : Replay CertLeaf := .splitT tree_Join0201 tree_Join0203
theorem checked_Join0204 : tree_Join0204.check rationalOk ⟨(1979/6400),(4019/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0201 tree_Join0203 ⟨(1979/6400),(4019/12800),(151/400),(1/2)⟩ ⟨(1979/6400),(7977/25600),(151/400),(1/2)⟩ ⟨(7977/25600),(4019/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0201 checked_Join0203
def tree_Join0205 : Replay CertLeaf := .splitM tree_Lemma22Part0205 tree_Join0204
theorem checked_Join0205 : tree_Join0205.check rationalOk ⟨(1979/6400),(4019/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0205 tree_Join0204 ⟨(1979/6400),(4019/12800),(51/200),(1/2)⟩ ⟨(1979/6400),(4019/12800),(51/200),(151/400)⟩ ⟨(1979/6400),(4019/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0205 checked_Join0204
end Lemniscate22
#print axioms Lemniscate22.checked_Join0205
