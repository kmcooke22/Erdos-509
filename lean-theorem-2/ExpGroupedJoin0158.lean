import GroupedJoin0158
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0160
import ExpLemma22Part0161
import ExpLemma22Part0162
import ExpLemma22Part0163
import ExpLemma22Part0164
import ExpLemma22Part0165

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0154 : tree_Join0154.check expOk ⟨(7367/25600),(1857/6400),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0160 tree_Lemma22Part0161 ⟨(7367/25600),(1857/6400),(151/400),(351/800)⟩ ⟨(7367/25600),(2959/10240),(151/400),(351/800)⟩ ⟨(2959/10240),(1857/6400),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0160 exp_checked_Lemma22Part0161

theorem exp_checked_Join0155 : tree_Join0155.check expOk ⟨(7367/25600),(2959/10240),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0162 tree_Lemma22Part0163 ⟨(7367/25600),(2959/10240),(351/800),(1/2)⟩ ⟨(7367/25600),(2959/10240),(351/800),(751/1600)⟩ ⟨(7367/25600),(2959/10240),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0162 exp_checked_Lemma22Part0163

theorem exp_checked_Join0156 : tree_Join0156.check expOk ⟨(2959/10240),(1857/6400),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0164 tree_Lemma22Part0165 ⟨(2959/10240),(1857/6400),(351/800),(1/2)⟩ ⟨(2959/10240),(1857/6400),(351/800),(751/1600)⟩ ⟨(2959/10240),(1857/6400),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0164 exp_checked_Lemma22Part0165

theorem exp_checked_Join0157 : tree_Join0157.check expOk ⟨(7367/25600),(1857/6400),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0155 tree_Join0156 ⟨(7367/25600),(1857/6400),(351/800),(1/2)⟩ ⟨(7367/25600),(2959/10240),(351/800),(1/2)⟩ ⟨(2959/10240),(1857/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0155 exp_checked_Join0156

theorem exp_checked_Join0158 : tree_Join0158.check expOk ⟨(7367/25600),(1857/6400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0154 tree_Join0157 ⟨(7367/25600),(1857/6400),(151/400),(1/2)⟩ ⟨(7367/25600),(1857/6400),(151/400),(351/800)⟩ ⟨(7367/25600),(1857/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0154 exp_checked_Join0157

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0154
#print axioms Lemniscate22.exp_checked_Join0155
#print axioms Lemniscate22.exp_checked_Join0156
#print axioms Lemniscate22.exp_checked_Join0157
#print axioms Lemniscate22.exp_checked_Join0158
