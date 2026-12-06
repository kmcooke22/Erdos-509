import ReplayJoin
import Lemma22Part0031
import Lemma22Part0032
import Lemma22Part0033
import Lemma22Part0034
import Lemma22Part0035
import Lemma22Part0036
import Lemma22Part0037

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0029 : Replay CertLeaf := .splitT tree_Lemma22Part0031 tree_Lemma22Part0032
theorem checked_Join0029 : tree_Join0029.check rationalOk ⟨(97/400),(633/2560),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0031 tree_Lemma22Part0032 ⟨(97/400),(633/2560),(51/200),(151/400)⟩ ⟨(97/400),(6269/25600),(51/200),(151/400)⟩ ⟨(6269/25600),(633/2560),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0031 checked_Lemma22Part0032
def tree_Join0030 : Replay CertLeaf := .splitM tree_Lemma22Part0033 tree_Lemma22Part0034
theorem checked_Join0030 : tree_Join0030.check rationalOk ⟨(97/400),(6269/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0033 tree_Lemma22Part0034 ⟨(97/400),(6269/25600),(151/400),(1/2)⟩ ⟨(97/400),(6269/25600),(151/400),(351/800)⟩ ⟨(97/400),(6269/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0033 checked_Lemma22Part0034
def tree_Join0031 : Replay CertLeaf := .splitT tree_Lemma22Part0036 tree_Lemma22Part0037
theorem checked_Join0031 : tree_Join0031.check rationalOk ⟨(6269/25600),(633/2560),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0036 tree_Lemma22Part0037 ⟨(6269/25600),(633/2560),(351/800),(1/2)⟩ ⟨(6269/25600),(12599/51200),(351/800),(1/2)⟩ ⟨(12599/51200),(633/2560),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0036 checked_Lemma22Part0037
def tree_Join0032 : Replay CertLeaf := .splitM tree_Lemma22Part0035 tree_Join0031
theorem checked_Join0032 : tree_Join0032.check rationalOk ⟨(6269/25600),(633/2560),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0035 tree_Join0031 ⟨(6269/25600),(633/2560),(151/400),(1/2)⟩ ⟨(6269/25600),(633/2560),(151/400),(351/800)⟩ ⟨(6269/25600),(633/2560),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0035 checked_Join0031
def tree_Join0033 : Replay CertLeaf := .splitT tree_Join0030 tree_Join0032
theorem checked_Join0033 : tree_Join0033.check rationalOk ⟨(97/400),(633/2560),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0030 tree_Join0032 ⟨(97/400),(633/2560),(151/400),(1/2)⟩ ⟨(97/400),(6269/25600),(151/400),(1/2)⟩ ⟨(6269/25600),(633/2560),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0030 checked_Join0032
def tree_Join0034 : Replay CertLeaf := .splitM tree_Join0029 tree_Join0033
theorem checked_Join0034 : tree_Join0034.check rationalOk ⟨(97/400),(633/2560),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0029 tree_Join0033 ⟨(97/400),(633/2560),(51/200),(1/2)⟩ ⟨(97/400),(633/2560),(51/200),(151/400)⟩ ⟨(97/400),(633/2560),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0029 checked_Join0033
end Lemniscate22
#print axioms Lemniscate22.checked_Join0034
