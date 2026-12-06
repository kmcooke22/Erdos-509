import ReplayJoin
import Lemma22Part0088
import Lemma22Part0089
import Lemma22Part0090
import Lemma22Part0091
import Lemma22Part0092
import Lemma22Part0093
import Lemma22Part0094

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0082 : Replay CertLeaf := .splitT tree_Lemma22Part0088 tree_Lemma22Part0089
theorem checked_Join0082 : tree_Join0082.check rationalOk ⟨(6879/25600),(347/1280),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0088 tree_Lemma22Part0089 ⟨(6879/25600),(347/1280),(151/400),(351/800)⟩ ⟨(6879/25600),(13819/51200),(151/400),(351/800)⟩ ⟨(13819/51200),(347/1280),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0088 checked_Lemma22Part0089
def tree_Join0083 : Replay CertLeaf := .splitM tree_Lemma22Part0090 tree_Lemma22Part0091
theorem checked_Join0083 : tree_Join0083.check rationalOk ⟨(6879/25600),(13819/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0090 tree_Lemma22Part0091 ⟨(6879/25600),(13819/51200),(351/800),(1/2)⟩ ⟨(6879/25600),(13819/51200),(351/800),(751/1600)⟩ ⟨(6879/25600),(13819/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0090 checked_Lemma22Part0091
def tree_Join0084 : Replay CertLeaf := .splitT tree_Lemma22Part0093 tree_Lemma22Part0094
theorem checked_Join0084 : tree_Join0084.check rationalOk ⟨(13819/51200),(347/1280),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0093 tree_Lemma22Part0094 ⟨(13819/51200),(347/1280),(751/1600),(1/2)⟩ ⟨(13819/51200),(27699/102400),(751/1600),(1/2)⟩ ⟨(27699/102400),(347/1280),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0093 checked_Lemma22Part0094
def tree_Join0085 : Replay CertLeaf := .splitM tree_Lemma22Part0092 tree_Join0084
theorem checked_Join0085 : tree_Join0085.check rationalOk ⟨(13819/51200),(347/1280),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0092 tree_Join0084 ⟨(13819/51200),(347/1280),(351/800),(1/2)⟩ ⟨(13819/51200),(347/1280),(351/800),(751/1600)⟩ ⟨(13819/51200),(347/1280),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0092 checked_Join0084
def tree_Join0086 : Replay CertLeaf := .splitT tree_Join0083 tree_Join0085
theorem checked_Join0086 : tree_Join0086.check rationalOk ⟨(6879/25600),(347/1280),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0083 tree_Join0085 ⟨(6879/25600),(347/1280),(351/800),(1/2)⟩ ⟨(6879/25600),(13819/51200),(351/800),(1/2)⟩ ⟨(13819/51200),(347/1280),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0083 checked_Join0085
def tree_Join0087 : Replay CertLeaf := .splitM tree_Join0082 tree_Join0086
theorem checked_Join0087 : tree_Join0087.check rationalOk ⟨(6879/25600),(347/1280),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0082 tree_Join0086 ⟨(6879/25600),(347/1280),(151/400),(1/2)⟩ ⟨(6879/25600),(347/1280),(151/400),(351/800)⟩ ⟨(6879/25600),(347/1280),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0082 checked_Join0086
end Lemniscate22
#print axioms Lemniscate22.checked_Join0087
