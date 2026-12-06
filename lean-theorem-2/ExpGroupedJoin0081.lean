import GroupedJoin0081
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0082
import ExpLemma22Part0083
import ExpLemma22Part0084
import ExpLemma22Part0085
import ExpLemma22Part0086
import ExpLemma22Part0087

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0077 : tree_Join0077.check expOk ⟨(3409/12800),(6879/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0082 tree_Lemma22Part0083 ⟨(3409/12800),(6879/25600),(151/400),(351/800)⟩ ⟨(3409/12800),(13697/51200),(151/400),(351/800)⟩ ⟨(13697/51200),(6879/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0082 exp_checked_Lemma22Part0083

theorem exp_checked_Join0078 : tree_Join0078.check expOk ⟨(3409/12800),(13697/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0084 tree_Lemma22Part0085 ⟨(3409/12800),(13697/51200),(351/800),(1/2)⟩ ⟨(3409/12800),(13697/51200),(351/800),(751/1600)⟩ ⟨(3409/12800),(13697/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0084 exp_checked_Lemma22Part0085

theorem exp_checked_Join0079 : tree_Join0079.check expOk ⟨(13697/51200),(6879/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0086 tree_Lemma22Part0087 ⟨(13697/51200),(6879/25600),(351/800),(1/2)⟩ ⟨(13697/51200),(6879/25600),(351/800),(751/1600)⟩ ⟨(13697/51200),(6879/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0086 exp_checked_Lemma22Part0087

theorem exp_checked_Join0080 : tree_Join0080.check expOk ⟨(3409/12800),(6879/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0078 tree_Join0079 ⟨(3409/12800),(6879/25600),(351/800),(1/2)⟩ ⟨(3409/12800),(13697/51200),(351/800),(1/2)⟩ ⟨(13697/51200),(6879/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0078 exp_checked_Join0079

theorem exp_checked_Join0081 : tree_Join0081.check expOk ⟨(3409/12800),(6879/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0077 tree_Join0080 ⟨(3409/12800),(6879/25600),(151/400),(1/2)⟩ ⟨(3409/12800),(6879/25600),(151/400),(351/800)⟩ ⟨(3409/12800),(6879/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0077 exp_checked_Join0080

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0077
#print axioms Lemniscate22.exp_checked_Join0078
#print axioms Lemniscate22.exp_checked_Join0079
#print axioms Lemniscate22.exp_checked_Join0080
#print axioms Lemniscate22.exp_checked_Join0081
