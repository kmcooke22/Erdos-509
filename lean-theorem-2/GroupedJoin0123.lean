import ReplayJoin
import Lemma22Part0124
import Lemma22Part0125
import Lemma22Part0126
import Lemma22Part0127
import Lemma22Part0128
import Lemma22Part0129
import Lemma22Part0130
import Lemma22Part0131

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0117 : Replay CertLeaf := .splitT tree_Lemma22Part0124 tree_Lemma22Part0125
theorem checked_Join0117 : tree_Join0117.check rationalOk ⟨(7123/25600),(449/1600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0124 tree_Lemma22Part0125 ⟨(7123/25600),(449/1600),(151/400),(351/800)⟩ ⟨(7123/25600),(14307/51200),(151/400),(351/800)⟩ ⟨(14307/51200),(449/1600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0124 checked_Lemma22Part0125
def tree_Join0118 : Replay CertLeaf := .splitT tree_Lemma22Part0127 tree_Lemma22Part0128
theorem checked_Join0118 : tree_Join0118.check rationalOk ⟨(7123/25600),(14307/51200),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0127 tree_Lemma22Part0128 ⟨(7123/25600),(14307/51200),(751/1600),(1/2)⟩ ⟨(7123/25600),(28553/102400),(751/1600),(1/2)⟩ ⟨(28553/102400),(14307/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0127 checked_Lemma22Part0128
def tree_Join0119 : Replay CertLeaf := .splitM tree_Lemma22Part0126 tree_Join0118
theorem checked_Join0119 : tree_Join0119.check rationalOk ⟨(7123/25600),(14307/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0126 tree_Join0118 ⟨(7123/25600),(14307/51200),(351/800),(1/2)⟩ ⟨(7123/25600),(14307/51200),(351/800),(751/1600)⟩ ⟨(7123/25600),(14307/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0126 checked_Join0118
def tree_Join0120 : Replay CertLeaf := .splitT tree_Lemma22Part0130 tree_Lemma22Part0131
theorem checked_Join0120 : tree_Join0120.check rationalOk ⟨(14307/51200),(449/1600),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0130 tree_Lemma22Part0131 ⟨(14307/51200),(449/1600),(751/1600),(1/2)⟩ ⟨(14307/51200),(1147/4096),(751/1600),(1/2)⟩ ⟨(1147/4096),(449/1600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0130 checked_Lemma22Part0131
def tree_Join0121 : Replay CertLeaf := .splitM tree_Lemma22Part0129 tree_Join0120
theorem checked_Join0121 : tree_Join0121.check rationalOk ⟨(14307/51200),(449/1600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0129 tree_Join0120 ⟨(14307/51200),(449/1600),(351/800),(1/2)⟩ ⟨(14307/51200),(449/1600),(351/800),(751/1600)⟩ ⟨(14307/51200),(449/1600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0129 checked_Join0120
def tree_Join0122 : Replay CertLeaf := .splitT tree_Join0119 tree_Join0121
theorem checked_Join0122 : tree_Join0122.check rationalOk ⟨(7123/25600),(449/1600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0119 tree_Join0121 ⟨(7123/25600),(449/1600),(351/800),(1/2)⟩ ⟨(7123/25600),(14307/51200),(351/800),(1/2)⟩ ⟨(14307/51200),(449/1600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0119 checked_Join0121
def tree_Join0123 : Replay CertLeaf := .splitM tree_Join0117 tree_Join0122
theorem checked_Join0123 : tree_Join0123.check rationalOk ⟨(7123/25600),(449/1600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0117 tree_Join0122 ⟨(7123/25600),(449/1600),(151/400),(1/2)⟩ ⟨(7123/25600),(449/1600),(151/400),(351/800)⟩ ⟨(7123/25600),(449/1600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0117 checked_Join0122
end Lemniscate22
#print axioms Lemniscate22.checked_Join0123
