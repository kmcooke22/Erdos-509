import GroupedJoin0005
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0002
import ExpLemma22Part0003
import ExpLemma22Part0004
import ExpLemma22Part0005
import ExpLemma22Part0006
import ExpLemma22Part0007

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0001 : tree_Join0001.check expOk ⟨(133/800),(593/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0002 tree_Lemma22Part0003 ⟨(133/800),(593/3200),(1/100),(1/2)⟩ ⟨(133/800),(45/256),(1/100),(1/2)⟩ ⟨(45/256),(593/3200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0002 exp_checked_Lemma22Part0003

theorem exp_checked_Join0002 : tree_Join0002.check expOk ⟨(1247/6400),(327/1600),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0006 tree_Lemma22Part0007 ⟨(1247/6400),(327/1600),(51/200),(1/2)⟩ ⟨(1247/6400),(511/2560),(51/200),(1/2)⟩ ⟨(511/2560),(327/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0006 exp_checked_Lemma22Part0007

theorem exp_checked_Join0003 : tree_Join0003.check expOk ⟨(1247/6400),(327/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0005 tree_Join0002 ⟨(1247/6400),(327/1600),(1/100),(1/2)⟩ ⟨(1247/6400),(327/1600),(1/100),(51/200)⟩ ⟨(1247/6400),(327/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0005 exp_checked_Join0002

theorem exp_checked_Join0004 : tree_Join0004.check expOk ⟨(593/3200),(327/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0004 tree_Join0003 ⟨(593/3200),(327/1600),(1/100),(1/2)⟩ ⟨(593/3200),(1247/6400),(1/100),(1/2)⟩ ⟨(1247/6400),(327/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0004 exp_checked_Join0003

theorem exp_checked_Join0005 : tree_Join0005.check expOk ⟨(133/800),(327/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0001 tree_Join0004 ⟨(133/800),(327/1600),(1/100),(1/2)⟩ ⟨(133/800),(593/3200),(1/100),(1/2)⟩ ⟨(593/3200),(327/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0001 exp_checked_Join0004

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0001
#print axioms Lemniscate22.exp_checked_Join0002
#print axioms Lemniscate22.exp_checked_Join0003
#print axioms Lemniscate22.exp_checked_Join0004
#print axioms Lemniscate22.exp_checked_Join0005
