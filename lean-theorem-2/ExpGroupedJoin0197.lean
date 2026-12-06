import GroupedJoin0197
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0197
import ExpLemma22Part0198
import ExpLemma22Part0199
import ExpLemma22Part0200
import ExpLemma22Part0201
import ExpLemma22Part0202
import ExpLemma22Part0203

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0192 : tree_Join0192.check expOk ⟨(3897/12800),(1571/5120),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0199 tree_Lemma22Part0200 ⟨(3897/12800),(1571/5120),(351/800),(1/2)⟩ ⟨(3897/12800),(15649/51200),(351/800),(1/2)⟩ ⟨(15649/51200),(1571/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0199 exp_checked_Lemma22Part0200

theorem exp_checked_Join0193 : tree_Join0193.check expOk ⟨(3897/12800),(1571/5120),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0198 tree_Join0192 ⟨(3897/12800),(1571/5120),(151/400),(1/2)⟩ ⟨(3897/12800),(1571/5120),(151/400),(351/800)⟩ ⟨(3897/12800),(1571/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0198 exp_checked_Join0192

theorem exp_checked_Join0194 : tree_Join0194.check expOk ⟨(1571/5120),(1979/6400),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0202 tree_Lemma22Part0203 ⟨(1571/5120),(1979/6400),(351/800),(1/2)⟩ ⟨(1571/5120),(15771/51200),(351/800),(1/2)⟩ ⟨(15771/51200),(1979/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0202 exp_checked_Lemma22Part0203

theorem exp_checked_Join0195 : tree_Join0195.check expOk ⟨(1571/5120),(1979/6400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0201 tree_Join0194 ⟨(1571/5120),(1979/6400),(151/400),(1/2)⟩ ⟨(1571/5120),(1979/6400),(151/400),(351/800)⟩ ⟨(1571/5120),(1979/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0201 exp_checked_Join0194

theorem exp_checked_Join0196 : tree_Join0196.check expOk ⟨(3897/12800),(1979/6400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0193 tree_Join0195 ⟨(3897/12800),(1979/6400),(151/400),(1/2)⟩ ⟨(3897/12800),(1571/5120),(151/400),(1/2)⟩ ⟨(1571/5120),(1979/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0193 exp_checked_Join0195

theorem exp_checked_Join0197 : tree_Join0197.check expOk ⟨(3897/12800),(1979/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0197 tree_Join0196 ⟨(3897/12800),(1979/6400),(51/200),(1/2)⟩ ⟨(3897/12800),(1979/6400),(51/200),(151/400)⟩ ⟨(3897/12800),(1979/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0197 exp_checked_Join0196

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0192
#print axioms Lemniscate22.exp_checked_Join0193
#print axioms Lemniscate22.exp_checked_Join0194
#print axioms Lemniscate22.exp_checked_Join0195
#print axioms Lemniscate22.exp_checked_Join0196
#print axioms Lemniscate22.exp_checked_Join0197
