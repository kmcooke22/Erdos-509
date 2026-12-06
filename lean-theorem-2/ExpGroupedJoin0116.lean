import GroupedJoin0116
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0116
import ExpLemma22Part0117
import ExpLemma22Part0118
import ExpLemma22Part0119
import ExpLemma22Part0120
import ExpLemma22Part0121
import ExpLemma22Part0122
import ExpLemma22Part0123

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0110 : tree_Join0110.check expOk ⟨(3531/12800),(7123/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0116 tree_Lemma22Part0117 ⟨(3531/12800),(7123/25600),(151/400),(351/800)⟩ ⟨(3531/12800),(2837/10240),(151/400),(351/800)⟩ ⟨(2837/10240),(7123/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0116 exp_checked_Lemma22Part0117

theorem exp_checked_Join0111 : tree_Join0111.check expOk ⟨(3531/12800),(2837/10240),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0119 tree_Lemma22Part0120 ⟨(3531/12800),(2837/10240),(751/1600),(1/2)⟩ ⟨(3531/12800),(28309/102400),(751/1600),(1/2)⟩ ⟨(28309/102400),(2837/10240),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0119 exp_checked_Lemma22Part0120

theorem exp_checked_Join0112 : tree_Join0112.check expOk ⟨(3531/12800),(2837/10240),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0118 tree_Join0111 ⟨(3531/12800),(2837/10240),(351/800),(1/2)⟩ ⟨(3531/12800),(2837/10240),(351/800),(751/1600)⟩ ⟨(3531/12800),(2837/10240),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0118 exp_checked_Join0111

theorem exp_checked_Join0113 : tree_Join0113.check expOk ⟨(2837/10240),(7123/25600),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0122 tree_Lemma22Part0123 ⟨(2837/10240),(7123/25600),(751/1600),(1/2)⟩ ⟨(2837/10240),(28431/102400),(751/1600),(1/2)⟩ ⟨(28431/102400),(7123/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0122 exp_checked_Lemma22Part0123

theorem exp_checked_Join0114 : tree_Join0114.check expOk ⟨(2837/10240),(7123/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0121 tree_Join0113 ⟨(2837/10240),(7123/25600),(351/800),(1/2)⟩ ⟨(2837/10240),(7123/25600),(351/800),(751/1600)⟩ ⟨(2837/10240),(7123/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0121 exp_checked_Join0113

theorem exp_checked_Join0115 : tree_Join0115.check expOk ⟨(3531/12800),(7123/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0112 tree_Join0114 ⟨(3531/12800),(7123/25600),(351/800),(1/2)⟩ ⟨(3531/12800),(2837/10240),(351/800),(1/2)⟩ ⟨(2837/10240),(7123/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0112 exp_checked_Join0114

theorem exp_checked_Join0116 : tree_Join0116.check expOk ⟨(3531/12800),(7123/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0110 tree_Join0115 ⟨(3531/12800),(7123/25600),(151/400),(1/2)⟩ ⟨(3531/12800),(7123/25600),(151/400),(351/800)⟩ ⟨(3531/12800),(7123/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0110 exp_checked_Join0115

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0110
#print axioms Lemniscate22.exp_checked_Join0111
#print axioms Lemniscate22.exp_checked_Join0112
#print axioms Lemniscate22.exp_checked_Join0113
#print axioms Lemniscate22.exp_checked_Join0114
#print axioms Lemniscate22.exp_checked_Join0115
#print axioms Lemniscate22.exp_checked_Join0116
