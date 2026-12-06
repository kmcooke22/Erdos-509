import GroupedJoin0074
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0070
import ExpLemma22Part0071
import ExpLemma22Part0072
import ExpLemma22Part0073
import ExpLemma22Part0074
import ExpLemma22Part0075
import ExpLemma22Part0076
import ExpLemma22Part0077
import ExpLemma22Part0078
import ExpLemma22Part0079

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0066 : tree_Join0066.check expOk ⟨(837/3200),(6757/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0070 tree_Lemma22Part0071 ⟨(837/3200),(6757/25600),(151/400),(351/800)⟩ ⟨(837/3200),(13453/51200),(151/400),(351/800)⟩ ⟨(13453/51200),(6757/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0070 exp_checked_Lemma22Part0071

theorem exp_checked_Join0067 : tree_Join0067.check expOk ⟨(837/3200),(6757/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0072 tree_Lemma22Part0073 ⟨(837/3200),(6757/25600),(351/800),(1/2)⟩ ⟨(837/3200),(13453/51200),(351/800),(1/2)⟩ ⟨(13453/51200),(6757/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0072 exp_checked_Lemma22Part0073

theorem exp_checked_Join0068 : tree_Join0068.check expOk ⟨(837/3200),(6757/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0066 tree_Join0067 ⟨(837/3200),(6757/25600),(151/400),(1/2)⟩ ⟨(837/3200),(6757/25600),(151/400),(351/800)⟩ ⟨(837/3200),(6757/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0066 exp_checked_Join0067

theorem exp_checked_Join0069 : tree_Join0069.check expOk ⟨(6757/25600),(3409/12800),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0074 tree_Lemma22Part0075 ⟨(6757/25600),(3409/12800),(151/400),(351/800)⟩ ⟨(6757/25600),(543/2048),(151/400),(351/800)⟩ ⟨(543/2048),(3409/12800),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0074 exp_checked_Lemma22Part0075

theorem exp_checked_Join0070 : tree_Join0070.check expOk ⟨(6757/25600),(543/2048),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0076 tree_Lemma22Part0077 ⟨(6757/25600),(543/2048),(351/800),(1/2)⟩ ⟨(6757/25600),(543/2048),(351/800),(751/1600)⟩ ⟨(6757/25600),(543/2048),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0076 exp_checked_Lemma22Part0077

theorem exp_checked_Join0071 : tree_Join0071.check expOk ⟨(543/2048),(3409/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0078 tree_Lemma22Part0079 ⟨(543/2048),(3409/12800),(351/800),(1/2)⟩ ⟨(543/2048),(3409/12800),(351/800),(751/1600)⟩ ⟨(543/2048),(3409/12800),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0078 exp_checked_Lemma22Part0079

theorem exp_checked_Join0072 : tree_Join0072.check expOk ⟨(6757/25600),(3409/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0070 tree_Join0071 ⟨(6757/25600),(3409/12800),(351/800),(1/2)⟩ ⟨(6757/25600),(543/2048),(351/800),(1/2)⟩ ⟨(543/2048),(3409/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0070 exp_checked_Join0071

theorem exp_checked_Join0073 : tree_Join0073.check expOk ⟨(6757/25600),(3409/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0069 tree_Join0072 ⟨(6757/25600),(3409/12800),(151/400),(1/2)⟩ ⟨(6757/25600),(3409/12800),(151/400),(351/800)⟩ ⟨(6757/25600),(3409/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0069 exp_checked_Join0072

theorem exp_checked_Join0074 : tree_Join0074.check expOk ⟨(837/3200),(3409/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0068 tree_Join0073 ⟨(837/3200),(3409/12800),(151/400),(1/2)⟩ ⟨(837/3200),(6757/25600),(151/400),(1/2)⟩ ⟨(6757/25600),(3409/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0068 exp_checked_Join0073

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0066
#print axioms Lemniscate22.exp_checked_Join0067
#print axioms Lemniscate22.exp_checked_Join0068
#print axioms Lemniscate22.exp_checked_Join0069
#print axioms Lemniscate22.exp_checked_Join0070
#print axioms Lemniscate22.exp_checked_Join0071
#print axioms Lemniscate22.exp_checked_Join0072
#print axioms Lemniscate22.exp_checked_Join0073
#print axioms Lemniscate22.exp_checked_Join0074
