import GroupedJoin0257
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0258
import ExpLemma22Part0259
import ExpLemma22Part0260

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0256 : tree_Join0256.check expOk ⟨(219/400),(499/800),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0258 tree_Lemma22Part0259 ⟨(219/400),(499/800),(1/100),(1/2)⟩ ⟨(219/400),(937/1600),(1/100),(1/2)⟩ ⟨(937/1600),(499/800),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0258 exp_checked_Lemma22Part0259

theorem exp_checked_Join0257 : tree_Join0257.check expOk ⟨(219/400),(7/10),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0256 tree_Lemma22Part0260 ⟨(219/400),(7/10),(1/100),(1/2)⟩ ⟨(219/400),(499/800),(1/100),(1/2)⟩ ⟨(499/800),(7/10),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0256 exp_checked_Lemma22Part0260

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0256
#print axioms Lemniscate22.exp_checked_Join0257
