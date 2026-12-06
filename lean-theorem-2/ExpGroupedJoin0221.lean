import GroupedJoin0221
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0218
import ExpLemma22Part0219
import ExpLemma22Part0220
import ExpLemma22Part0221
import ExpLemma22Part0222
import ExpLemma22Part0223
import ExpLemma22Part0224

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0216 : tree_Join0216.check expOk ⟨(51/160),(4141/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0220 tree_Lemma22Part0221 ⟨(51/160),(4141/12800),(151/400),(1/2)⟩ ⟨(51/160),(8221/25600),(151/400),(1/2)⟩ ⟨(8221/25600),(4141/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0220 exp_checked_Lemma22Part0221

theorem exp_checked_Join0217 : tree_Join0217.check expOk ⟨(51/160),(4141/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0219 tree_Join0216 ⟨(51/160),(4141/12800),(51/200),(1/2)⟩ ⟨(51/160),(4141/12800),(51/200),(151/400)⟩ ⟨(51/160),(4141/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0219 exp_checked_Join0216

theorem exp_checked_Join0218 : tree_Join0218.check expOk ⟨(4141/12800),(2101/6400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0223 tree_Lemma22Part0224 ⟨(4141/12800),(2101/6400),(151/400),(1/2)⟩ ⟨(4141/12800),(8343/25600),(151/400),(1/2)⟩ ⟨(8343/25600),(2101/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0223 exp_checked_Lemma22Part0224

theorem exp_checked_Join0219 : tree_Join0219.check expOk ⟨(4141/12800),(2101/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0222 tree_Join0218 ⟨(4141/12800),(2101/6400),(51/200),(1/2)⟩ ⟨(4141/12800),(2101/6400),(51/200),(151/400)⟩ ⟨(4141/12800),(2101/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0222 exp_checked_Join0218

theorem exp_checked_Join0220 : tree_Join0220.check expOk ⟨(51/160),(2101/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0217 tree_Join0219 ⟨(51/160),(2101/6400),(51/200),(1/2)⟩ ⟨(51/160),(4141/12800),(51/200),(1/2)⟩ ⟨(4141/12800),(2101/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0217 exp_checked_Join0219

theorem exp_checked_Join0221 : tree_Join0221.check expOk ⟨(51/160),(2101/6400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0218 tree_Join0220 ⟨(51/160),(2101/6400),(1/100),(1/2)⟩ ⟨(51/160),(2101/6400),(1/100),(51/200)⟩ ⟨(51/160),(2101/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0218 exp_checked_Join0220

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0216
#print axioms Lemniscate22.exp_checked_Join0217
#print axioms Lemniscate22.exp_checked_Join0218
#print axioms Lemniscate22.exp_checked_Join0219
#print axioms Lemniscate22.exp_checked_Join0220
#print axioms Lemniscate22.exp_checked_Join0221
