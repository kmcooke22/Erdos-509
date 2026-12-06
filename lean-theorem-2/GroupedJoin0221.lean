import ReplayJoin
import Lemma22Part0218
import Lemma22Part0219
import Lemma22Part0220
import Lemma22Part0221
import Lemma22Part0222
import Lemma22Part0223
import Lemma22Part0224

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0216 : Replay CertLeaf := .splitT tree_Lemma22Part0220 tree_Lemma22Part0221
theorem checked_Join0216 : tree_Join0216.check rationalOk ⟨(51/160),(4141/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0220 tree_Lemma22Part0221 ⟨(51/160),(4141/12800),(151/400),(1/2)⟩ ⟨(51/160),(8221/25600),(151/400),(1/2)⟩ ⟨(8221/25600),(4141/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0220 checked_Lemma22Part0221
def tree_Join0217 : Replay CertLeaf := .splitM tree_Lemma22Part0219 tree_Join0216
theorem checked_Join0217 : tree_Join0217.check rationalOk ⟨(51/160),(4141/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0219 tree_Join0216 ⟨(51/160),(4141/12800),(51/200),(1/2)⟩ ⟨(51/160),(4141/12800),(51/200),(151/400)⟩ ⟨(51/160),(4141/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0219 checked_Join0216
def tree_Join0218 : Replay CertLeaf := .splitT tree_Lemma22Part0223 tree_Lemma22Part0224
theorem checked_Join0218 : tree_Join0218.check rationalOk ⟨(4141/12800),(2101/6400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0223 tree_Lemma22Part0224 ⟨(4141/12800),(2101/6400),(151/400),(1/2)⟩ ⟨(4141/12800),(8343/25600),(151/400),(1/2)⟩ ⟨(8343/25600),(2101/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0223 checked_Lemma22Part0224
def tree_Join0219 : Replay CertLeaf := .splitM tree_Lemma22Part0222 tree_Join0218
theorem checked_Join0219 : tree_Join0219.check rationalOk ⟨(4141/12800),(2101/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0222 tree_Join0218 ⟨(4141/12800),(2101/6400),(51/200),(1/2)⟩ ⟨(4141/12800),(2101/6400),(51/200),(151/400)⟩ ⟨(4141/12800),(2101/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0222 checked_Join0218
def tree_Join0220 : Replay CertLeaf := .splitT tree_Join0217 tree_Join0219
theorem checked_Join0220 : tree_Join0220.check rationalOk ⟨(51/160),(2101/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0217 tree_Join0219 ⟨(51/160),(2101/6400),(51/200),(1/2)⟩ ⟨(51/160),(4141/12800),(51/200),(1/2)⟩ ⟨(4141/12800),(2101/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0217 checked_Join0219
def tree_Join0221 : Replay CertLeaf := .splitM tree_Lemma22Part0218 tree_Join0220
theorem checked_Join0221 : tree_Join0221.check rationalOk ⟨(51/160),(2101/6400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0218 tree_Join0220 ⟨(51/160),(2101/6400),(1/100),(1/2)⟩ ⟨(51/160),(2101/6400),(1/100),(51/200)⟩ ⟨(51/160),(2101/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0218 checked_Join0220
end Lemniscate22
#print axioms Lemniscate22.checked_Join0221
