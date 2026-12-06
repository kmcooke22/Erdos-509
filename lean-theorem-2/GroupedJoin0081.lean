import ReplayJoin
import Lemma22Part0082
import Lemma22Part0083
import Lemma22Part0084
import Lemma22Part0085
import Lemma22Part0086
import Lemma22Part0087

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0077 : Replay CertLeaf := .splitT tree_Lemma22Part0082 tree_Lemma22Part0083
theorem checked_Join0077 : tree_Join0077.check rationalOk ⟨(3409/12800),(6879/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0082 tree_Lemma22Part0083 ⟨(3409/12800),(6879/25600),(151/400),(351/800)⟩ ⟨(3409/12800),(13697/51200),(151/400),(351/800)⟩ ⟨(13697/51200),(6879/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0082 checked_Lemma22Part0083
def tree_Join0078 : Replay CertLeaf := .splitM tree_Lemma22Part0084 tree_Lemma22Part0085
theorem checked_Join0078 : tree_Join0078.check rationalOk ⟨(3409/12800),(13697/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0084 tree_Lemma22Part0085 ⟨(3409/12800),(13697/51200),(351/800),(1/2)⟩ ⟨(3409/12800),(13697/51200),(351/800),(751/1600)⟩ ⟨(3409/12800),(13697/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0084 checked_Lemma22Part0085
def tree_Join0079 : Replay CertLeaf := .splitM tree_Lemma22Part0086 tree_Lemma22Part0087
theorem checked_Join0079 : tree_Join0079.check rationalOk ⟨(13697/51200),(6879/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0086 tree_Lemma22Part0087 ⟨(13697/51200),(6879/25600),(351/800),(1/2)⟩ ⟨(13697/51200),(6879/25600),(351/800),(751/1600)⟩ ⟨(13697/51200),(6879/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0086 checked_Lemma22Part0087
def tree_Join0080 : Replay CertLeaf := .splitT tree_Join0078 tree_Join0079
theorem checked_Join0080 : tree_Join0080.check rationalOk ⟨(3409/12800),(6879/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0078 tree_Join0079 ⟨(3409/12800),(6879/25600),(351/800),(1/2)⟩ ⟨(3409/12800),(13697/51200),(351/800),(1/2)⟩ ⟨(13697/51200),(6879/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0078 checked_Join0079
def tree_Join0081 : Replay CertLeaf := .splitM tree_Join0077 tree_Join0080
theorem checked_Join0081 : tree_Join0081.check rationalOk ⟨(3409/12800),(6879/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0077 tree_Join0080 ⟨(3409/12800),(6879/25600),(151/400),(1/2)⟩ ⟨(3409/12800),(6879/25600),(151/400),(351/800)⟩ ⟨(3409/12800),(6879/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0077 checked_Join0080
end Lemniscate22
#print axioms Lemniscate22.checked_Join0081
