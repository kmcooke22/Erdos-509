import GroupedJoin0245
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0241
import ExpLemma22Part0242
import ExpLemma22Part0243
import ExpLemma22Part0244
import ExpLemma22Part0245
import ExpLemma22Part0246
import ExpLemma22Part0247
import ExpLemma22Part0248
import ExpLemma22Part0249

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0238 : tree_Join0238.check expOk ⟨(571/1600),(469/1280),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0242 tree_Lemma22Part0243 ⟨(571/1600),(469/1280),(51/200),(1/2)⟩ ⟨(571/1600),(4629/12800),(51/200),(1/2)⟩ ⟨(4629/12800),(469/1280),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0242 exp_checked_Lemma22Part0243

theorem exp_checked_Join0239 : tree_Join0239.check expOk ⟨(571/1600),(469/1280),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0241 tree_Join0238 ⟨(571/1600),(469/1280),(1/100),(1/2)⟩ ⟨(571/1600),(469/1280),(1/100),(51/200)⟩ ⟨(571/1600),(469/1280),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0241 exp_checked_Join0238

theorem exp_checked_Join0240 : tree_Join0240.check expOk ⟨(469/1280),(1203/3200),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0245 tree_Lemma22Part0246 ⟨(469/1280),(1203/3200),(51/200),(1/2)⟩ ⟨(469/1280),(4751/12800),(51/200),(1/2)⟩ ⟨(4751/12800),(1203/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0245 exp_checked_Lemma22Part0246

theorem exp_checked_Join0241 : tree_Join0241.check expOk ⟨(469/1280),(1203/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0244 tree_Join0240 ⟨(469/1280),(1203/3200),(1/100),(1/2)⟩ ⟨(469/1280),(1203/3200),(1/100),(51/200)⟩ ⟨(469/1280),(1203/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0244 exp_checked_Join0240

theorem exp_checked_Join0242 : tree_Join0242.check expOk ⟨(571/1600),(1203/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0239 tree_Join0241 ⟨(571/1600),(1203/3200),(1/100),(1/2)⟩ ⟨(571/1600),(469/1280),(1/100),(1/2)⟩ ⟨(469/1280),(1203/3200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0239 exp_checked_Join0241

theorem exp_checked_Join0243 : tree_Join0243.check expOk ⟨(1203/3200),(2467/6400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0247 tree_Lemma22Part0248 ⟨(1203/3200),(2467/6400),(1/100),(1/2)⟩ ⟨(1203/3200),(2467/6400),(1/100),(51/200)⟩ ⟨(1203/3200),(2467/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0247 exp_checked_Lemma22Part0248

theorem exp_checked_Join0244 : tree_Join0244.check expOk ⟨(1203/3200),(79/200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0243 tree_Lemma22Part0249 ⟨(1203/3200),(79/200),(1/100),(1/2)⟩ ⟨(1203/3200),(2467/6400),(1/100),(1/2)⟩ ⟨(2467/6400),(79/200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0243 exp_checked_Lemma22Part0249

theorem exp_checked_Join0245 : tree_Join0245.check expOk ⟨(571/1600),(79/200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0242 tree_Join0244 ⟨(571/1600),(79/200),(1/100),(1/2)⟩ ⟨(571/1600),(1203/3200),(1/100),(1/2)⟩ ⟨(1203/3200),(79/200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0242 exp_checked_Join0244

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0238
#print axioms Lemniscate22.exp_checked_Join0239
#print axioms Lemniscate22.exp_checked_Join0240
#print axioms Lemniscate22.exp_checked_Join0241
#print axioms Lemniscate22.exp_checked_Join0242
#print axioms Lemniscate22.exp_checked_Join0243
#print axioms Lemniscate22.exp_checked_Join0244
#print axioms Lemniscate22.exp_checked_Join0245
