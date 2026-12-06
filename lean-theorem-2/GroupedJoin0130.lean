import ReplayJoin
import Lemma22Part0133
import Lemma22Part0134

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0130 : Replay CertLeaf := .splitT tree_Lemma22Part0133 tree_Lemma22Part0134
theorem checked_Join0130 : tree_Join0130.check rationalOk ⟨(449/1600),(3653/12800),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0133 tree_Lemma22Part0134 ⟨(449/1600),(3653/12800),(51/200),(151/400)⟩ ⟨(449/1600),(1449/5120),(51/200),(151/400)⟩ ⟨(1449/5120),(3653/12800),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0133 checked_Lemma22Part0134
end Lemniscate22
#print axioms Lemniscate22.checked_Join0130
