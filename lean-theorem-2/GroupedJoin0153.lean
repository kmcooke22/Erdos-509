import ReplayJoin
import Lemma22Part0153
import Lemma22Part0154
import Lemma22Part0155
import Lemma22Part0156
import Lemma22Part0157
import Lemma22Part0158
import Lemma22Part0159

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0148 : Replay CertLeaf := .splitT tree_Lemma22Part0153 tree_Lemma22Part0154
theorem checked_Join0148 : tree_Join0148.check rationalOk ⟨(3653/12800),(7367/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0153 tree_Lemma22Part0154 ⟨(3653/12800),(7367/25600),(151/400),(351/800)⟩ ⟨(3653/12800),(14673/51200),(151/400),(351/800)⟩ ⟨(14673/51200),(7367/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0153 checked_Lemma22Part0154
def tree_Join0149 : Replay CertLeaf := .splitT tree_Lemma22Part0156 tree_Lemma22Part0157
theorem checked_Join0149 : tree_Join0149.check rationalOk ⟨(3653/12800),(14673/51200),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0156 tree_Lemma22Part0157 ⟨(3653/12800),(14673/51200),(751/1600),(1/2)⟩ ⟨(3653/12800),(5857/20480),(751/1600),(1/2)⟩ ⟨(5857/20480),(14673/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0156 checked_Lemma22Part0157
def tree_Join0150 : Replay CertLeaf := .splitM tree_Lemma22Part0155 tree_Join0149
theorem checked_Join0150 : tree_Join0150.check rationalOk ⟨(3653/12800),(14673/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0155 tree_Join0149 ⟨(3653/12800),(14673/51200),(351/800),(1/2)⟩ ⟨(3653/12800),(14673/51200),(351/800),(751/1600)⟩ ⟨(3653/12800),(14673/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0155 checked_Join0149
def tree_Join0151 : Replay CertLeaf := .splitM tree_Lemma22Part0158 tree_Lemma22Part0159
theorem checked_Join0151 : tree_Join0151.check rationalOk ⟨(14673/51200),(7367/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0158 tree_Lemma22Part0159 ⟨(14673/51200),(7367/25600),(351/800),(1/2)⟩ ⟨(14673/51200),(7367/25600),(351/800),(751/1600)⟩ ⟨(14673/51200),(7367/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0158 checked_Lemma22Part0159
def tree_Join0152 : Replay CertLeaf := .splitT tree_Join0150 tree_Join0151
theorem checked_Join0152 : tree_Join0152.check rationalOk ⟨(3653/12800),(7367/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0150 tree_Join0151 ⟨(3653/12800),(7367/25600),(351/800),(1/2)⟩ ⟨(3653/12800),(14673/51200),(351/800),(1/2)⟩ ⟨(14673/51200),(7367/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0150 checked_Join0151
def tree_Join0153 : Replay CertLeaf := .splitM tree_Join0148 tree_Join0152
theorem checked_Join0153 : tree_Join0153.check rationalOk ⟨(3653/12800),(7367/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0148 tree_Join0152 ⟨(3653/12800),(7367/25600),(151/400),(1/2)⟩ ⟨(3653/12800),(7367/25600),(151/400),(351/800)⟩ ⟨(3653/12800),(7367/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0148 checked_Join0152
end Lemniscate22
#print axioms Lemniscate22.checked_Join0153
