import GroupedJoin0236
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0232
import ExpLemma22Part0233
import ExpLemma22Part0234
import ExpLemma22Part0235
import ExpLemma22Part0236
import ExpLemma22Part0237
import ExpLemma22Part0238
import ExpLemma22Part0239
import ExpLemma22Part0240

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0229 : tree_Join0229.check expOk ⟨(1081/3200),(877/2560),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0234 tree_Lemma22Part0235 ⟨(1081/3200),(877/2560),(151/400),(1/2)⟩ ⟨(1081/3200),(8709/25600),(151/400),(1/2)⟩ ⟨(8709/25600),(877/2560),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0234 exp_checked_Lemma22Part0235

theorem exp_checked_Join0230 : tree_Join0230.check expOk ⟨(1081/3200),(877/2560),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0233 tree_Join0229 ⟨(1081/3200),(877/2560),(51/200),(1/2)⟩ ⟨(1081/3200),(877/2560),(51/200),(151/400)⟩ ⟨(1081/3200),(877/2560),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0233 exp_checked_Join0229

theorem exp_checked_Join0231 : tree_Join0231.check expOk ⟨(877/2560),(2223/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0236 tree_Lemma22Part0237 ⟨(877/2560),(2223/6400),(51/200),(1/2)⟩ ⟨(877/2560),(2223/6400),(51/200),(151/400)⟩ ⟨(877/2560),(2223/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0236 exp_checked_Lemma22Part0237

theorem exp_checked_Join0232 : tree_Join0232.check expOk ⟨(1081/3200),(2223/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0230 tree_Join0231 ⟨(1081/3200),(2223/6400),(51/200),(1/2)⟩ ⟨(1081/3200),(877/2560),(51/200),(1/2)⟩ ⟨(877/2560),(2223/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0230 exp_checked_Join0231

theorem exp_checked_Join0233 : tree_Join0233.check expOk ⟨(1081/3200),(2223/6400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0232 tree_Join0232 ⟨(1081/3200),(2223/6400),(1/100),(1/2)⟩ ⟨(1081/3200),(2223/6400),(1/100),(51/200)⟩ ⟨(1081/3200),(2223/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0232 exp_checked_Join0232

theorem exp_checked_Join0234 : tree_Join0234.check expOk ⟨(2223/6400),(571/1600),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0239 tree_Lemma22Part0240 ⟨(2223/6400),(571/1600),(51/200),(1/2)⟩ ⟨(2223/6400),(4507/12800),(51/200),(1/2)⟩ ⟨(4507/12800),(571/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0239 exp_checked_Lemma22Part0240

theorem exp_checked_Join0235 : tree_Join0235.check expOk ⟨(2223/6400),(571/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0238 tree_Join0234 ⟨(2223/6400),(571/1600),(1/100),(1/2)⟩ ⟨(2223/6400),(571/1600),(1/100),(51/200)⟩ ⟨(2223/6400),(571/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0238 exp_checked_Join0234

theorem exp_checked_Join0236 : tree_Join0236.check expOk ⟨(1081/3200),(571/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0233 tree_Join0235 ⟨(1081/3200),(571/1600),(1/100),(1/2)⟩ ⟨(1081/3200),(2223/6400),(1/100),(1/2)⟩ ⟨(2223/6400),(571/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0233 exp_checked_Join0235

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0229
#print axioms Lemniscate22.exp_checked_Join0230
#print axioms Lemniscate22.exp_checked_Join0231
#print axioms Lemniscate22.exp_checked_Join0232
#print axioms Lemniscate22.exp_checked_Join0233
#print axioms Lemniscate22.exp_checked_Join0234
#print axioms Lemniscate22.exp_checked_Join0235
#print axioms Lemniscate22.exp_checked_Join0236
