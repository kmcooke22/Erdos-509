import ReplayJoin
import Lemma22Part0098
import Lemma22Part0099
import Lemma22Part0100
import Lemma22Part0101
import Lemma22Part0102
import Lemma22Part0103
import Lemma22Part0104
import Lemma22Part0105

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0093 : Replay CertLeaf := .splitT tree_Lemma22Part0098 tree_Lemma22Part0099
theorem checked_Join0093 : tree_Join0093.check rationalOk ⟨(347/1280),(7001/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0098 tree_Lemma22Part0099 ⟨(347/1280),(7001/25600),(151/400),(351/800)⟩ ⟨(347/1280),(13941/51200),(151/400),(351/800)⟩ ⟨(13941/51200),(7001/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0098 checked_Lemma22Part0099
def tree_Join0094 : Replay CertLeaf := .splitT tree_Lemma22Part0101 tree_Lemma22Part0102
theorem checked_Join0094 : tree_Join0094.check rationalOk ⟨(347/1280),(13941/51200),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0101 tree_Lemma22Part0102 ⟨(347/1280),(13941/51200),(751/1600),(1/2)⟩ ⟨(347/1280),(27821/102400),(751/1600),(1/2)⟩ ⟨(27821/102400),(13941/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0101 checked_Lemma22Part0102
def tree_Join0095 : Replay CertLeaf := .splitM tree_Lemma22Part0100 tree_Join0094
theorem checked_Join0095 : tree_Join0095.check rationalOk ⟨(347/1280),(13941/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0100 tree_Join0094 ⟨(347/1280),(13941/51200),(351/800),(1/2)⟩ ⟨(347/1280),(13941/51200),(351/800),(751/1600)⟩ ⟨(347/1280),(13941/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0100 checked_Join0094
def tree_Join0096 : Replay CertLeaf := .splitT tree_Lemma22Part0104 tree_Lemma22Part0105
theorem checked_Join0096 : tree_Join0096.check rationalOk ⟨(13941/51200),(7001/25600),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0104 tree_Lemma22Part0105 ⟨(13941/51200),(7001/25600),(751/1600),(1/2)⟩ ⟨(13941/51200),(27943/102400),(751/1600),(1/2)⟩ ⟨(27943/102400),(7001/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0104 checked_Lemma22Part0105
def tree_Join0097 : Replay CertLeaf := .splitM tree_Lemma22Part0103 tree_Join0096
theorem checked_Join0097 : tree_Join0097.check rationalOk ⟨(13941/51200),(7001/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0103 tree_Join0096 ⟨(13941/51200),(7001/25600),(351/800),(1/2)⟩ ⟨(13941/51200),(7001/25600),(351/800),(751/1600)⟩ ⟨(13941/51200),(7001/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0103 checked_Join0096
def tree_Join0098 : Replay CertLeaf := .splitT tree_Join0095 tree_Join0097
theorem checked_Join0098 : tree_Join0098.check rationalOk ⟨(347/1280),(7001/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0095 tree_Join0097 ⟨(347/1280),(7001/25600),(351/800),(1/2)⟩ ⟨(347/1280),(13941/51200),(351/800),(1/2)⟩ ⟨(13941/51200),(7001/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0095 checked_Join0097
def tree_Join0099 : Replay CertLeaf := .splitM tree_Join0093 tree_Join0098
theorem checked_Join0099 : tree_Join0099.check rationalOk ⟨(347/1280),(7001/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0093 tree_Join0098 ⟨(347/1280),(7001/25600),(151/400),(1/2)⟩ ⟨(347/1280),(7001/25600),(151/400),(351/800)⟩ ⟨(347/1280),(7001/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0093 checked_Join0098
end Lemniscate22
#print axioms Lemniscate22.checked_Join0099
