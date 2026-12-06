import ReplayJoin
import Lemma22Part0000
import Lemma22Part0001

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0000 : Replay CertLeaf := .splitT tree_Lemma22Part0000 tree_Lemma22Part0001
theorem checked_Join0000 : tree_Join0000.check rationalOk ⟨(9/100),(133/800),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0000 tree_Lemma22Part0001 ⟨(9/100),(133/800),(1/100),(1/2)⟩ ⟨(9/100),(41/320),(1/100),(1/2)⟩ ⟨(41/320),(133/800),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0000 checked_Lemma22Part0001
end Lemniscate22
#print axioms Lemniscate22.checked_Join0000
