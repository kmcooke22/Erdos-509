import ReplayJoin
import Lemma22Part0068
import Lemma22Part0069

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0065 : Replay CertLeaf := .splitT tree_Lemma22Part0068 tree_Lemma22Part0069
theorem checked_Join0065 : tree_Join0065.check rationalOk ⟨(837/3200),(3409/12800),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0068 tree_Lemma22Part0069 ⟨(837/3200),(3409/12800),(51/200),(151/400)⟩ ⟨(837/3200),(6757/25600),(51/200),(151/400)⟩ ⟨(6757/25600),(3409/12800),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0068 checked_Lemma22Part0069
end Lemniscate22
#print axioms Lemniscate22.checked_Join0065
