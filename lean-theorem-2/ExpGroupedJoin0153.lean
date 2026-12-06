import GroupedJoin0153
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0153
import ExpLemma22Part0154
import ExpLemma22Part0155
import ExpLemma22Part0156
import ExpLemma22Part0157
import ExpLemma22Part0158
import ExpLemma22Part0159

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0148 : tree_Join0148.check expOk ⟨(3653/12800),(7367/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0153 tree_Lemma22Part0154 ⟨(3653/12800),(7367/25600),(151/400),(351/800)⟩ ⟨(3653/12800),(14673/51200),(151/400),(351/800)⟩ ⟨(14673/51200),(7367/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0153 exp_checked_Lemma22Part0154

theorem exp_checked_Join0149 : tree_Join0149.check expOk ⟨(3653/12800),(14673/51200),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0156 tree_Lemma22Part0157 ⟨(3653/12800),(14673/51200),(751/1600),(1/2)⟩ ⟨(3653/12800),(5857/20480),(751/1600),(1/2)⟩ ⟨(5857/20480),(14673/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0156 exp_checked_Lemma22Part0157

theorem exp_checked_Join0150 : tree_Join0150.check expOk ⟨(3653/12800),(14673/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0155 tree_Join0149 ⟨(3653/12800),(14673/51200),(351/800),(1/2)⟩ ⟨(3653/12800),(14673/51200),(351/800),(751/1600)⟩ ⟨(3653/12800),(14673/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0155 exp_checked_Join0149

theorem exp_checked_Join0151 : tree_Join0151.check expOk ⟨(14673/51200),(7367/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0158 tree_Lemma22Part0159 ⟨(14673/51200),(7367/25600),(351/800),(1/2)⟩ ⟨(14673/51200),(7367/25600),(351/800),(751/1600)⟩ ⟨(14673/51200),(7367/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0158 exp_checked_Lemma22Part0159

theorem exp_checked_Join0152 : tree_Join0152.check expOk ⟨(3653/12800),(7367/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0150 tree_Join0151 ⟨(3653/12800),(7367/25600),(351/800),(1/2)⟩ ⟨(3653/12800),(14673/51200),(351/800),(1/2)⟩ ⟨(14673/51200),(7367/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0150 exp_checked_Join0151

theorem exp_checked_Join0153 : tree_Join0153.check expOk ⟨(3653/12800),(7367/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0148 tree_Join0152 ⟨(3653/12800),(7367/25600),(151/400),(1/2)⟩ ⟨(3653/12800),(7367/25600),(151/400),(351/800)⟩ ⟨(3653/12800),(7367/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0148 exp_checked_Join0152

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0148
#print axioms Lemniscate22.exp_checked_Join0149
#print axioms Lemniscate22.exp_checked_Join0150
#print axioms Lemniscate22.exp_checked_Join0151
#print axioms Lemniscate22.exp_checked_Join0152
#print axioms Lemniscate22.exp_checked_Join0153
