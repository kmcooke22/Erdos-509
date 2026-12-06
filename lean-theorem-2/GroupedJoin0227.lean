import ReplayJoin
import Lemma22Part0225
import Lemma22Part0226
import Lemma22Part0227
import Lemma22Part0228
import Lemma22Part0229
import Lemma22Part0230
import Lemma22Part0231

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0222 : Replay CertLeaf := .splitT tree_Lemma22Part0227 tree_Lemma22Part0228
theorem checked_Join0222 : tree_Join0222.check rationalOk ⟨(2101/6400),(4263/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0227 tree_Lemma22Part0228 ⟨(2101/6400),(4263/12800),(151/400),(1/2)⟩ ⟨(2101/6400),(1693/5120),(151/400),(1/2)⟩ ⟨(1693/5120),(4263/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0227 checked_Lemma22Part0228
def tree_Join0223 : Replay CertLeaf := .splitM tree_Lemma22Part0226 tree_Join0222
theorem checked_Join0223 : tree_Join0223.check rationalOk ⟨(2101/6400),(4263/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0226 tree_Join0222 ⟨(2101/6400),(4263/12800),(51/200),(1/2)⟩ ⟨(2101/6400),(4263/12800),(51/200),(151/400)⟩ ⟨(2101/6400),(4263/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0226 checked_Join0222
def tree_Join0224 : Replay CertLeaf := .splitT tree_Lemma22Part0230 tree_Lemma22Part0231
theorem checked_Join0224 : tree_Join0224.check rationalOk ⟨(4263/12800),(1081/3200),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0230 tree_Lemma22Part0231 ⟨(4263/12800),(1081/3200),(151/400),(1/2)⟩ ⟨(4263/12800),(8587/25600),(151/400),(1/2)⟩ ⟨(8587/25600),(1081/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0230 checked_Lemma22Part0231
def tree_Join0225 : Replay CertLeaf := .splitM tree_Lemma22Part0229 tree_Join0224
theorem checked_Join0225 : tree_Join0225.check rationalOk ⟨(4263/12800),(1081/3200),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0229 tree_Join0224 ⟨(4263/12800),(1081/3200),(51/200),(1/2)⟩ ⟨(4263/12800),(1081/3200),(51/200),(151/400)⟩ ⟨(4263/12800),(1081/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0229 checked_Join0224
def tree_Join0226 : Replay CertLeaf := .splitT tree_Join0223 tree_Join0225
theorem checked_Join0226 : tree_Join0226.check rationalOk ⟨(2101/6400),(1081/3200),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0223 tree_Join0225 ⟨(2101/6400),(1081/3200),(51/200),(1/2)⟩ ⟨(2101/6400),(4263/12800),(51/200),(1/2)⟩ ⟨(4263/12800),(1081/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0223 checked_Join0225
def tree_Join0227 : Replay CertLeaf := .splitM tree_Lemma22Part0225 tree_Join0226
theorem checked_Join0227 : tree_Join0227.check rationalOk ⟨(2101/6400),(1081/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0225 tree_Join0226 ⟨(2101/6400),(1081/3200),(1/100),(1/2)⟩ ⟨(2101/6400),(1081/3200),(1/100),(51/200)⟩ ⟨(2101/6400),(1081/3200),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0225 checked_Join0226
end Lemniscate22
#print axioms Lemniscate22.checked_Join0227
