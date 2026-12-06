import GroupedJoin0130
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0133
import ExpLemma22Part0134

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0130 : tree_Join0130.check expOk ⟨(449/1600),(3653/12800),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0133 tree_Lemma22Part0134 ⟨(449/1600),(3653/12800),(51/200),(151/400)⟩ ⟨(449/1600),(1449/5120),(51/200),(151/400)⟩ ⟨(1449/5120),(3653/12800),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0133 exp_checked_Lemma22Part0134

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0130
