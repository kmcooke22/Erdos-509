import EndpointExpCheck
import Lemma22Part0043

set_option maxRecDepth 24000
set_option maxHeartbeats 15000000
namespace Lemniscate22
private def checkExp (b : Rectangle) (d : CertLeaf) : Bool := decide (expBox b d.1)
theorem exp_checked_Lemma22Part0043 : tree_Lemma22Part0043.check checkExp ⟨(6391/25600),(1613/6400),(151/400),(351/800)⟩ = true := by
  decide +kernel
end Lemniscate22
#print axioms Lemniscate22.exp_checked_Lemma22Part0043
