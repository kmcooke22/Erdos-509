import GroupedJoin0052
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0047
import ExpLemma22Part0048
import ExpLemma22Part0049
import ExpLemma22Part0050
import ExpLemma22Part0051
import ExpLemma22Part0052
import ExpLemma22Part0053
import ExpLemma22Part0054
import ExpLemma22Part0055
import ExpLemma22Part0056

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0044 : tree_Join0044.check expOk ⟨(1613/6400),(3287/12800),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0047 tree_Lemma22Part0048 ⟨(1613/6400),(3287/12800),(51/200),(151/400)⟩ ⟨(1613/6400),(6513/25600),(51/200),(151/400)⟩ ⟨(6513/25600),(3287/12800),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0047 exp_checked_Lemma22Part0048

theorem exp_checked_Join0045 : tree_Join0045.check expOk ⟨(1613/6400),(6513/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0049 tree_Lemma22Part0050 ⟨(1613/6400),(6513/25600),(151/400),(351/800)⟩ ⟨(1613/6400),(2593/10240),(151/400),(351/800)⟩ ⟨(2593/10240),(6513/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0049 exp_checked_Lemma22Part0050

theorem exp_checked_Join0046 : tree_Join0046.check expOk ⟨(1613/6400),(6513/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0051 tree_Lemma22Part0052 ⟨(1613/6400),(6513/25600),(351/800),(1/2)⟩ ⟨(1613/6400),(2593/10240),(351/800),(1/2)⟩ ⟨(2593/10240),(6513/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0051 exp_checked_Lemma22Part0052

theorem exp_checked_Join0047 : tree_Join0047.check expOk ⟨(1613/6400),(6513/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0045 tree_Join0046 ⟨(1613/6400),(6513/25600),(151/400),(1/2)⟩ ⟨(1613/6400),(6513/25600),(151/400),(351/800)⟩ ⟨(1613/6400),(6513/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0045 exp_checked_Join0046

theorem exp_checked_Join0048 : tree_Join0048.check expOk ⟨(6513/25600),(3287/12800),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0053 tree_Lemma22Part0054 ⟨(6513/25600),(3287/12800),(151/400),(351/800)⟩ ⟨(6513/25600),(13087/51200),(151/400),(351/800)⟩ ⟨(13087/51200),(3287/12800),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0053 exp_checked_Lemma22Part0054

theorem exp_checked_Join0049 : tree_Join0049.check expOk ⟨(6513/25600),(3287/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0055 tree_Lemma22Part0056 ⟨(6513/25600),(3287/12800),(351/800),(1/2)⟩ ⟨(6513/25600),(13087/51200),(351/800),(1/2)⟩ ⟨(13087/51200),(3287/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0055 exp_checked_Lemma22Part0056

theorem exp_checked_Join0050 : tree_Join0050.check expOk ⟨(6513/25600),(3287/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0048 tree_Join0049 ⟨(6513/25600),(3287/12800),(151/400),(1/2)⟩ ⟨(6513/25600),(3287/12800),(151/400),(351/800)⟩ ⟨(6513/25600),(3287/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0048 exp_checked_Join0049

theorem exp_checked_Join0051 : tree_Join0051.check expOk ⟨(1613/6400),(3287/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0047 tree_Join0050 ⟨(1613/6400),(3287/12800),(151/400),(1/2)⟩ ⟨(1613/6400),(6513/25600),(151/400),(1/2)⟩ ⟨(6513/25600),(3287/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0047 exp_checked_Join0050

theorem exp_checked_Join0052 : tree_Join0052.check expOk ⟨(1613/6400),(3287/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0044 tree_Join0051 ⟨(1613/6400),(3287/12800),(51/200),(1/2)⟩ ⟨(1613/6400),(3287/12800),(51/200),(151/400)⟩ ⟨(1613/6400),(3287/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0044 exp_checked_Join0051

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0044
#print axioms Lemniscate22.exp_checked_Join0045
#print axioms Lemniscate22.exp_checked_Join0046
#print axioms Lemniscate22.exp_checked_Join0047
#print axioms Lemniscate22.exp_checked_Join0048
#print axioms Lemniscate22.exp_checked_Join0049
#print axioms Lemniscate22.exp_checked_Join0050
#print axioms Lemniscate22.exp_checked_Join0051
#print axioms Lemniscate22.exp_checked_Join0052
