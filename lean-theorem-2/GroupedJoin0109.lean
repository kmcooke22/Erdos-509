import ReplayJoin
import Lemma22Part0114
import Lemma22Part0115

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0109 : Replay CertLeaf := .splitT tree_Lemma22Part0114 tree_Lemma22Part0115
theorem checked_Join0109 : tree_Join0109.check rationalOk ⟨(3531/12800),(449/1600),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0114 tree_Lemma22Part0115 ⟨(3531/12800),(449/1600),(51/200),(151/400)⟩ ⟨(3531/12800),(7123/25600),(51/200),(151/400)⟩ ⟨(7123/25600),(449/1600),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0114 checked_Lemma22Part0115
end Lemniscate22
#print axioms Lemniscate22.checked_Join0109
