import GroupedJoin0171
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0169
import ExpLemma22Part0170
import ExpLemma22Part0171
import ExpLemma22Part0172
import ExpLemma22Part0173
import ExpLemma22Part0174
import ExpLemma22Part0175
import ExpLemma22Part0176
import ExpLemma22Part0177

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0164 : tree_Join0164.check expOk ⟨(1857/6400),(7489/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0169 tree_Lemma22Part0170 ⟨(1857/6400),(7489/25600),(151/400),(351/800)⟩ ⟨(1857/6400),(14917/51200),(151/400),(351/800)⟩ ⟨(14917/51200),(7489/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0169 exp_checked_Lemma22Part0170

theorem exp_checked_Join0165 : tree_Join0165.check expOk ⟨(1857/6400),(14917/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0171 tree_Lemma22Part0172 ⟨(1857/6400),(14917/51200),(351/800),(1/2)⟩ ⟨(1857/6400),(14917/51200),(351/800),(751/1600)⟩ ⟨(1857/6400),(14917/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0171 exp_checked_Lemma22Part0172

theorem exp_checked_Join0166 : tree_Join0166.check expOk ⟨(1857/6400),(7489/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0165 tree_Lemma22Part0173 ⟨(1857/6400),(7489/25600),(351/800),(1/2)⟩ ⟨(1857/6400),(14917/51200),(351/800),(1/2)⟩ ⟨(14917/51200),(7489/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0165 exp_checked_Lemma22Part0173

theorem exp_checked_Join0167 : tree_Join0167.check expOk ⟨(1857/6400),(7489/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0164 tree_Join0166 ⟨(1857/6400),(7489/25600),(151/400),(1/2)⟩ ⟨(1857/6400),(7489/25600),(151/400),(351/800)⟩ ⟨(1857/6400),(7489/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0164 exp_checked_Join0166

theorem exp_checked_Join0168 : tree_Join0168.check expOk ⟨(7489/25600),(151/512),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0174 tree_Lemma22Part0175 ⟨(7489/25600),(151/512),(151/400),(351/800)⟩ ⟨(7489/25600),(15039/51200),(151/400),(351/800)⟩ ⟨(15039/51200),(151/512),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0174 exp_checked_Lemma22Part0175

theorem exp_checked_Join0169 : tree_Join0169.check expOk ⟨(7489/25600),(151/512),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0176 tree_Lemma22Part0177 ⟨(7489/25600),(151/512),(351/800),(1/2)⟩ ⟨(7489/25600),(15039/51200),(351/800),(1/2)⟩ ⟨(15039/51200),(151/512),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0176 exp_checked_Lemma22Part0177

theorem exp_checked_Join0170 : tree_Join0170.check expOk ⟨(7489/25600),(151/512),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0168 tree_Join0169 ⟨(7489/25600),(151/512),(151/400),(1/2)⟩ ⟨(7489/25600),(151/512),(151/400),(351/800)⟩ ⟨(7489/25600),(151/512),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0168 exp_checked_Join0169

theorem exp_checked_Join0171 : tree_Join0171.check expOk ⟨(1857/6400),(151/512),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0167 tree_Join0170 ⟨(1857/6400),(151/512),(151/400),(1/2)⟩ ⟨(1857/6400),(7489/25600),(151/400),(1/2)⟩ ⟨(7489/25600),(151/512),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0167 exp_checked_Join0170

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0164
#print axioms Lemniscate22.exp_checked_Join0165
#print axioms Lemniscate22.exp_checked_Join0166
#print axioms Lemniscate22.exp_checked_Join0167
#print axioms Lemniscate22.exp_checked_Join0168
#print axioms Lemniscate22.exp_checked_Join0169
#print axioms Lemniscate22.exp_checked_Join0170
#print axioms Lemniscate22.exp_checked_Join0171
