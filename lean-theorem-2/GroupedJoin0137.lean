import ReplayJoin
import Lemma22Part0135
import Lemma22Part0136
import Lemma22Part0137
import Lemma22Part0138
import Lemma22Part0139
import Lemma22Part0140
import Lemma22Part0141
import Lemma22Part0142

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0131 : Replay CertLeaf := .splitT tree_Lemma22Part0135 tree_Lemma22Part0136
theorem checked_Join0131 : tree_Join0131.check rationalOk ⟨(449/1600),(1449/5120),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0135 tree_Lemma22Part0136 ⟨(449/1600),(1449/5120),(151/400),(351/800)⟩ ⟨(449/1600),(14429/51200),(151/400),(351/800)⟩ ⟨(14429/51200),(1449/5120),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0135 checked_Lemma22Part0136
def tree_Join0132 : Replay CertLeaf := .splitT tree_Lemma22Part0138 tree_Lemma22Part0139
theorem checked_Join0132 : tree_Join0132.check rationalOk ⟨(449/1600),(14429/51200),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0138 tree_Lemma22Part0139 ⟨(449/1600),(14429/51200),(751/1600),(1/2)⟩ ⟨(449/1600),(28797/102400),(751/1600),(1/2)⟩ ⟨(28797/102400),(14429/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0138 checked_Lemma22Part0139
def tree_Join0133 : Replay CertLeaf := .splitM tree_Lemma22Part0137 tree_Join0132
theorem checked_Join0133 : tree_Join0133.check rationalOk ⟨(449/1600),(14429/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0137 tree_Join0132 ⟨(449/1600),(14429/51200),(351/800),(1/2)⟩ ⟨(449/1600),(14429/51200),(351/800),(751/1600)⟩ ⟨(449/1600),(14429/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0137 checked_Join0132
def tree_Join0134 : Replay CertLeaf := .splitT tree_Lemma22Part0141 tree_Lemma22Part0142
theorem checked_Join0134 : tree_Join0134.check rationalOk ⟨(14429/51200),(1449/5120),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0141 tree_Lemma22Part0142 ⟨(14429/51200),(1449/5120),(751/1600),(1/2)⟩ ⟨(14429/51200),(28919/102400),(751/1600),(1/2)⟩ ⟨(28919/102400),(1449/5120),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0141 checked_Lemma22Part0142
def tree_Join0135 : Replay CertLeaf := .splitM tree_Lemma22Part0140 tree_Join0134
theorem checked_Join0135 : tree_Join0135.check rationalOk ⟨(14429/51200),(1449/5120),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0140 tree_Join0134 ⟨(14429/51200),(1449/5120),(351/800),(1/2)⟩ ⟨(14429/51200),(1449/5120),(351/800),(751/1600)⟩ ⟨(14429/51200),(1449/5120),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0140 checked_Join0134
def tree_Join0136 : Replay CertLeaf := .splitT tree_Join0133 tree_Join0135
theorem checked_Join0136 : tree_Join0136.check rationalOk ⟨(449/1600),(1449/5120),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0133 tree_Join0135 ⟨(449/1600),(1449/5120),(351/800),(1/2)⟩ ⟨(449/1600),(14429/51200),(351/800),(1/2)⟩ ⟨(14429/51200),(1449/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0133 checked_Join0135
def tree_Join0137 : Replay CertLeaf := .splitM tree_Join0131 tree_Join0136
theorem checked_Join0137 : tree_Join0137.check rationalOk ⟨(449/1600),(1449/5120),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0131 tree_Join0136 ⟨(449/1600),(1449/5120),(151/400),(1/2)⟩ ⟨(449/1600),(1449/5120),(151/400),(351/800)⟩ ⟨(449/1600),(1449/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0131 checked_Join0136
end Lemniscate22
#print axioms Lemniscate22.checked_Join0137
