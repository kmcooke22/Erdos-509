import ReplayJoin
import Lemma22Part0151
import Lemma22Part0152

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0147 : Replay CertLeaf := .splitT tree_Lemma22Part0151 tree_Lemma22Part0152
theorem checked_Join0147 : tree_Join0147.check rationalOk ⟨(3653/12800),(1857/6400),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0151 tree_Lemma22Part0152 ⟨(3653/12800),(1857/6400),(51/200),(151/400)⟩ ⟨(3653/12800),(7367/25600),(51/200),(151/400)⟩ ⟨(7367/25600),(1857/6400),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0151 checked_Lemma22Part0152
end Lemniscate22
#print axioms Lemniscate22.checked_Join0147
