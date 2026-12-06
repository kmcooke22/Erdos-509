import GroupedJoin0011
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0008
import ExpLemma22Part0009
import ExpLemma22Part0010
import ExpLemma22Part0011
import ExpLemma22Part0012
import ExpLemma22Part0013
import ExpLemma22Part0014

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0006 : tree_Join0006.check expOk ⟨(327/1600),(1369/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0009 tree_Lemma22Part0010 ⟨(327/1600),(1369/6400),(51/200),(1/2)⟩ ⟨(327/1600),(2677/12800),(51/200),(1/2)⟩ ⟨(2677/12800),(1369/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0009 exp_checked_Lemma22Part0010

theorem exp_checked_Join0007 : tree_Join0007.check expOk ⟨(327/1600),(1369/6400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0008 tree_Join0006 ⟨(327/1600),(1369/6400),(1/100),(1/2)⟩ ⟨(327/1600),(1369/6400),(1/100),(51/200)⟩ ⟨(327/1600),(1369/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0008 exp_checked_Join0006

theorem exp_checked_Join0008 : tree_Join0008.check expOk ⟨(2799/12800),(143/640),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0013 tree_Lemma22Part0014 ⟨(2799/12800),(143/640),(51/200),(1/2)⟩ ⟨(2799/12800),(143/640),(51/200),(151/400)⟩ ⟨(2799/12800),(143/640),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0013 exp_checked_Lemma22Part0014

theorem exp_checked_Join0009 : tree_Join0009.check expOk ⟨(1369/6400),(143/640),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0012 tree_Join0008 ⟨(1369/6400),(143/640),(51/200),(1/2)⟩ ⟨(1369/6400),(2799/12800),(51/200),(1/2)⟩ ⟨(2799/12800),(143/640),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0012 exp_checked_Join0008

theorem exp_checked_Join0010 : tree_Join0010.check expOk ⟨(1369/6400),(143/640),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0011 tree_Join0009 ⟨(1369/6400),(143/640),(1/100),(1/2)⟩ ⟨(1369/6400),(143/640),(1/100),(51/200)⟩ ⟨(1369/6400),(143/640),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0011 exp_checked_Join0009

theorem exp_checked_Join0011 : tree_Join0011.check expOk ⟨(327/1600),(143/640),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0007 tree_Join0010 ⟨(327/1600),(143/640),(1/100),(1/2)⟩ ⟨(327/1600),(1369/6400),(1/100),(1/2)⟩ ⟨(1369/6400),(143/640),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0007 exp_checked_Join0010

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0006
#print axioms Lemniscate22.exp_checked_Join0007
#print axioms Lemniscate22.exp_checked_Join0008
#print axioms Lemniscate22.exp_checked_Join0009
#print axioms Lemniscate22.exp_checked_Join0010
#print axioms Lemniscate22.exp_checked_Join0011
