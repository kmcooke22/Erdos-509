import EndpointExpCheck
import Lemma22Part0118

set_option maxRecDepth 24000
set_option maxHeartbeats 15000000
namespace Lemniscate22
private def checkExp (b : Rectangle) (d : CertLeaf) : Bool := decide (expBox b d.1)
theorem exp_checked_Lemma22Part0118 : tree_Lemma22Part0118.check checkExp ⟨(3531/12800),(2837/10240),(351/800),(751/1600)⟩ = true := by
  decide +kernel
end Lemniscate22
#print axioms Lemniscate22.exp_checked_Lemma22Part0118
