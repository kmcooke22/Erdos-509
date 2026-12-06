import GroupedJoin0255
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0250
import ExpLemma22Part0251
import ExpLemma22Part0252
import ExpLemma22Part0253
import ExpLemma22Part0254
import ExpLemma22Part0255
import ExpLemma22Part0256
import ExpLemma22Part0257

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0249 : tree_Join0249.check expOk ⟨(79/200),(53/128),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0250 tree_Lemma22Part0251 ⟨(79/200),(53/128),(1/100),(1/2)⟩ ⟨(79/200),(2589/6400),(1/100),(1/2)⟩ ⟨(2589/6400),(53/128),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0250 exp_checked_Lemma22Part0251

theorem exp_checked_Join0250 : tree_Join0250.check expOk ⟨(53/128),(693/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0252 tree_Lemma22Part0253 ⟨(53/128),(693/1600),(1/100),(1/2)⟩ ⟨(53/128),(2711/6400),(1/100),(1/2)⟩ ⟨(2711/6400),(693/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0252 exp_checked_Lemma22Part0253

theorem exp_checked_Join0251 : tree_Join0251.check expOk ⟨(79/200),(693/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0249 tree_Join0250 ⟨(79/200),(693/1600),(1/100),(1/2)⟩ ⟨(79/200),(53/128),(1/100),(1/2)⟩ ⟨(53/128),(693/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0249 exp_checked_Join0250

theorem exp_checked_Join0252 : tree_Join0252.check expOk ⟨(693/1600),(377/800),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0254 tree_Lemma22Part0255 ⟨(693/1600),(377/800),(1/100),(1/2)⟩ ⟨(693/1600),(1447/3200),(1/100),(1/2)⟩ ⟨(1447/3200),(377/800),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0254 exp_checked_Lemma22Part0255

theorem exp_checked_Join0253 : tree_Join0253.check expOk ⟨(79/200),(377/800),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0251 tree_Join0252 ⟨(79/200),(377/800),(1/100),(1/2)⟩ ⟨(79/200),(693/1600),(1/100),(1/2)⟩ ⟨(693/1600),(377/800),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0251 exp_checked_Join0252

theorem exp_checked_Join0254 : tree_Join0254.check expOk ⟨(377/800),(219/400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0256 tree_Lemma22Part0257 ⟨(377/800),(219/400),(1/100),(1/2)⟩ ⟨(377/800),(163/320),(1/100),(1/2)⟩ ⟨(163/320),(219/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0256 exp_checked_Lemma22Part0257

theorem exp_checked_Join0255 : tree_Join0255.check expOk ⟨(79/200),(219/400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0253 tree_Join0254 ⟨(79/200),(219/400),(1/100),(1/2)⟩ ⟨(79/200),(377/800),(1/100),(1/2)⟩ ⟨(377/800),(219/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0253 exp_checked_Join0254

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0249
#print axioms Lemniscate22.exp_checked_Join0250
#print axioms Lemniscate22.exp_checked_Join0251
#print axioms Lemniscate22.exp_checked_Join0252
#print axioms Lemniscate22.exp_checked_Join0253
#print axioms Lemniscate22.exp_checked_Join0254
#print axioms Lemniscate22.exp_checked_Join0255
