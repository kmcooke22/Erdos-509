import ReplayJoin
import Lemma22Part0002
import Lemma22Part0003
import Lemma22Part0004
import Lemma22Part0005
import Lemma22Part0006
import Lemma22Part0007

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0001 : Replay CertLeaf := .splitT tree_Lemma22Part0002 tree_Lemma22Part0003
theorem checked_Join0001 : tree_Join0001.check rationalOk ⟨(133/800),(593/3200),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0002 tree_Lemma22Part0003 ⟨(133/800),(593/3200),(1/100),(1/2)⟩ ⟨(133/800),(45/256),(1/100),(1/2)⟩ ⟨(45/256),(593/3200),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0002 checked_Lemma22Part0003
def tree_Join0002 : Replay CertLeaf := .splitT tree_Lemma22Part0006 tree_Lemma22Part0007
theorem checked_Join0002 : tree_Join0002.check rationalOk ⟨(1247/6400),(327/1600),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0006 tree_Lemma22Part0007 ⟨(1247/6400),(327/1600),(51/200),(1/2)⟩ ⟨(1247/6400),(511/2560),(51/200),(1/2)⟩ ⟨(511/2560),(327/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0006 checked_Lemma22Part0007
def tree_Join0003 : Replay CertLeaf := .splitM tree_Lemma22Part0005 tree_Join0002
theorem checked_Join0003 : tree_Join0003.check rationalOk ⟨(1247/6400),(327/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0005 tree_Join0002 ⟨(1247/6400),(327/1600),(1/100),(1/2)⟩ ⟨(1247/6400),(327/1600),(1/100),(51/200)⟩ ⟨(1247/6400),(327/1600),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0005 checked_Join0002
def tree_Join0004 : Replay CertLeaf := .splitT tree_Lemma22Part0004 tree_Join0003
theorem checked_Join0004 : tree_Join0004.check rationalOk ⟨(593/3200),(327/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0004 tree_Join0003 ⟨(593/3200),(327/1600),(1/100),(1/2)⟩ ⟨(593/3200),(1247/6400),(1/100),(1/2)⟩ ⟨(1247/6400),(327/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0004 checked_Join0003
def tree_Join0005 : Replay CertLeaf := .splitT tree_Join0001 tree_Join0004
theorem checked_Join0005 : tree_Join0005.check rationalOk ⟨(133/800),(327/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0001 tree_Join0004 ⟨(133/800),(327/1600),(1/100),(1/2)⟩ ⟨(133/800),(593/3200),(1/100),(1/2)⟩ ⟨(593/3200),(327/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0001 checked_Join0004
end Lemniscate22
#print axioms Lemniscate22.checked_Join0005
