import GroupedJoin0210
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0212
import ExpLemma22Part0213
import ExpLemma22Part0214
import ExpLemma22Part0215
import ExpLemma22Part0216
import ExpLemma22Part0217

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0206 : tree_Join0206.check expOk ⟨(4019/12800),(8099/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0214 tree_Lemma22Part0215 ⟨(4019/12800),(8099/25600),(351/800),(1/2)⟩ ⟨(4019/12800),(16137/51200),(351/800),(1/2)⟩ ⟨(16137/51200),(8099/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0214 exp_checked_Lemma22Part0215

theorem exp_checked_Join0207 : tree_Join0207.check expOk ⟨(4019/12800),(8099/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0213 tree_Join0206 ⟨(4019/12800),(8099/25600),(151/400),(1/2)⟩ ⟨(4019/12800),(8099/25600),(151/400),(351/800)⟩ ⟨(4019/12800),(8099/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0213 exp_checked_Join0206

theorem exp_checked_Join0208 : tree_Join0208.check expOk ⟨(8099/25600),(51/160),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0216 tree_Lemma22Part0217 ⟨(8099/25600),(51/160),(151/400),(1/2)⟩ ⟨(8099/25600),(51/160),(151/400),(351/800)⟩ ⟨(8099/25600),(51/160),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0216 exp_checked_Lemma22Part0217

theorem exp_checked_Join0209 : tree_Join0209.check expOk ⟨(4019/12800),(51/160),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0207 tree_Join0208 ⟨(4019/12800),(51/160),(151/400),(1/2)⟩ ⟨(4019/12800),(8099/25600),(151/400),(1/2)⟩ ⟨(8099/25600),(51/160),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0207 exp_checked_Join0208

theorem exp_checked_Join0210 : tree_Join0210.check expOk ⟨(4019/12800),(51/160),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0212 tree_Join0209 ⟨(4019/12800),(51/160),(51/200),(1/2)⟩ ⟨(4019/12800),(51/160),(51/200),(151/400)⟩ ⟨(4019/12800),(51/160),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0212 exp_checked_Join0209

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0206
#print axioms Lemniscate22.exp_checked_Join0207
#print axioms Lemniscate22.exp_checked_Join0208
#print axioms Lemniscate22.exp_checked_Join0209
#print axioms Lemniscate22.exp_checked_Join0210
