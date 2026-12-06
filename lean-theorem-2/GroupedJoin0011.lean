import ReplayJoin
import Lemma22Part0008
import Lemma22Part0009
import Lemma22Part0010
import Lemma22Part0011
import Lemma22Part0012
import Lemma22Part0013
import Lemma22Part0014

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0006 : Replay CertLeaf := .splitT tree_Lemma22Part0009 tree_Lemma22Part0010
theorem checked_Join0006 : tree_Join0006.check rationalOk ⟨(327/1600),(1369/6400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0009 tree_Lemma22Part0010 ⟨(327/1600),(1369/6400),(51/200),(1/2)⟩ ⟨(327/1600),(2677/12800),(51/200),(1/2)⟩ ⟨(2677/12800),(1369/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0009 checked_Lemma22Part0010
def tree_Join0007 : Replay CertLeaf := .splitM tree_Lemma22Part0008 tree_Join0006
theorem checked_Join0007 : tree_Join0007.check rationalOk ⟨(327/1600),(1369/6400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0008 tree_Join0006 ⟨(327/1600),(1369/6400),(1/100),(1/2)⟩ ⟨(327/1600),(1369/6400),(1/100),(51/200)⟩ ⟨(327/1600),(1369/6400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0008 checked_Join0006
def tree_Join0008 : Replay CertLeaf := .splitM tree_Lemma22Part0013 tree_Lemma22Part0014
theorem checked_Join0008 : tree_Join0008.check rationalOk ⟨(2799/12800),(143/640),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0013 tree_Lemma22Part0014 ⟨(2799/12800),(143/640),(51/200),(1/2)⟩ ⟨(2799/12800),(143/640),(51/200),(151/400)⟩ ⟨(2799/12800),(143/640),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0013 checked_Lemma22Part0014
def tree_Join0009 : Replay CertLeaf := .splitT tree_Lemma22Part0012 tree_Join0008
theorem checked_Join0009 : tree_Join0009.check rationalOk ⟨(1369/6400),(143/640),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0012 tree_Join0008 ⟨(1369/6400),(143/640),(51/200),(1/2)⟩ ⟨(1369/6400),(2799/12800),(51/200),(1/2)⟩ ⟨(2799/12800),(143/640),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0012 checked_Join0008
def tree_Join0010 : Replay CertLeaf := .splitM tree_Lemma22Part0011 tree_Join0009
theorem checked_Join0010 : tree_Join0010.check rationalOk ⟨(1369/6400),(143/640),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0011 tree_Join0009 ⟨(1369/6400),(143/640),(1/100),(1/2)⟩ ⟨(1369/6400),(143/640),(1/100),(51/200)⟩ ⟨(1369/6400),(143/640),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0011 checked_Join0009
def tree_Join0011 : Replay CertLeaf := .splitT tree_Join0007 tree_Join0010
theorem checked_Join0011 : tree_Join0011.check rationalOk ⟨(327/1600),(143/640),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0007 tree_Join0010 ⟨(327/1600),(143/640),(1/100),(1/2)⟩ ⟨(327/1600),(1369/6400),(1/100),(1/2)⟩ ⟨(1369/6400),(143/640),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0007 checked_Join0010
end Lemniscate22
#print axioms Lemniscate22.checked_Join0011
