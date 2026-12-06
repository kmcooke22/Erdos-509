import ReplayJoin
import Lemma22Part0167
import Lemma22Part0168

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0163 : Replay CertLeaf := .splitT tree_Lemma22Part0167 tree_Lemma22Part0168
theorem checked_Join0163 : tree_Join0163.check rationalOk ⟨(1857/6400),(151/512),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0167 tree_Lemma22Part0168 ⟨(1857/6400),(151/512),(51/200),(151/400)⟩ ⟨(1857/6400),(7489/25600),(51/200),(151/400)⟩ ⟨(7489/25600),(151/512),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0167 checked_Lemma22Part0168
end Lemniscate22
#print axioms Lemniscate22.checked_Join0163
