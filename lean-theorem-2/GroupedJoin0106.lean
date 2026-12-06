import ReplayJoin
import Lemma22Part0106
import Lemma22Part0107
import Lemma22Part0108
import Lemma22Part0109
import Lemma22Part0110
import Lemma22Part0111
import Lemma22Part0112
import Lemma22Part0113

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0100 : Replay CertLeaf := .splitT tree_Lemma22Part0106 tree_Lemma22Part0107
theorem checked_Join0100 : tree_Join0100.check rationalOk ⟨(7001/25600),(3531/12800),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0106 tree_Lemma22Part0107 ⟨(7001/25600),(3531/12800),(151/400),(351/800)⟩ ⟨(7001/25600),(14063/51200),(151/400),(351/800)⟩ ⟨(14063/51200),(3531/12800),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0106 checked_Lemma22Part0107
def tree_Join0101 : Replay CertLeaf := .splitT tree_Lemma22Part0109 tree_Lemma22Part0110
theorem checked_Join0101 : tree_Join0101.check rationalOk ⟨(7001/25600),(14063/51200),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0109 tree_Lemma22Part0110 ⟨(7001/25600),(14063/51200),(751/1600),(1/2)⟩ ⟨(7001/25600),(5613/20480),(751/1600),(1/2)⟩ ⟨(5613/20480),(14063/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0109 checked_Lemma22Part0110
def tree_Join0102 : Replay CertLeaf := .splitM tree_Lemma22Part0108 tree_Join0101
theorem checked_Join0102 : tree_Join0102.check rationalOk ⟨(7001/25600),(14063/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0108 tree_Join0101 ⟨(7001/25600),(14063/51200),(351/800),(1/2)⟩ ⟨(7001/25600),(14063/51200),(351/800),(751/1600)⟩ ⟨(7001/25600),(14063/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0108 checked_Join0101
def tree_Join0103 : Replay CertLeaf := .splitT tree_Lemma22Part0112 tree_Lemma22Part0113
theorem checked_Join0103 : tree_Join0103.check rationalOk ⟨(14063/51200),(3531/12800),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0112 tree_Lemma22Part0113 ⟨(14063/51200),(3531/12800),(751/1600),(1/2)⟩ ⟨(14063/51200),(28187/102400),(751/1600),(1/2)⟩ ⟨(28187/102400),(3531/12800),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0112 checked_Lemma22Part0113
def tree_Join0104 : Replay CertLeaf := .splitM tree_Lemma22Part0111 tree_Join0103
theorem checked_Join0104 : tree_Join0104.check rationalOk ⟨(14063/51200),(3531/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0111 tree_Join0103 ⟨(14063/51200),(3531/12800),(351/800),(1/2)⟩ ⟨(14063/51200),(3531/12800),(351/800),(751/1600)⟩ ⟨(14063/51200),(3531/12800),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0111 checked_Join0103
def tree_Join0105 : Replay CertLeaf := .splitT tree_Join0102 tree_Join0104
theorem checked_Join0105 : tree_Join0105.check rationalOk ⟨(7001/25600),(3531/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0102 tree_Join0104 ⟨(7001/25600),(3531/12800),(351/800),(1/2)⟩ ⟨(7001/25600),(14063/51200),(351/800),(1/2)⟩ ⟨(14063/51200),(3531/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0102 checked_Join0104
def tree_Join0106 : Replay CertLeaf := .splitM tree_Join0100 tree_Join0105
theorem checked_Join0106 : tree_Join0106.check rationalOk ⟨(7001/25600),(3531/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0100 tree_Join0105 ⟨(7001/25600),(3531/12800),(151/400),(1/2)⟩ ⟨(7001/25600),(3531/12800),(151/400),(351/800)⟩ ⟨(7001/25600),(3531/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0100 checked_Join0105
end Lemniscate22
#print axioms Lemniscate22.checked_Join0106
