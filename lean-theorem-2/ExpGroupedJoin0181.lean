import GroupedJoin0181
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0178
import ExpLemma22Part0179
import ExpLemma22Part0180
import ExpLemma22Part0181
import ExpLemma22Part0182
import ExpLemma22Part0183
import ExpLemma22Part0184
import ExpLemma22Part0185
import ExpLemma22Part0186
import ExpLemma22Part0187

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0173 : tree_Join0173.check expOk ⟨(151/512),(959/3200),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0178 tree_Lemma22Part0179 ⟨(151/512),(959/3200),(51/200),(151/400)⟩ ⟨(151/512),(7611/25600),(51/200),(151/400)⟩ ⟨(7611/25600),(959/3200),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0178 exp_checked_Lemma22Part0179

theorem exp_checked_Join0174 : tree_Join0174.check expOk ⟨(151/512),(7611/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0180 tree_Lemma22Part0181 ⟨(151/512),(7611/25600),(151/400),(351/800)⟩ ⟨(151/512),(15161/51200),(151/400),(351/800)⟩ ⟨(15161/51200),(7611/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0180 exp_checked_Lemma22Part0181

theorem exp_checked_Join0175 : tree_Join0175.check expOk ⟨(151/512),(7611/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0182 tree_Lemma22Part0183 ⟨(151/512),(7611/25600),(351/800),(1/2)⟩ ⟨(151/512),(15161/51200),(351/800),(1/2)⟩ ⟨(15161/51200),(7611/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0182 exp_checked_Lemma22Part0183

theorem exp_checked_Join0176 : tree_Join0176.check expOk ⟨(151/512),(7611/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0174 tree_Join0175 ⟨(151/512),(7611/25600),(151/400),(1/2)⟩ ⟨(151/512),(7611/25600),(151/400),(351/800)⟩ ⟨(151/512),(7611/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0174 exp_checked_Join0175

theorem exp_checked_Join0177 : tree_Join0177.check expOk ⟨(7611/25600),(959/3200),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0184 tree_Lemma22Part0185 ⟨(7611/25600),(959/3200),(151/400),(351/800)⟩ ⟨(7611/25600),(15283/51200),(151/400),(351/800)⟩ ⟨(15283/51200),(959/3200),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0184 exp_checked_Lemma22Part0185

theorem exp_checked_Join0178 : tree_Join0178.check expOk ⟨(7611/25600),(959/3200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0186 tree_Lemma22Part0187 ⟨(7611/25600),(959/3200),(351/800),(1/2)⟩ ⟨(7611/25600),(15283/51200),(351/800),(1/2)⟩ ⟨(15283/51200),(959/3200),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0186 exp_checked_Lemma22Part0187

theorem exp_checked_Join0179 : tree_Join0179.check expOk ⟨(7611/25600),(959/3200),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0177 tree_Join0178 ⟨(7611/25600),(959/3200),(151/400),(1/2)⟩ ⟨(7611/25600),(959/3200),(151/400),(351/800)⟩ ⟨(7611/25600),(959/3200),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0177 exp_checked_Join0178

theorem exp_checked_Join0180 : tree_Join0180.check expOk ⟨(151/512),(959/3200),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0176 tree_Join0179 ⟨(151/512),(959/3200),(151/400),(1/2)⟩ ⟨(151/512),(7611/25600),(151/400),(1/2)⟩ ⟨(7611/25600),(959/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0176 exp_checked_Join0179

theorem exp_checked_Join0181 : tree_Join0181.check expOk ⟨(151/512),(959/3200),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0173 tree_Join0180 ⟨(151/512),(959/3200),(51/200),(1/2)⟩ ⟨(151/512),(959/3200),(51/200),(151/400)⟩ ⟨(151/512),(959/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0173 exp_checked_Join0180

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0173
#print axioms Lemniscate22.exp_checked_Join0174
#print axioms Lemniscate22.exp_checked_Join0175
#print axioms Lemniscate22.exp_checked_Join0176
#print axioms Lemniscate22.exp_checked_Join0177
#print axioms Lemniscate22.exp_checked_Join0178
#print axioms Lemniscate22.exp_checked_Join0179
#print axioms Lemniscate22.exp_checked_Join0180
#print axioms Lemniscate22.exp_checked_Join0181
