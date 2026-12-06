import GroupedJoin0061
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0057
import ExpLemma22Part0058
import ExpLemma22Part0059
import ExpLemma22Part0060
import ExpLemma22Part0061
import ExpLemma22Part0062
import ExpLemma22Part0063
import ExpLemma22Part0064
import ExpLemma22Part0065
import ExpLemma22Part0066

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0053 : tree_Join0053.check expOk ⟨(3287/12800),(837/3200),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0057 tree_Lemma22Part0058 ⟨(3287/12800),(837/3200),(51/200),(151/400)⟩ ⟨(3287/12800),(1327/5120),(51/200),(151/400)⟩ ⟨(1327/5120),(837/3200),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0057 exp_checked_Lemma22Part0058

theorem exp_checked_Join0054 : tree_Join0054.check expOk ⟨(3287/12800),(1327/5120),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0059 tree_Lemma22Part0060 ⟨(3287/12800),(1327/5120),(151/400),(351/800)⟩ ⟨(3287/12800),(13209/51200),(151/400),(351/800)⟩ ⟨(13209/51200),(1327/5120),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0059 exp_checked_Lemma22Part0060

theorem exp_checked_Join0055 : tree_Join0055.check expOk ⟨(3287/12800),(1327/5120),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0061 tree_Lemma22Part0062 ⟨(3287/12800),(1327/5120),(351/800),(1/2)⟩ ⟨(3287/12800),(13209/51200),(351/800),(1/2)⟩ ⟨(13209/51200),(1327/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0061 exp_checked_Lemma22Part0062

theorem exp_checked_Join0056 : tree_Join0056.check expOk ⟨(3287/12800),(1327/5120),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0054 tree_Join0055 ⟨(3287/12800),(1327/5120),(151/400),(1/2)⟩ ⟨(3287/12800),(1327/5120),(151/400),(351/800)⟩ ⟨(3287/12800),(1327/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0054 exp_checked_Join0055

theorem exp_checked_Join0057 : tree_Join0057.check expOk ⟨(1327/5120),(837/3200),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0063 tree_Lemma22Part0064 ⟨(1327/5120),(837/3200),(151/400),(351/800)⟩ ⟨(1327/5120),(13331/51200),(151/400),(351/800)⟩ ⟨(13331/51200),(837/3200),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0063 exp_checked_Lemma22Part0064

theorem exp_checked_Join0058 : tree_Join0058.check expOk ⟨(1327/5120),(837/3200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0065 tree_Lemma22Part0066 ⟨(1327/5120),(837/3200),(351/800),(1/2)⟩ ⟨(1327/5120),(13331/51200),(351/800),(1/2)⟩ ⟨(13331/51200),(837/3200),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0065 exp_checked_Lemma22Part0066

theorem exp_checked_Join0059 : tree_Join0059.check expOk ⟨(1327/5120),(837/3200),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0057 tree_Join0058 ⟨(1327/5120),(837/3200),(151/400),(1/2)⟩ ⟨(1327/5120),(837/3200),(151/400),(351/800)⟩ ⟨(1327/5120),(837/3200),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0057 exp_checked_Join0058

theorem exp_checked_Join0060 : tree_Join0060.check expOk ⟨(3287/12800),(837/3200),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0056 tree_Join0059 ⟨(3287/12800),(837/3200),(151/400),(1/2)⟩ ⟨(3287/12800),(1327/5120),(151/400),(1/2)⟩ ⟨(1327/5120),(837/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0056 exp_checked_Join0059

theorem exp_checked_Join0061 : tree_Join0061.check expOk ⟨(3287/12800),(837/3200),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0053 tree_Join0060 ⟨(3287/12800),(837/3200),(51/200),(1/2)⟩ ⟨(3287/12800),(837/3200),(51/200),(151/400)⟩ ⟨(3287/12800),(837/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0053 exp_checked_Join0060

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0053
#print axioms Lemniscate22.exp_checked_Join0054
#print axioms Lemniscate22.exp_checked_Join0055
#print axioms Lemniscate22.exp_checked_Join0056
#print axioms Lemniscate22.exp_checked_Join0057
#print axioms Lemniscate22.exp_checked_Join0058
#print axioms Lemniscate22.exp_checked_Join0059
#print axioms Lemniscate22.exp_checked_Join0060
#print axioms Lemniscate22.exp_checked_Join0061
