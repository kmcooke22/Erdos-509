import GroupedJoin0000
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0000
import ExpLemma22Part0001

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0000 : tree_Join0000.check expOk ⟨(9/100),(133/800),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0000 tree_Lemma22Part0001 ⟨(9/100),(133/800),(1/100),(1/2)⟩ ⟨(9/100),(41/320),(1/100),(1/2)⟩ ⟨(41/320),(133/800),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0000 exp_checked_Lemma22Part0001

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0000
