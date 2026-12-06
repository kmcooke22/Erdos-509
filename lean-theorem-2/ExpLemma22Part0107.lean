import EndpointExpCheck
import Lemma22Part0107

set_option maxRecDepth 24000
set_option maxHeartbeats 15000000
namespace Lemniscate22
private def checkExp (b : Rectangle) (d : CertLeaf) : Bool := decide (expBox b d.1)
theorem exp_checked_Lemma22Part0107 : tree_Lemma22Part0107.check checkExp ⟨(14063/51200),(3531/12800),(151/400),(351/800)⟩ = true := by
  decide +kernel
end Lemniscate22
#print axioms Lemniscate22.exp_checked_Lemma22Part0107
