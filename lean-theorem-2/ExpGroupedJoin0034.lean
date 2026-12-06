import GroupedJoin0034
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0031
import ExpLemma22Part0032
import ExpLemma22Part0033
import ExpLemma22Part0034
import ExpLemma22Part0035
import ExpLemma22Part0036
import ExpLemma22Part0037

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0029 : tree_Join0029.check expOk ⟨(97/400),(633/2560),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0031 tree_Lemma22Part0032 ⟨(97/400),(633/2560),(51/200),(151/400)⟩ ⟨(97/400),(6269/25600),(51/200),(151/400)⟩ ⟨(6269/25600),(633/2560),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0031 exp_checked_Lemma22Part0032

theorem exp_checked_Join0030 : tree_Join0030.check expOk ⟨(97/400),(6269/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0033 tree_Lemma22Part0034 ⟨(97/400),(6269/25600),(151/400),(1/2)⟩ ⟨(97/400),(6269/25600),(151/400),(351/800)⟩ ⟨(97/400),(6269/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0033 exp_checked_Lemma22Part0034

theorem exp_checked_Join0031 : tree_Join0031.check expOk ⟨(6269/25600),(633/2560),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0036 tree_Lemma22Part0037 ⟨(6269/25600),(633/2560),(351/800),(1/2)⟩ ⟨(6269/25600),(12599/51200),(351/800),(1/2)⟩ ⟨(12599/51200),(633/2560),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0036 exp_checked_Lemma22Part0037

theorem exp_checked_Join0032 : tree_Join0032.check expOk ⟨(6269/25600),(633/2560),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0035 tree_Join0031 ⟨(6269/25600),(633/2560),(151/400),(1/2)⟩ ⟨(6269/25600),(633/2560),(151/400),(351/800)⟩ ⟨(6269/25600),(633/2560),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0035 exp_checked_Join0031

theorem exp_checked_Join0033 : tree_Join0033.check expOk ⟨(97/400),(633/2560),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0030 tree_Join0032 ⟨(97/400),(633/2560),(151/400),(1/2)⟩ ⟨(97/400),(6269/25600),(151/400),(1/2)⟩ ⟨(6269/25600),(633/2560),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0030 exp_checked_Join0032

theorem exp_checked_Join0034 : tree_Join0034.check expOk ⟨(97/400),(633/2560),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0029 tree_Join0033 ⟨(97/400),(633/2560),(51/200),(1/2)⟩ ⟨(97/400),(633/2560),(51/200),(151/400)⟩ ⟨(97/400),(633/2560),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0029 exp_checked_Join0033

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0029
#print axioms Lemniscate22.exp_checked_Join0030
#print axioms Lemniscate22.exp_checked_Join0031
#print axioms Lemniscate22.exp_checked_Join0032
#print axioms Lemniscate22.exp_checked_Join0033
#print axioms Lemniscate22.exp_checked_Join0034
