import ReplayJoin
import Lemma22Part0047
import Lemma22Part0048
import Lemma22Part0049
import Lemma22Part0050
import Lemma22Part0051
import Lemma22Part0052
import Lemma22Part0053
import Lemma22Part0054
import Lemma22Part0055
import Lemma22Part0056

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0044 : Replay CertLeaf := .splitT tree_Lemma22Part0047 tree_Lemma22Part0048
theorem checked_Join0044 : tree_Join0044.check rationalOk ⟨(1613/6400),(3287/12800),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0047 tree_Lemma22Part0048 ⟨(1613/6400),(3287/12800),(51/200),(151/400)⟩ ⟨(1613/6400),(6513/25600),(51/200),(151/400)⟩ ⟨(6513/25600),(3287/12800),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0047 checked_Lemma22Part0048
def tree_Join0045 : Replay CertLeaf := .splitT tree_Lemma22Part0049 tree_Lemma22Part0050
theorem checked_Join0045 : tree_Join0045.check rationalOk ⟨(1613/6400),(6513/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0049 tree_Lemma22Part0050 ⟨(1613/6400),(6513/25600),(151/400),(351/800)⟩ ⟨(1613/6400),(2593/10240),(151/400),(351/800)⟩ ⟨(2593/10240),(6513/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0049 checked_Lemma22Part0050
def tree_Join0046 : Replay CertLeaf := .splitT tree_Lemma22Part0051 tree_Lemma22Part0052
theorem checked_Join0046 : tree_Join0046.check rationalOk ⟨(1613/6400),(6513/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0051 tree_Lemma22Part0052 ⟨(1613/6400),(6513/25600),(351/800),(1/2)⟩ ⟨(1613/6400),(2593/10240),(351/800),(1/2)⟩ ⟨(2593/10240),(6513/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0051 checked_Lemma22Part0052
def tree_Join0047 : Replay CertLeaf := .splitM tree_Join0045 tree_Join0046
theorem checked_Join0047 : tree_Join0047.check rationalOk ⟨(1613/6400),(6513/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0045 tree_Join0046 ⟨(1613/6400),(6513/25600),(151/400),(1/2)⟩ ⟨(1613/6400),(6513/25600),(151/400),(351/800)⟩ ⟨(1613/6400),(6513/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0045 checked_Join0046
def tree_Join0048 : Replay CertLeaf := .splitT tree_Lemma22Part0053 tree_Lemma22Part0054
theorem checked_Join0048 : tree_Join0048.check rationalOk ⟨(6513/25600),(3287/12800),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0053 tree_Lemma22Part0054 ⟨(6513/25600),(3287/12800),(151/400),(351/800)⟩ ⟨(6513/25600),(13087/51200),(151/400),(351/800)⟩ ⟨(13087/51200),(3287/12800),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0053 checked_Lemma22Part0054
def tree_Join0049 : Replay CertLeaf := .splitT tree_Lemma22Part0055 tree_Lemma22Part0056
theorem checked_Join0049 : tree_Join0049.check rationalOk ⟨(6513/25600),(3287/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0055 tree_Lemma22Part0056 ⟨(6513/25600),(3287/12800),(351/800),(1/2)⟩ ⟨(6513/25600),(13087/51200),(351/800),(1/2)⟩ ⟨(13087/51200),(3287/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0055 checked_Lemma22Part0056
def tree_Join0050 : Replay CertLeaf := .splitM tree_Join0048 tree_Join0049
theorem checked_Join0050 : tree_Join0050.check rationalOk ⟨(6513/25600),(3287/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0048 tree_Join0049 ⟨(6513/25600),(3287/12800),(151/400),(1/2)⟩ ⟨(6513/25600),(3287/12800),(151/400),(351/800)⟩ ⟨(6513/25600),(3287/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0048 checked_Join0049
def tree_Join0051 : Replay CertLeaf := .splitT tree_Join0047 tree_Join0050
theorem checked_Join0051 : tree_Join0051.check rationalOk ⟨(1613/6400),(3287/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0047 tree_Join0050 ⟨(1613/6400),(3287/12800),(151/400),(1/2)⟩ ⟨(1613/6400),(6513/25600),(151/400),(1/2)⟩ ⟨(6513/25600),(3287/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0047 checked_Join0050
def tree_Join0052 : Replay CertLeaf := .splitM tree_Join0044 tree_Join0051
theorem checked_Join0052 : tree_Join0052.check rationalOk ⟨(1613/6400),(3287/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0044 tree_Join0051 ⟨(1613/6400),(3287/12800),(51/200),(1/2)⟩ ⟨(1613/6400),(3287/12800),(51/200),(151/400)⟩ ⟨(1613/6400),(3287/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0044 checked_Join0051
end Lemniscate22
#print axioms Lemniscate22.checked_Join0052
