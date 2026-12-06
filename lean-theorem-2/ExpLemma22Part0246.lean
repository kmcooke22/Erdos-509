import EndpointExpCheck
import Lemma22Part0246

set_option maxRecDepth 24000
set_option maxHeartbeats 15000000
namespace Lemniscate22
private def checkExp (b : Rectangle) (d : CertLeaf) : Bool := decide (expBox b d.1)
theorem exp_checked_Lemma22Part0246 : tree_Lemma22Part0246.check checkExp ⟨(4751/12800),(1203/3200),(51/200),(1/2)⟩ = true := by
  decide +kernel
end Lemniscate22
#print axioms Lemniscate22.exp_checked_Lemma22Part0246
