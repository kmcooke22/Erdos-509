import GroupedJoin0137
import ExpAllLeaves
import ReplayJoin
import ExpLemma22Part0135
import ExpLemma22Part0136
import ExpLemma22Part0137
import ExpLemma22Part0138
import ExpLemma22Part0139
import ExpLemma22Part0140
import ExpLemma22Part0141
import ExpLemma22Part0142

set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
theorem exp_checked_Join0131 : tree_Join0131.check expOk ⟨(449/1600),(1449/5120),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0135 tree_Lemma22Part0136 ⟨(449/1600),(1449/5120),(151/400),(351/800)⟩ ⟨(449/1600),(14429/51200),(151/400),(351/800)⟩ ⟨(14429/51200),(1449/5120),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0135 exp_checked_Lemma22Part0136

theorem exp_checked_Join0132 : tree_Join0132.check expOk ⟨(449/1600),(14429/51200),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0138 tree_Lemma22Part0139 ⟨(449/1600),(14429/51200),(751/1600),(1/2)⟩ ⟨(449/1600),(28797/102400),(751/1600),(1/2)⟩ ⟨(28797/102400),(14429/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0138 exp_checked_Lemma22Part0139

theorem exp_checked_Join0133 : tree_Join0133.check expOk ⟨(449/1600),(14429/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0137 tree_Join0132 ⟨(449/1600),(14429/51200),(351/800),(1/2)⟩ ⟨(449/1600),(14429/51200),(351/800),(751/1600)⟩ ⟨(449/1600),(14429/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0137 exp_checked_Join0132

theorem exp_checked_Join0134 : tree_Join0134.check expOk ⟨(14429/51200),(1449/5120),(751/1600),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Lemma22Part0141 tree_Lemma22Part0142 ⟨(14429/51200),(1449/5120),(751/1600),(1/2)⟩ ⟨(14429/51200),(28919/102400),(751/1600),(1/2)⟩ ⟨(28919/102400),(1449/5120),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0141 exp_checked_Lemma22Part0142

theorem exp_checked_Join0135 : tree_Join0135.check expOk ⟨(14429/51200),(1449/5120),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Lemma22Part0140 tree_Join0134 ⟨(14429/51200),(1449/5120),(351/800),(1/2)⟩ ⟨(14429/51200),(1449/5120),(351/800),(751/1600)⟩ ⟨(14429/51200),(1449/5120),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Lemma22Part0140 exp_checked_Join0134

theorem exp_checked_Join0136 : tree_Join0136.check expOk ⟨(449/1600),(1449/5120),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT expOk tree_Join0133 tree_Join0135 ⟨(449/1600),(1449/5120),(351/800),(1/2)⟩ ⟨(449/1600),(14429/51200),(351/800),(1/2)⟩ ⟨(14429/51200),(1449/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0133 exp_checked_Join0135

theorem exp_checked_Join0137 : tree_Join0137.check expOk ⟨(449/1600),(1449/5120),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM expOk tree_Join0131 tree_Join0136 ⟨(449/1600),(1449/5120),(151/400),(1/2)⟩ ⟨(449/1600),(1449/5120),(151/400),(351/800)⟩ ⟨(449/1600),(1449/5120),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) exp_checked_Join0131 exp_checked_Join0136

end Lemniscate22
#print axioms Lemniscate22.exp_checked_Join0131
#print axioms Lemniscate22.exp_checked_Join0132
#print axioms Lemniscate22.exp_checked_Join0133
#print axioms Lemniscate22.exp_checked_Join0134
#print axioms Lemniscate22.exp_checked_Join0135
#print axioms Lemniscate22.exp_checked_Join0136
#print axioms Lemniscate22.exp_checked_Join0137
