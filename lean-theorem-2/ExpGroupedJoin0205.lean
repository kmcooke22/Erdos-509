import GroupedJoin0205
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0205
import ExpLemma22Part0206
import ExpLemma22Part0207
import ExpLemma22Part0208
import ExpLemma22Part0209
import ExpLemma22Part0210
import ExpLemma22Part0211

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0200 : tree_Join0200.check expOk ⟨(1979/6400),(7977/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0207 tree_Lemma22Part0208 ⟨(1979/6400),(7977/25600),(351/800),(1/2)⟩ ⟨(1979/6400),(15893/51200),(351/800),(1/2)⟩ ⟨(15893/51200),(7977/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0207 exp_checked_Lemma22Part0208

theorem exp_checked_Join0201 : tree_Join0201.check expOk ⟨(1979/6400),(7977/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0206 tree_Join0200 ⟨(1979/6400),(7977/25600),(151/400),(1/2)⟩ ⟨(1979/6400),(7977/25600),(151/400),(351/800)⟩ ⟨(1979/6400),(7977/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0206 exp_checked_Join0200

theorem exp_checked_Join0202 : tree_Join0202.check expOk ⟨(7977/25600),(4019/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0210 tree_Lemma22Part0211 ⟨(7977/25600),(4019/12800),(351/800),(1/2)⟩ ⟨(7977/25600),(3203/10240),(351/800),(1/2)⟩ ⟨(3203/10240),(4019/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0210 exp_checked_Lemma22Part0211

theorem exp_checked_Join0203 : tree_Join0203.check expOk ⟨(7977/25600),(4019/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0209 tree_Join0202 ⟨(7977/25600),(4019/12800),(151/400),(1/2)⟩ ⟨(7977/25600),(4019/12800),(151/400),(351/800)⟩ ⟨(7977/25600),(4019/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0209 exp_checked_Join0202

theorem exp_checked_Join0204 : tree_Join0204.check expOk ⟨(1979/6400),(4019/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0201 tree_Join0203 ⟨(1979/6400),(4019/12800),(151/400),(1/2)⟩ ⟨(1979/6400),(7977/25600),(151/400),(1/2)⟩ ⟨(7977/25600),(4019/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0201 exp_checked_Join0203

theorem exp_checked_Join0205 : tree_Join0205.check expOk ⟨(1979/6400),(4019/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0205 tree_Join0204 ⟨(1979/6400),(4019/12800),(51/200),(1/2)⟩ ⟨(1979/6400),(4019/12800),(51/200),(151/400)⟩ ⟨(1979/6400),(4019/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0205 exp_checked_Join0204

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0200
#print axioms Lemniscate22.exp_checked_Join0201
#print axioms Lemniscate22.exp_checked_Join0202
#print axioms Lemniscate22.exp_checked_Join0203
#print axioms Lemniscate22.exp_checked_Join0204
#print axioms Lemniscate22.exp_checked_Join0205
