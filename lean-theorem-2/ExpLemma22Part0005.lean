import EndpointExpCheck
import Lemma22Part0005

set_option maxRecDepth 24000
set_option maxHeartbeats 15000000
namespace Lemniscate22
private def checkExp (b : Rectangle) (d : CertLeaf) : Bool := decide (expBox b d.1)
theorem exp_checked_Lemma22Part0005 : tree_Lemma22Part0005.check checkExp ⟨(1247/6400),(327/1600),(1/100),(51/200)⟩ = true := by
  decide +kernel
end Lemniscate22
#print axioms Lemniscate22.exp_checked_Lemma22Part0005
