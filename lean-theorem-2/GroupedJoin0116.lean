import ReplayJoin
import Lemma22Part0116
import Lemma22Part0117
import Lemma22Part0118
import Lemma22Part0119
import Lemma22Part0120
import Lemma22Part0121
import Lemma22Part0122
import Lemma22Part0123

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0110 : Replay CertLeaf := .splitT tree_Lemma22Part0116 tree_Lemma22Part0117
theorem checked_Join0110 : tree_Join0110.check rationalOk ⟨(3531/12800),(7123/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0116 tree_Lemma22Part0117 ⟨(3531/12800),(7123/25600),(151/400),(351/800)⟩ ⟨(3531/12800),(2837/10240),(151/400),(351/800)⟩ ⟨(2837/10240),(7123/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0116 checked_Lemma22Part0117
def tree_Join0111 : Replay CertLeaf := .splitT tree_Lemma22Part0119 tree_Lemma22Part0120
theorem checked_Join0111 : tree_Join0111.check rationalOk ⟨(3531/12800),(2837/10240),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0119 tree_Lemma22Part0120 ⟨(3531/12800),(2837/10240),(751/1600),(1/2)⟩ ⟨(3531/12800),(28309/102400),(751/1600),(1/2)⟩ ⟨(28309/102400),(2837/10240),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0119 checked_Lemma22Part0120
def tree_Join0112 : Replay CertLeaf := .splitM tree_Lemma22Part0118 tree_Join0111
theorem checked_Join0112 : tree_Join0112.check rationalOk ⟨(3531/12800),(2837/10240),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0118 tree_Join0111 ⟨(3531/12800),(2837/10240),(351/800),(1/2)⟩ ⟨(3531/12800),(2837/10240),(351/800),(751/1600)⟩ ⟨(3531/12800),(2837/10240),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0118 checked_Join0111
def tree_Join0113 : Replay CertLeaf := .splitT tree_Lemma22Part0122 tree_Lemma22Part0123
theorem checked_Join0113 : tree_Join0113.check rationalOk ⟨(2837/10240),(7123/25600),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0122 tree_Lemma22Part0123 ⟨(2837/10240),(7123/25600),(751/1600),(1/2)⟩ ⟨(2837/10240),(28431/102400),(751/1600),(1/2)⟩ ⟨(28431/102400),(7123/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0122 checked_Lemma22Part0123
def tree_Join0114 : Replay CertLeaf := .splitM tree_Lemma22Part0121 tree_Join0113
theorem checked_Join0114 : tree_Join0114.check rationalOk ⟨(2837/10240),(7123/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0121 tree_Join0113 ⟨(2837/10240),(7123/25600),(351/800),(1/2)⟩ ⟨(2837/10240),(7123/25600),(351/800),(751/1600)⟩ ⟨(2837/10240),(7123/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0121 checked_Join0113
def tree_Join0115 : Replay CertLeaf := .splitT tree_Join0112 tree_Join0114
theorem checked_Join0115 : tree_Join0115.check rationalOk ⟨(3531/12800),(7123/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0112 tree_Join0114 ⟨(3531/12800),(7123/25600),(351/800),(1/2)⟩ ⟨(3531/12800),(2837/10240),(351/800),(1/2)⟩ ⟨(2837/10240),(7123/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0112 checked_Join0114
def tree_Join0116 : Replay CertLeaf := .splitM tree_Join0110 tree_Join0115
theorem checked_Join0116 : tree_Join0116.check rationalOk ⟨(3531/12800),(7123/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0110 tree_Join0115 ⟨(3531/12800),(7123/25600),(151/400),(1/2)⟩ ⟨(3531/12800),(7123/25600),(151/400),(351/800)⟩ ⟨(3531/12800),(7123/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0110 checked_Join0115
end Lemniscate22
#print axioms Lemniscate22.checked_Join0116
