import GroupedJoin0106
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0106
import ExpLemma22Part0107
import ExpLemma22Part0108
import ExpLemma22Part0109
import ExpLemma22Part0110
import ExpLemma22Part0111
import ExpLemma22Part0112
import ExpLemma22Part0113

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0100 : tree_Join0100.check expOk ⟨(7001/25600),(3531/12800),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0106 tree_Lemma22Part0107 ⟨(7001/25600),(3531/12800),(151/400),(351/800)⟩ ⟨(7001/25600),(14063/51200),(151/400),(351/800)⟩ ⟨(14063/51200),(3531/12800),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0106 exp_checked_Lemma22Part0107

theorem exp_checked_Join0101 : tree_Join0101.check expOk ⟨(7001/25600),(14063/51200),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0109 tree_Lemma22Part0110 ⟨(7001/25600),(14063/51200),(751/1600),(1/2)⟩ ⟨(7001/25600),(5613/20480),(751/1600),(1/2)⟩ ⟨(5613/20480),(14063/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0109 exp_checked_Lemma22Part0110

theorem exp_checked_Join0102 : tree_Join0102.check expOk ⟨(7001/25600),(14063/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0108 tree_Join0101 ⟨(7001/25600),(14063/51200),(351/800),(1/2)⟩ ⟨(7001/25600),(14063/51200),(351/800),(751/1600)⟩ ⟨(7001/25600),(14063/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0108 exp_checked_Join0101

theorem exp_checked_Join0103 : tree_Join0103.check expOk ⟨(14063/51200),(3531/12800),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0112 tree_Lemma22Part0113 ⟨(14063/51200),(3531/12800),(751/1600),(1/2)⟩ ⟨(14063/51200),(28187/102400),(751/1600),(1/2)⟩ ⟨(28187/102400),(3531/12800),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0112 exp_checked_Lemma22Part0113

theorem exp_checked_Join0104 : tree_Join0104.check expOk ⟨(14063/51200),(3531/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0111 tree_Join0103 ⟨(14063/51200),(3531/12800),(351/800),(1/2)⟩ ⟨(14063/51200),(3531/12800),(351/800),(751/1600)⟩ ⟨(14063/51200),(3531/12800),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0111 exp_checked_Join0103

theorem exp_checked_Join0105 : tree_Join0105.check expOk ⟨(7001/25600),(3531/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0102 tree_Join0104 ⟨(7001/25600),(3531/12800),(351/800),(1/2)⟩ ⟨(7001/25600),(14063/51200),(351/800),(1/2)⟩ ⟨(14063/51200),(3531/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0102 exp_checked_Join0104

theorem exp_checked_Join0106 : tree_Join0106.check expOk ⟨(7001/25600),(3531/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0100 tree_Join0105 ⟨(7001/25600),(3531/12800),(151/400),(1/2)⟩ ⟨(7001/25600),(3531/12800),(151/400),(351/800)⟩ ⟨(7001/25600),(3531/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0100 exp_checked_Join0105

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0100
#print axioms Lemniscate22.exp_checked_Join0101
#print axioms Lemniscate22.exp_checked_Join0102
#print axioms Lemniscate22.exp_checked_Join0103
#print axioms Lemniscate22.exp_checked_Join0104
#print axioms Lemniscate22.exp_checked_Join0105
#print axioms Lemniscate22.exp_checked_Join0106
