import ReplayJoin
import Lemma22Part0038
import Lemma22Part0039
import Lemma22Part0040
import Lemma22Part0041
import Lemma22Part0042
import Lemma22Part0043
import Lemma22Part0044
import Lemma22Part0045

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0035 : Replay CertLeaf := .splitT tree_Lemma22Part0038 tree_Lemma22Part0039
theorem checked_Join0035 : tree_Join0035.check rationalOk ⟨(633/2560),(1613/6400),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0038 tree_Lemma22Part0039 ⟨(633/2560),(1613/6400),(51/200),(151/400)⟩ ⟨(633/2560),(6391/25600),(51/200),(151/400)⟩ ⟨(6391/25600),(1613/6400),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0038 checked_Lemma22Part0039
def tree_Join0036 : Replay CertLeaf := .splitT tree_Lemma22Part0041 tree_Lemma22Part0042
theorem checked_Join0036 : tree_Join0036.check rationalOk ⟨(633/2560),(6391/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0041 tree_Lemma22Part0042 ⟨(633/2560),(6391/25600),(351/800),(1/2)⟩ ⟨(633/2560),(12721/51200),(351/800),(1/2)⟩ ⟨(12721/51200),(6391/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0041 checked_Lemma22Part0042
def tree_Join0037 : Replay CertLeaf := .splitM tree_Lemma22Part0040 tree_Join0036
theorem checked_Join0037 : tree_Join0037.check rationalOk ⟨(633/2560),(6391/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0040 tree_Join0036 ⟨(633/2560),(6391/25600),(151/400),(1/2)⟩ ⟨(633/2560),(6391/25600),(151/400),(351/800)⟩ ⟨(633/2560),(6391/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0040 checked_Join0036
def tree_Join0038 : Replay CertLeaf := .splitT tree_Lemma22Part0044 tree_Lemma22Part0045
theorem checked_Join0038 : tree_Join0038.check rationalOk ⟨(6391/25600),(1613/6400),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0044 tree_Lemma22Part0045 ⟨(6391/25600),(1613/6400),(351/800),(1/2)⟩ ⟨(6391/25600),(12843/51200),(351/800),(1/2)⟩ ⟨(12843/51200),(1613/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0044 checked_Lemma22Part0045
def tree_Join0039 : Replay CertLeaf := .splitM tree_Lemma22Part0043 tree_Join0038
theorem checked_Join0039 : tree_Join0039.check rationalOk ⟨(6391/25600),(1613/6400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0043 tree_Join0038 ⟨(6391/25600),(1613/6400),(151/400),(1/2)⟩ ⟨(6391/25600),(1613/6400),(151/400),(351/800)⟩ ⟨(6391/25600),(1613/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0043 checked_Join0038
def tree_Join0040 : Replay CertLeaf := .splitT tree_Join0037 tree_Join0039
theorem checked_Join0040 : tree_Join0040.check rationalOk ⟨(633/2560),(1613/6400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0037 tree_Join0039 ⟨(633/2560),(1613/6400),(151/400),(1/2)⟩ ⟨(633/2560),(6391/25600),(151/400),(1/2)⟩ ⟨(6391/25600),(1613/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0037 checked_Join0039
def tree_Join0041 : Replay CertLeaf := .splitM tree_Join0035 tree_Join0040
theorem checked_Join0041 : tree_Join0041.check rationalOk ⟨(633/2560),(1613/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0035 tree_Join0040 ⟨(633/2560),(1613/6400),(51/200),(1/2)⟩ ⟨(633/2560),(1613/6400),(51/200),(151/400)⟩ ⟨(633/2560),(1613/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0035 checked_Join0040
end Lemniscate22
#print axioms Lemniscate22.checked_Join0041
