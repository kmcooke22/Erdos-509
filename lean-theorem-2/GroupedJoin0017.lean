import ReplayJoin
import Lemma22Part0015
import Lemma22Part0016
import Lemma22Part0017
import Lemma22Part0018
import Lemma22Part0019
import Lemma22Part0020
import Lemma22Part0021

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0012 : Replay CertLeaf := .splitT tree_Lemma22Part0017 tree_Lemma22Part0018
theorem checked_Join0012 : tree_Join0012.check rationalOk ⟨(143/640),(2921/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0017 tree_Lemma22Part0018 ⟨(143/640),(2921/12800),(151/400),(1/2)⟩ ⟨(143/640),(5781/25600),(151/400),(1/2)⟩ ⟨(5781/25600),(2921/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0017 checked_Lemma22Part0018
def tree_Join0013 : Replay CertLeaf := .splitM tree_Lemma22Part0016 tree_Join0012
theorem checked_Join0013 : tree_Join0013.check rationalOk ⟨(143/640),(2921/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0016 tree_Join0012 ⟨(143/640),(2921/12800),(51/200),(1/2)⟩ ⟨(143/640),(2921/12800),(51/200),(151/400)⟩ ⟨(143/640),(2921/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0016 checked_Join0012
def tree_Join0014 : Replay CertLeaf := .splitT tree_Lemma22Part0020 tree_Lemma22Part0021
theorem checked_Join0014 : tree_Join0014.check rationalOk ⟨(2921/12800),(1491/6400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0020 tree_Lemma22Part0021 ⟨(2921/12800),(1491/6400),(151/400),(1/2)⟩ ⟨(2921/12800),(5903/25600),(151/400),(1/2)⟩ ⟨(5903/25600),(1491/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0020 checked_Lemma22Part0021
def tree_Join0015 : Replay CertLeaf := .splitM tree_Lemma22Part0019 tree_Join0014
theorem checked_Join0015 : tree_Join0015.check rationalOk ⟨(2921/12800),(1491/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0019 tree_Join0014 ⟨(2921/12800),(1491/6400),(51/200),(1/2)⟩ ⟨(2921/12800),(1491/6400),(51/200),(151/400)⟩ ⟨(2921/12800),(1491/6400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0019 checked_Join0014
def tree_Join0016 : Replay CertLeaf := .splitT tree_Join0013 tree_Join0015
theorem checked_Join0016 : tree_Join0016.check rationalOk ⟨(143/640),(1491/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0013 tree_Join0015 ⟨(143/640),(1491/6400),(51/200),(1/2)⟩ ⟨(143/640),(2921/12800),(51/200),(1/2)⟩ ⟨(2921/12800),(1491/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0013 checked_Join0015
def tree_Join0017 : Replay CertLeaf := .splitM tree_Lemma22Part0015 tree_Join0016
theorem checked_Join0017 : tree_Join0017.check rationalOk ⟨(143/640),(1491/6400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0015 tree_Join0016 ⟨(143/640),(1491/6400),(1/100),(1/2)⟩ ⟨(143/640),(1491/6400),(1/100),(51/200)⟩ ⟨(143/640),(1491/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0015 checked_Join0016
end Lemniscate22
#print axioms Lemniscate22.checked_Join0017
