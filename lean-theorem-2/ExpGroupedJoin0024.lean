import GroupedJoin0024
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0022
import ExpLemma22Part0023
import ExpLemma22Part0024
import ExpLemma22Part0025
import ExpLemma22Part0026
import ExpLemma22Part0027
import ExpLemma22Part0028
import ExpLemma22Part0029

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0018 : tree_Join0018.check expOk ⟨(1491/6400),(3043/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0024 tree_Lemma22Part0025 ⟨(1491/6400),(3043/12800),(151/400),(1/2)⟩ ⟨(1491/6400),(241/1024),(151/400),(1/2)⟩ ⟨(241/1024),(3043/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0024 exp_checked_Lemma22Part0025

theorem exp_checked_Join0019 : tree_Join0019.check expOk ⟨(1491/6400),(3043/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0023 tree_Join0018 ⟨(1491/6400),(3043/12800),(51/200),(1/2)⟩ ⟨(1491/6400),(3043/12800),(51/200),(151/400)⟩ ⟨(1491/6400),(3043/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0023 exp_checked_Join0018

theorem exp_checked_Join0020 : tree_Join0020.check expOk ⟨(6147/25600),(97/400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0028 tree_Lemma22Part0029 ⟨(6147/25600),(97/400),(151/400),(1/2)⟩ ⟨(6147/25600),(97/400),(151/400),(351/800)⟩ ⟨(6147/25600),(97/400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0028 exp_checked_Lemma22Part0029

theorem exp_checked_Join0021 : tree_Join0021.check expOk ⟨(3043/12800),(97/400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0027 tree_Join0020 ⟨(3043/12800),(97/400),(151/400),(1/2)⟩ ⟨(3043/12800),(6147/25600),(151/400),(1/2)⟩ ⟨(6147/25600),(97/400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0027 exp_checked_Join0020

theorem exp_checked_Join0022 : tree_Join0022.check expOk ⟨(3043/12800),(97/400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0026 tree_Join0021 ⟨(3043/12800),(97/400),(51/200),(1/2)⟩ ⟨(3043/12800),(97/400),(51/200),(151/400)⟩ ⟨(3043/12800),(97/400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0026 exp_checked_Join0021

theorem exp_checked_Join0023 : tree_Join0023.check expOk ⟨(1491/6400),(97/400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0019 tree_Join0022 ⟨(1491/6400),(97/400),(51/200),(1/2)⟩ ⟨(1491/6400),(3043/12800),(51/200),(1/2)⟩ ⟨(3043/12800),(97/400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0019 exp_checked_Join0022

theorem exp_checked_Join0024 : tree_Join0024.check expOk ⟨(1491/6400),(97/400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0022 tree_Join0023 ⟨(1491/6400),(97/400),(1/100),(1/2)⟩ ⟨(1491/6400),(97/400),(1/100),(51/200)⟩ ⟨(1491/6400),(97/400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0022 exp_checked_Join0023

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0018
#print axioms Lemniscate22.exp_checked_Join0019
#print axioms Lemniscate22.exp_checked_Join0020
#print axioms Lemniscate22.exp_checked_Join0021
#print axioms Lemniscate22.exp_checked_Join0022
#print axioms Lemniscate22.exp_checked_Join0023
#print axioms Lemniscate22.exp_checked_Join0024
