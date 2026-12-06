import GroupedJoin0147
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0151
import ExpLemma22Part0152

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0147 : tree_Join0147.check expOk ⟨(3653/12800),(1857/6400),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0151 tree_Lemma22Part0152 ⟨(3653/12800),(1857/6400),(51/200),(151/400)⟩ ⟨(3653/12800),(7367/25600),(51/200),(151/400)⟩ ⟨(7367/25600),(1857/6400),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0151 exp_checked_Lemma22Part0152

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0147
