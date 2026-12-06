import GroupedJoin0017
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0015
import ExpLemma22Part0016
import ExpLemma22Part0017
import ExpLemma22Part0018
import ExpLemma22Part0019
import ExpLemma22Part0020
import ExpLemma22Part0021

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0012 : tree_Join0012.check expOk ⟨(143/640),(2921/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0017 tree_Lemma22Part0018 ⟨(143/640),(2921/12800),(151/400),(1/2)⟩ ⟨(143/640),(5781/25600),(151/400),(1/2)⟩ ⟨(5781/25600),(2921/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0017 exp_checked_Lemma22Part0018

theorem exp_checked_Join0013 : tree_Join0013.check expOk ⟨(143/640),(2921/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0016 tree_Join0012 ⟨(143/640),(2921/12800),(51/200),(1/2)⟩ ⟨(143/640),(2921/12800),(51/200),(151/400)⟩ ⟨(143/640),(2921/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0016 exp_checked_Join0012

theorem exp_checked_Join0014 : tree_Join0014.check expOk ⟨(2921/12800),(1491/6400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0020 tree_Lemma22Part0021 ⟨(2921/12800),(1491/6400),(151/400),(1/2)⟩ ⟨(2921/12800),(5903/25600),(151/400),(1/2)⟩ ⟨(5903/25600),(1491/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0020 exp_checked_Lemma22Part0021

theorem exp_checked_Join0015 : tree_Join0015.check expOk ⟨(2921/12800),(1491/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0019 tree_Join0014 ⟨(2921/12800),(1491/6400),(51/200),(1/2)⟩ ⟨(2921/12800),(1491/6400),(51/200),(151/400)⟩ ⟨(2921/12800),(1491/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0019 exp_checked_Join0014

theorem exp_checked_Join0016 : tree_Join0016.check expOk ⟨(143/640),(1491/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0013 tree_Join0015 ⟨(143/640),(1491/6400),(51/200),(1/2)⟩ ⟨(143/640),(2921/12800),(51/200),(1/2)⟩ ⟨(2921/12800),(1491/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0013 exp_checked_Join0015

theorem exp_checked_Join0017 : tree_Join0017.check expOk ⟨(143/640),(1491/6400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0015 tree_Join0016 ⟨(143/640),(1491/6400),(1/100),(1/2)⟩ ⟨(143/640),(1491/6400),(1/100),(51/200)⟩ ⟨(143/640),(1491/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0015 exp_checked_Join0016

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0012
#print axioms Lemniscate22.exp_checked_Join0013
#print axioms Lemniscate22.exp_checked_Join0014
#print axioms Lemniscate22.exp_checked_Join0015
#print axioms Lemniscate22.exp_checked_Join0016
#print axioms Lemniscate22.exp_checked_Join0017
