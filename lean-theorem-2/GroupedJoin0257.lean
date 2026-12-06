import ReplayJoin
import Lemma22Part0258
import Lemma22Part0259
import Lemma22Part0260

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0256 : Replay CertLeaf := .splitT tree_Lemma22Part0258 tree_Lemma22Part0259
theorem checked_Join0256 : tree_Join0256.check rationalOk ⟨(219/400),(499/800),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0258 tree_Lemma22Part0259 ⟨(219/400),(499/800),(1/100),(1/2)⟩ ⟨(219/400),(937/1600),(1/100),(1/2)⟩ ⟨(937/1600),(499/800),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0258 checked_Lemma22Part0259
def tree_Join0257 : Replay CertLeaf := .splitT tree_Join0256 tree_Lemma22Part0260
theorem checked_Join0257 : tree_Join0257.check rationalOk ⟨(219/400),(7/10),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0256 tree_Lemma22Part0260 ⟨(219/400),(7/10),(1/100),(1/2)⟩ ⟨(219/400),(499/800),(1/100),(1/2)⟩ ⟨(499/800),(7/10),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0256 checked_Lemma22Part0260
end Lemniscate22
#print axioms Lemniscate22.checked_Join0257
