import EndpointExpCheck
import Lemma22Part0108

set_option maxRecDepth 24000
set_option maxHeartbeats 15000000
namespace Lemniscate22
private def checkExp (b : Rectangle) (d : CertLeaf) : Bool := decide (expBox b d.1)
theorem exp_checked_Lemma22Part0108 : tree_Lemma22Part0108.check checkExp ⟨(7001/25600),(14063/51200),(351/800),(751/1600)⟩ = true := by
  decide +kernel
end Lemniscate22
#print axioms Lemniscate22.exp_checked_Lemma22Part0108
