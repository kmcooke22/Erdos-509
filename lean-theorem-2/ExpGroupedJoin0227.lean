import GroupedJoin0227
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0225
import ExpLemma22Part0226
import ExpLemma22Part0227
import ExpLemma22Part0228
import ExpLemma22Part0229
import ExpLemma22Part0230
import ExpLemma22Part0231

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0222 : tree_Join0222.check expOk ⟨(2101/6400),(4263/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0227 tree_Lemma22Part0228 ⟨(2101/6400),(4263/12800),(151/400),(1/2)⟩ ⟨(2101/6400),(1693/5120),(151/400),(1/2)⟩ ⟨(1693/5120),(4263/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0227 exp_checked_Lemma22Part0228

theorem exp_checked_Join0223 : tree_Join0223.check expOk ⟨(2101/6400),(4263/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0226 tree_Join0222 ⟨(2101/6400),(4263/12800),(51/200),(1/2)⟩ ⟨(2101/6400),(4263/12800),(51/200),(151/400)⟩ ⟨(2101/6400),(4263/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0226 exp_checked_Join0222

theorem exp_checked_Join0224 : tree_Join0224.check expOk ⟨(4263/12800),(1081/3200),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0230 tree_Lemma22Part0231 ⟨(4263/12800),(1081/3200),(151/400),(1/2)⟩ ⟨(4263/12800),(8587/25600),(151/400),(1/2)⟩ ⟨(8587/25600),(1081/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0230 exp_checked_Lemma22Part0231

theorem exp_checked_Join0225 : tree_Join0225.check expOk ⟨(4263/12800),(1081/3200),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0229 tree_Join0224 ⟨(4263/12800),(1081/3200),(51/200),(1/2)⟩ ⟨(4263/12800),(1081/3200),(51/200),(151/400)⟩ ⟨(4263/12800),(1081/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0229 exp_checked_Join0224

theorem exp_checked_Join0226 : tree_Join0226.check expOk ⟨(2101/6400),(1081/3200),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0223 tree_Join0225 ⟨(2101/6400),(1081/3200),(51/200),(1/2)⟩ ⟨(2101/6400),(4263/12800),(51/200),(1/2)⟩ ⟨(4263/12800),(1081/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0223 exp_checked_Join0225

theorem exp_checked_Join0227 : tree_Join0227.check expOk ⟨(2101/6400),(1081/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0225 tree_Join0226 ⟨(2101/6400),(1081/3200),(1/100),(1/2)⟩ ⟨(2101/6400),(1081/3200),(1/100),(51/200)⟩ ⟨(2101/6400),(1081/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0225 exp_checked_Join0226

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0222
#print axioms Lemniscate22.exp_checked_Join0223
#print axioms Lemniscate22.exp_checked_Join0224
#print axioms Lemniscate22.exp_checked_Join0225
#print axioms Lemniscate22.exp_checked_Join0226
#print axioms Lemniscate22.exp_checked_Join0227
