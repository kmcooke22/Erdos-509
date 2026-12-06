import GroupedJoin0076
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0080
import ExpLemma22Part0081

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0076 : tree_Join0076.check expOk ⟨(3409/12800),(347/1280),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0080 tree_Lemma22Part0081 ⟨(3409/12800),(347/1280),(51/200),(151/400)⟩ ⟨(3409/12800),(6879/25600),(51/200),(151/400)⟩ ⟨(6879/25600),(347/1280),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0080 exp_checked_Lemma22Part0081

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0076
