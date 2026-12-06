import GroupedJoin0041
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0038
import ExpLemma22Part0039
import ExpLemma22Part0040
import ExpLemma22Part0041
import ExpLemma22Part0042
import ExpLemma22Part0043
import ExpLemma22Part0044
import ExpLemma22Part0045

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0035 : tree_Join0035.check expOk ⟨(633/2560),(1613/6400),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0038 tree_Lemma22Part0039 ⟨(633/2560),(1613/6400),(51/200),(151/400)⟩ ⟨(633/2560),(6391/25600),(51/200),(151/400)⟩ ⟨(6391/25600),(1613/6400),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0038 exp_checked_Lemma22Part0039

theorem exp_checked_Join0036 : tree_Join0036.check expOk ⟨(633/2560),(6391/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0041 tree_Lemma22Part0042 ⟨(633/2560),(6391/25600),(351/800),(1/2)⟩ ⟨(633/2560),(12721/51200),(351/800),(1/2)⟩ ⟨(12721/51200),(6391/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0041 exp_checked_Lemma22Part0042

theorem exp_checked_Join0037 : tree_Join0037.check expOk ⟨(633/2560),(6391/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0040 tree_Join0036 ⟨(633/2560),(6391/25600),(151/400),(1/2)⟩ ⟨(633/2560),(6391/25600),(151/400),(351/800)⟩ ⟨(633/2560),(6391/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0040 exp_checked_Join0036

theorem exp_checked_Join0038 : tree_Join0038.check expOk ⟨(6391/25600),(1613/6400),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0044 tree_Lemma22Part0045 ⟨(6391/25600),(1613/6400),(351/800),(1/2)⟩ ⟨(6391/25600),(12843/51200),(351/800),(1/2)⟩ ⟨(12843/51200),(1613/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0044 exp_checked_Lemma22Part0045

theorem exp_checked_Join0039 : tree_Join0039.check expOk ⟨(6391/25600),(1613/6400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0043 tree_Join0038 ⟨(6391/25600),(1613/6400),(151/400),(1/2)⟩ ⟨(6391/25600),(1613/6400),(151/400),(351/800)⟩ ⟨(6391/25600),(1613/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0043 exp_checked_Join0038

theorem exp_checked_Join0040 : tree_Join0040.check expOk ⟨(633/2560),(1613/6400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0037 tree_Join0039 ⟨(633/2560),(1613/6400),(151/400),(1/2)⟩ ⟨(633/2560),(6391/25600),(151/400),(1/2)⟩ ⟨(6391/25600),(1613/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0037 exp_checked_Join0039

theorem exp_checked_Join0041 : tree_Join0041.check expOk ⟨(633/2560),(1613/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0035 tree_Join0040 ⟨(633/2560),(1613/6400),(51/200),(1/2)⟩ ⟨(633/2560),(1613/6400),(51/200),(151/400)⟩ ⟨(633/2560),(1613/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0035 exp_checked_Join0040

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0035
#print axioms Lemniscate22.exp_checked_Join0036
#print axioms Lemniscate22.exp_checked_Join0037
#print axioms Lemniscate22.exp_checked_Join0038
#print axioms Lemniscate22.exp_checked_Join0039
#print axioms Lemniscate22.exp_checked_Join0040
#print axioms Lemniscate22.exp_checked_Join0041
