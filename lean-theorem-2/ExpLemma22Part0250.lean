import EndpointExpCheck
import Lemma22Part0250

set_option maxRecDepth 24000
set_option maxHeartbeats 15000000
namespace Lemniscate22
private def checkExp (b : Rectangle) (d : CertLeaf) : Bool := decide (expBox b d.1)
theorem exp_checked_Lemma22Part0250 : tree_Lemma22Part0250.check checkExp ⟨(79/200),(2589/6400),(1/100),(1/2)⟩ = true := by
  decide +kernel
end Lemniscate22
#print axioms Lemniscate22.exp_checked_Lemma22Part0250
