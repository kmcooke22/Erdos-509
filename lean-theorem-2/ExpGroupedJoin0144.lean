import GroupedJoin0144
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0143
import ExpLemma22Part0144
import ExpLemma22Part0145
import ExpLemma22Part0146
import ExpLemma22Part0147
import ExpLemma22Part0148
import ExpLemma22Part0149
import ExpLemma22Part0150

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0138 : tree_Join0138.check expOk ⟨(1449/5120),(3653/12800),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0143 tree_Lemma22Part0144 ⟨(1449/5120),(3653/12800),(151/400),(351/800)⟩ ⟨(1449/5120),(14551/51200),(151/400),(351/800)⟩ ⟨(14551/51200),(3653/12800),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0143 exp_checked_Lemma22Part0144

theorem exp_checked_Join0139 : tree_Join0139.check expOk ⟨(1449/5120),(14551/51200),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0146 tree_Lemma22Part0147 ⟨(1449/5120),(14551/51200),(751/1600),(1/2)⟩ ⟨(1449/5120),(29041/102400),(751/1600),(1/2)⟩ ⟨(29041/102400),(14551/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0146 exp_checked_Lemma22Part0147

theorem exp_checked_Join0140 : tree_Join0140.check expOk ⟨(1449/5120),(14551/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0145 tree_Join0139 ⟨(1449/5120),(14551/51200),(351/800),(1/2)⟩ ⟨(1449/5120),(14551/51200),(351/800),(751/1600)⟩ ⟨(1449/5120),(14551/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0145 exp_checked_Join0139

theorem exp_checked_Join0141 : tree_Join0141.check expOk ⟨(14551/51200),(3653/12800),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0149 tree_Lemma22Part0150 ⟨(14551/51200),(3653/12800),(751/1600),(1/2)⟩ ⟨(14551/51200),(29163/102400),(751/1600),(1/2)⟩ ⟨(29163/102400),(3653/12800),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0149 exp_checked_Lemma22Part0150

theorem exp_checked_Join0142 : tree_Join0142.check expOk ⟨(14551/51200),(3653/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0148 tree_Join0141 ⟨(14551/51200),(3653/12800),(351/800),(1/2)⟩ ⟨(14551/51200),(3653/12800),(351/800),(751/1600)⟩ ⟨(14551/51200),(3653/12800),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0148 exp_checked_Join0141

theorem exp_checked_Join0143 : tree_Join0143.check expOk ⟨(1449/5120),(3653/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0140 tree_Join0142 ⟨(1449/5120),(3653/12800),(351/800),(1/2)⟩ ⟨(1449/5120),(14551/51200),(351/800),(1/2)⟩ ⟨(14551/51200),(3653/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0140 exp_checked_Join0142

theorem exp_checked_Join0144 : tree_Join0144.check expOk ⟨(1449/5120),(3653/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0138 tree_Join0143 ⟨(1449/5120),(3653/12800),(151/400),(1/2)⟩ ⟨(1449/5120),(3653/12800),(151/400),(351/800)⟩ ⟨(1449/5120),(3653/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0138 exp_checked_Join0143

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0138
#print axioms Lemniscate22.exp_checked_Join0139
#print axioms Lemniscate22.exp_checked_Join0140
#print axioms Lemniscate22.exp_checked_Join0141
#print axioms Lemniscate22.exp_checked_Join0142
#print axioms Lemniscate22.exp_checked_Join0143
#print axioms Lemniscate22.exp_checked_Join0144
