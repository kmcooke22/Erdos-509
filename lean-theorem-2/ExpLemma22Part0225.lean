import EndpointExpCheck
import Lemma22Part0225

set_option maxRecDepth 24000
set_option maxHeartbeats 15000000
namespace Lemniscate22
private def checkExp (b : Rectangle) (d : CertLeaf) : Bool := decide (expBox b d.1)
theorem exp_checked_Lemma22Part0225 : tree_Lemma22Part0225.check checkExp ⟨(2101/6400),(1081/3200),(1/100),(51/200)⟩ = true := by
  decide +kernel
end Lemniscate22
#print axioms Lemniscate22.exp_checked_Lemma22Part0225
