import EndpointExpCheck
import Lemma22Part0205

set_option maxRecDepth 24000
set_option maxHeartbeats 15000000
namespace Lemniscate22
private def checkExp (b : Rectangle) (d : CertLeaf) : Bool := decide (expBox b d.1)
theorem exp_checked_Lemma22Part0205 : tree_Lemma22Part0205.check checkExp ⟨(1979/6400),(4019/12800),(51/200),(151/400)⟩ = true := by
  decide +kernel
end Lemniscate22
#print axioms Lemniscate22.exp_checked_Lemma22Part0205
