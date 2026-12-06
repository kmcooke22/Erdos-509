import GroupedJoin0123
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0124
import ExpLemma22Part0125
import ExpLemma22Part0126
import ExpLemma22Part0127
import ExpLemma22Part0128
import ExpLemma22Part0129
import ExpLemma22Part0130
import ExpLemma22Part0131

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0117 : tree_Join0117.check expOk ⟨(7123/25600),(449/1600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0124 tree_Lemma22Part0125 ⟨(7123/25600),(449/1600),(151/400),(351/800)⟩ ⟨(7123/25600),(14307/51200),(151/400),(351/800)⟩ ⟨(14307/51200),(449/1600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0124 exp_checked_Lemma22Part0125

theorem exp_checked_Join0118 : tree_Join0118.check expOk ⟨(7123/25600),(14307/51200),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0127 tree_Lemma22Part0128 ⟨(7123/25600),(14307/51200),(751/1600),(1/2)⟩ ⟨(7123/25600),(28553/102400),(751/1600),(1/2)⟩ ⟨(28553/102400),(14307/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0127 exp_checked_Lemma22Part0128

theorem exp_checked_Join0119 : tree_Join0119.check expOk ⟨(7123/25600),(14307/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0126 tree_Join0118 ⟨(7123/25600),(14307/51200),(351/800),(1/2)⟩ ⟨(7123/25600),(14307/51200),(351/800),(751/1600)⟩ ⟨(7123/25600),(14307/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0126 exp_checked_Join0118

theorem exp_checked_Join0120 : tree_Join0120.check expOk ⟨(14307/51200),(449/1600),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0130 tree_Lemma22Part0131 ⟨(14307/51200),(449/1600),(751/1600),(1/2)⟩ ⟨(14307/51200),(1147/4096),(751/1600),(1/2)⟩ ⟨(1147/4096),(449/1600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0130 exp_checked_Lemma22Part0131

theorem exp_checked_Join0121 : tree_Join0121.check expOk ⟨(14307/51200),(449/1600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0129 tree_Join0120 ⟨(14307/51200),(449/1600),(351/800),(1/2)⟩ ⟨(14307/51200),(449/1600),(351/800),(751/1600)⟩ ⟨(14307/51200),(449/1600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0129 exp_checked_Join0120

theorem exp_checked_Join0122 : tree_Join0122.check expOk ⟨(7123/25600),(449/1600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0119 tree_Join0121 ⟨(7123/25600),(449/1600),(351/800),(1/2)⟩ ⟨(7123/25600),(14307/51200),(351/800),(1/2)⟩ ⟨(14307/51200),(449/1600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0119 exp_checked_Join0121

theorem exp_checked_Join0123 : tree_Join0123.check expOk ⟨(7123/25600),(449/1600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0117 tree_Join0122 ⟨(7123/25600),(449/1600),(151/400),(1/2)⟩ ⟨(7123/25600),(449/1600),(151/400),(351/800)⟩ ⟨(7123/25600),(449/1600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0117 exp_checked_Join0122

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0117
#print axioms Lemniscate22.exp_checked_Join0118
#print axioms Lemniscate22.exp_checked_Join0119
#print axioms Lemniscate22.exp_checked_Join0120
#print axioms Lemniscate22.exp_checked_Join0121
#print axioms Lemniscate22.exp_checked_Join0122
#print axioms Lemniscate22.exp_checked_Join0123
