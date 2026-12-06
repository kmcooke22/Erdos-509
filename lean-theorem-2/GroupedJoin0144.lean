import ReplayJoin
import Lemma22Part0143
import Lemma22Part0144
import Lemma22Part0145
import Lemma22Part0146
import Lemma22Part0147
import Lemma22Part0148
import Lemma22Part0149
import Lemma22Part0150

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0138 : Replay CertLeaf := .splitT tree_Lemma22Part0143 tree_Lemma22Part0144
theorem checked_Join0138 : tree_Join0138.check rationalOk ⟨(1449/5120),(3653/12800),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0143 tree_Lemma22Part0144 ⟨(1449/5120),(3653/12800),(151/400),(351/800)⟩ ⟨(1449/5120),(14551/51200),(151/400),(351/800)⟩ ⟨(14551/51200),(3653/12800),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0143 checked_Lemma22Part0144
def tree_Join0139 : Replay CertLeaf := .splitT tree_Lemma22Part0146 tree_Lemma22Part0147
theorem checked_Join0139 : tree_Join0139.check rationalOk ⟨(1449/5120),(14551/51200),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0146 tree_Lemma22Part0147 ⟨(1449/5120),(14551/51200),(751/1600),(1/2)⟩ ⟨(1449/5120),(29041/102400),(751/1600),(1/2)⟩ ⟨(29041/102400),(14551/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0146 checked_Lemma22Part0147
def tree_Join0140 : Replay CertLeaf := .splitM tree_Lemma22Part0145 tree_Join0139
theorem checked_Join0140 : tree_Join0140.check rationalOk ⟨(1449/5120),(14551/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0145 tree_Join0139 ⟨(1449/5120),(14551/51200),(351/800),(1/2)⟩ ⟨(1449/5120),(14551/51200),(351/800),(751/1600)⟩ ⟨(1449/5120),(14551/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0145 checked_Join0139
def tree_Join0141 : Replay CertLeaf := .splitT tree_Lemma22Part0149 tree_Lemma22Part0150
theorem checked_Join0141 : tree_Join0141.check rationalOk ⟨(14551/51200),(3653/12800),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0149 tree_Lemma22Part0150 ⟨(14551/51200),(3653/12800),(751/1600),(1/2)⟩ ⟨(14551/51200),(29163/102400),(751/1600),(1/2)⟩ ⟨(29163/102400),(3653/12800),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0149 checked_Lemma22Part0150
def tree_Join0142 : Replay CertLeaf := .splitM tree_Lemma22Part0148 tree_Join0141
theorem checked_Join0142 : tree_Join0142.check rationalOk ⟨(14551/51200),(3653/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0148 tree_Join0141 ⟨(14551/51200),(3653/12800),(351/800),(1/2)⟩ ⟨(14551/51200),(3653/12800),(351/800),(751/1600)⟩ ⟨(14551/51200),(3653/12800),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0148 checked_Join0141
def tree_Join0143 : Replay CertLeaf := .splitT tree_Join0140 tree_Join0142
theorem checked_Join0143 : tree_Join0143.check rationalOk ⟨(1449/5120),(3653/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0140 tree_Join0142 ⟨(1449/5120),(3653/12800),(351/800),(1/2)⟩ ⟨(1449/5120),(14551/51200),(351/800),(1/2)⟩ ⟨(14551/51200),(3653/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0140 checked_Join0142
def tree_Join0144 : Replay CertLeaf := .splitM tree_Join0138 tree_Join0143
theorem checked_Join0144 : tree_Join0144.check rationalOk ⟨(1449/5120),(3653/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0138 tree_Join0143 ⟨(1449/5120),(3653/12800),(151/400),(1/2)⟩ ⟨(1449/5120),(3653/12800),(151/400),(351/800)⟩ ⟨(1449/5120),(3653/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0138 checked_Join0143
end Lemniscate22
#print axioms Lemniscate22.checked_Join0144
