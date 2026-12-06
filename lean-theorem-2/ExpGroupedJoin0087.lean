import GroupedJoin0087
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0088
import ExpLemma22Part0089
import ExpLemma22Part0090
import ExpLemma22Part0091
import ExpLemma22Part0092
import ExpLemma22Part0093
import ExpLemma22Part0094

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0082 : tree_Join0082.check expOk ⟨(6879/25600),(347/1280),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0088 tree_Lemma22Part0089 ⟨(6879/25600),(347/1280),(151/400),(351/800)⟩ ⟨(6879/25600),(13819/51200),(151/400),(351/800)⟩ ⟨(13819/51200),(347/1280),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0088 exp_checked_Lemma22Part0089

theorem exp_checked_Join0083 : tree_Join0083.check expOk ⟨(6879/25600),(13819/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0090 tree_Lemma22Part0091 ⟨(6879/25600),(13819/51200),(351/800),(1/2)⟩ ⟨(6879/25600),(13819/51200),(351/800),(751/1600)⟩ ⟨(6879/25600),(13819/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0090 exp_checked_Lemma22Part0091

theorem exp_checked_Join0084 : tree_Join0084.check expOk ⟨(13819/51200),(347/1280),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0093 tree_Lemma22Part0094 ⟨(13819/51200),(347/1280),(751/1600),(1/2)⟩ ⟨(13819/51200),(27699/102400),(751/1600),(1/2)⟩ ⟨(27699/102400),(347/1280),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0093 exp_checked_Lemma22Part0094

theorem exp_checked_Join0085 : tree_Join0085.check expOk ⟨(13819/51200),(347/1280),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0092 tree_Join0084 ⟨(13819/51200),(347/1280),(351/800),(1/2)⟩ ⟨(13819/51200),(347/1280),(351/800),(751/1600)⟩ ⟨(13819/51200),(347/1280),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0092 exp_checked_Join0084

theorem exp_checked_Join0086 : tree_Join0086.check expOk ⟨(6879/25600),(347/1280),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0083 tree_Join0085 ⟨(6879/25600),(347/1280),(351/800),(1/2)⟩ ⟨(6879/25600),(13819/51200),(351/800),(1/2)⟩ ⟨(13819/51200),(347/1280),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0083 exp_checked_Join0085

theorem exp_checked_Join0087 : tree_Join0087.check expOk ⟨(6879/25600),(347/1280),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0082 tree_Join0086 ⟨(6879/25600),(347/1280),(151/400),(1/2)⟩ ⟨(6879/25600),(347/1280),(151/400),(351/800)⟩ ⟨(6879/25600),(347/1280),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0082 exp_checked_Join0086

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0082
#print axioms Lemniscate22.exp_checked_Join0083
#print axioms Lemniscate22.exp_checked_Join0084
#print axioms Lemniscate22.exp_checked_Join0085
#print axioms Lemniscate22.exp_checked_Join0086
#print axioms Lemniscate22.exp_checked_Join0087
