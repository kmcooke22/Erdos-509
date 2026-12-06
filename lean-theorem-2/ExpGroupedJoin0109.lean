import GroupedJoin0109
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0114
import ExpLemma22Part0115

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0109 : tree_Join0109.check expOk ⟨(3531/12800),(449/1600),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0114 tree_Lemma22Part0115 ⟨(3531/12800),(449/1600),(51/200),(151/400)⟩ ⟨(3531/12800),(7123/25600),(51/200),(151/400)⟩ ⟨(7123/25600),(449/1600),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0114 exp_checked_Lemma22Part0115

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0109
