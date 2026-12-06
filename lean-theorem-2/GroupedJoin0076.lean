import ReplayJoin
import Lemma22Part0080
import Lemma22Part0081

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0076 : Replay CertLeaf := .splitT tree_Lemma22Part0080 tree_Lemma22Part0081
theorem checked_Join0076 : tree_Join0076.check rationalOk ⟨(3409/12800),(347/1280),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0080 tree_Lemma22Part0081 ⟨(3409/12800),(347/1280),(51/200),(151/400)⟩ ⟨(3409/12800),(6879/25600),(51/200),(151/400)⟩ ⟨(6879/25600),(347/1280),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0080 checked_Lemma22Part0081
end Lemniscate22
#print axioms Lemniscate22.checked_Join0076
