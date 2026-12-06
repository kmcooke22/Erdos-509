import EndpointExpCheck
import Lemma22Part0256

set_option maxRecDepth 24000
set_option maxHeartbeats 15000000
namespace Lemniscate22
private def checkExp (b : Rectangle) (d : CertLeaf) : Bool := decide (expBox b d.1)
theorem exp_checked_Lemma22Part0256 : tree_Lemma22Part0256.check checkExp ⟨(377/800),(163/320),(1/100),(1/2)⟩ = true := by
  decide +kernel
end Lemniscate22
#print axioms Lemniscate22.exp_checked_Lemma22Part0256
