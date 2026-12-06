import GroupedJoin0191
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0189
import ExpLemma22Part0190
import ExpLemma22Part0191
import ExpLemma22Part0192
import ExpLemma22Part0193
import ExpLemma22Part0194
import ExpLemma22Part0195
import ExpLemma22Part0196

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0185 : tree_Join0185.check expOk ⟨(959/3200),(7733/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0190 tree_Lemma22Part0191 ⟨(959/3200),(7733/25600),(151/400),(351/800)⟩ ⟨(959/3200),(3081/10240),(151/400),(351/800)⟩ ⟨(3081/10240),(7733/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0190 exp_checked_Lemma22Part0191

theorem exp_checked_Join0186 : tree_Join0186.check expOk ⟨(959/3200),(7733/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0192 tree_Lemma22Part0193 ⟨(959/3200),(7733/25600),(351/800),(1/2)⟩ ⟨(959/3200),(3081/10240),(351/800),(1/2)⟩ ⟨(3081/10240),(7733/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0192 exp_checked_Lemma22Part0193

theorem exp_checked_Join0187 : tree_Join0187.check expOk ⟨(959/3200),(7733/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0185 tree_Join0186 ⟨(959/3200),(7733/25600),(151/400),(1/2)⟩ ⟨(959/3200),(7733/25600),(151/400),(351/800)⟩ ⟨(959/3200),(7733/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0185 exp_checked_Join0186

theorem exp_checked_Join0188 : tree_Join0188.check expOk ⟨(7733/25600),(3897/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0195 tree_Lemma22Part0196 ⟨(7733/25600),(3897/12800),(351/800),(1/2)⟩ ⟨(7733/25600),(15527/51200),(351/800),(1/2)⟩ ⟨(15527/51200),(3897/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0195 exp_checked_Lemma22Part0196

theorem exp_checked_Join0189 : tree_Join0189.check expOk ⟨(7733/25600),(3897/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0194 tree_Join0188 ⟨(7733/25600),(3897/12800),(151/400),(1/2)⟩ ⟨(7733/25600),(3897/12800),(151/400),(351/800)⟩ ⟨(7733/25600),(3897/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0194 exp_checked_Join0188

theorem exp_checked_Join0190 : tree_Join0190.check expOk ⟨(959/3200),(3897/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0187 tree_Join0189 ⟨(959/3200),(3897/12800),(151/400),(1/2)⟩ ⟨(959/3200),(7733/25600),(151/400),(1/2)⟩ ⟨(7733/25600),(3897/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0187 exp_checked_Join0189

theorem exp_checked_Join0191 : tree_Join0191.check expOk ⟨(959/3200),(3897/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0189 tree_Join0190 ⟨(959/3200),(3897/12800),(51/200),(1/2)⟩ ⟨(959/3200),(3897/12800),(51/200),(151/400)⟩ ⟨(959/3200),(3897/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0189 exp_checked_Join0190

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0185
#print axioms Lemniscate22.exp_checked_Join0186
#print axioms Lemniscate22.exp_checked_Join0187
#print axioms Lemniscate22.exp_checked_Join0188
#print axioms Lemniscate22.exp_checked_Join0189
#print axioms Lemniscate22.exp_checked_Join0190
#print axioms Lemniscate22.exp_checked_Join0191
