import GroupedJoin0163
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0167
import ExpLemma22Part0168

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0163 : tree_Join0163.check expOk ⟨(1857/6400),(151/512),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0167 tree_Lemma22Part0168 ⟨(1857/6400),(151/512),(51/200),(151/400)⟩ ⟨(1857/6400),(7489/25600),(51/200),(151/400)⟩ ⟨(7489/25600),(151/512),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0167 exp_checked_Lemma22Part0168

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0163
