import ReplayJoin
import Lemma22Part0197
import Lemma22Part0198
import Lemma22Part0199
import Lemma22Part0200
import Lemma22Part0201
import Lemma22Part0202
import Lemma22Part0203

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0192 : Replay CertLeaf := .splitT tree_Lemma22Part0199 tree_Lemma22Part0200
theorem checked_Join0192 : tree_Join0192.check rationalOk ⟨(3897/12800),(1571/5120),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0199 tree_Lemma22Part0200 ⟨(3897/12800),(1571/5120),(351/800),(1/2)⟩ ⟨(3897/12800),(15649/51200),(351/800),(1/2)⟩ ⟨(15649/51200),(1571/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0199 checked_Lemma22Part0200
def tree_Join0193 : Replay CertLeaf := .splitM tree_Lemma22Part0198 tree_Join0192
theorem checked_Join0193 : tree_Join0193.check rationalOk ⟨(3897/12800),(1571/5120),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0198 tree_Join0192 ⟨(3897/12800),(1571/5120),(151/400),(1/2)⟩ ⟨(3897/12800),(1571/5120),(151/400),(351/800)⟩ ⟨(3897/12800),(1571/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0198 checked_Join0192
def tree_Join0194 : Replay CertLeaf := .splitT tree_Lemma22Part0202 tree_Lemma22Part0203
theorem checked_Join0194 : tree_Join0194.check rationalOk ⟨(1571/5120),(1979/6400),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0202 tree_Lemma22Part0203 ⟨(1571/5120),(1979/6400),(351/800),(1/2)⟩ ⟨(1571/5120),(15771/51200),(351/800),(1/2)⟩ ⟨(15771/51200),(1979/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0202 checked_Lemma22Part0203
def tree_Join0195 : Replay CertLeaf := .splitM tree_Lemma22Part0201 tree_Join0194
theorem checked_Join0195 : tree_Join0195.check rationalOk ⟨(1571/5120),(1979/6400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0201 tree_Join0194 ⟨(1571/5120),(1979/6400),(151/400),(1/2)⟩ ⟨(1571/5120),(1979/6400),(151/400),(351/800)⟩ ⟨(1571/5120),(1979/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0201 checked_Join0194
def tree_Join0196 : Replay CertLeaf := .splitT tree_Join0193 tree_Join0195
theorem checked_Join0196 : tree_Join0196.check rationalOk ⟨(3897/12800),(1979/6400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0193 tree_Join0195 ⟨(3897/12800),(1979/6400),(151/400),(1/2)⟩ ⟨(3897/12800),(1571/5120),(151/400),(1/2)⟩ ⟨(1571/5120),(1979/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0193 checked_Join0195
def tree_Join0197 : Replay CertLeaf := .splitM tree_Lemma22Part0197 tree_Join0196
theorem checked_Join0197 : tree_Join0197.check rationalOk ⟨(3897/12800),(1979/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0197 tree_Join0196 ⟨(3897/12800),(1979/6400),(51/200),(1/2)⟩ ⟨(3897/12800),(1979/6400),(51/200),(151/400)⟩ ⟨(3897/12800),(1979/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0197 checked_Join0196
end Lemniscate22
#print axioms Lemniscate22.checked_Join0197
