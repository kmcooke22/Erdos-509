import ReplayJoin
import Lemma22Part0096
import Lemma22Part0097

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0092 : Replay CertLeaf := .splitT tree_Lemma22Part0096 tree_Lemma22Part0097
theorem checked_Join0092 : tree_Join0092.check rationalOk ⟨(347/1280),(3531/12800),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0096 tree_Lemma22Part0097 ⟨(347/1280),(3531/12800),(51/200),(151/400)⟩ ⟨(347/1280),(7001/25600),(51/200),(151/400)⟩ ⟨(7001/25600),(3531/12800),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0096 checked_Lemma22Part0097
end Lemniscate22
#print axioms Lemniscate22.checked_Join0092
