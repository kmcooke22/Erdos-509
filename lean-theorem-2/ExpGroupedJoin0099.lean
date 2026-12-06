import GroupedJoin0099
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0098
import ExpLemma22Part0099
import ExpLemma22Part0100
import ExpLemma22Part0101
import ExpLemma22Part0102
import ExpLemma22Part0103
import ExpLemma22Part0104
import ExpLemma22Part0105

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0093 : tree_Join0093.check expOk ⟨(347/1280),(7001/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0098 tree_Lemma22Part0099 ⟨(347/1280),(7001/25600),(151/400),(351/800)⟩ ⟨(347/1280),(13941/51200),(151/400),(351/800)⟩ ⟨(13941/51200),(7001/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0098 exp_checked_Lemma22Part0099

theorem exp_checked_Join0094 : tree_Join0094.check expOk ⟨(347/1280),(13941/51200),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0101 tree_Lemma22Part0102 ⟨(347/1280),(13941/51200),(751/1600),(1/2)⟩ ⟨(347/1280),(27821/102400),(751/1600),(1/2)⟩ ⟨(27821/102400),(13941/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0101 exp_checked_Lemma22Part0102

theorem exp_checked_Join0095 : tree_Join0095.check expOk ⟨(347/1280),(13941/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0100 tree_Join0094 ⟨(347/1280),(13941/51200),(351/800),(1/2)⟩ ⟨(347/1280),(13941/51200),(351/800),(751/1600)⟩ ⟨(347/1280),(13941/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0100 exp_checked_Join0094

theorem exp_checked_Join0096 : tree_Join0096.check expOk ⟨(13941/51200),(7001/25600),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0104 tree_Lemma22Part0105 ⟨(13941/51200),(7001/25600),(751/1600),(1/2)⟩ ⟨(13941/51200),(27943/102400),(751/1600),(1/2)⟩ ⟨(27943/102400),(7001/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0104 exp_checked_Lemma22Part0105

theorem exp_checked_Join0097 : tree_Join0097.check expOk ⟨(13941/51200),(7001/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0103 tree_Join0096 ⟨(13941/51200),(7001/25600),(351/800),(1/2)⟩ ⟨(13941/51200),(7001/25600),(351/800),(751/1600)⟩ ⟨(13941/51200),(7001/25600),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0103 exp_checked_Join0096

theorem exp_checked_Join0098 : tree_Join0098.check expOk ⟨(347/1280),(7001/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0095 tree_Join0097 ⟨(347/1280),(7001/25600),(351/800),(1/2)⟩ ⟨(347/1280),(13941/51200),(351/800),(1/2)⟩ ⟨(13941/51200),(7001/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0095 exp_checked_Join0097

theorem exp_checked_Join0099 : tree_Join0099.check expOk ⟨(347/1280),(7001/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0093 tree_Join0098 ⟨(347/1280),(7001/25600),(151/400),(1/2)⟩ ⟨(347/1280),(7001/25600),(151/400),(351/800)⟩ ⟨(347/1280),(7001/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0093 exp_checked_Join0098

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0093
#print axioms Lemniscate22.exp_checked_Join0094
#print axioms Lemniscate22.exp_checked_Join0095
#print axioms Lemniscate22.exp_checked_Join0096
#print axioms Lemniscate22.exp_checked_Join0097
#print axioms Lemniscate22.exp_checked_Join0098
#print axioms Lemniscate22.exp_checked_Join0099
