import ReplayJoin
import Lemma22Part0022
import Lemma22Part0023
import Lemma22Part0024
import Lemma22Part0025
import Lemma22Part0026
import Lemma22Part0027
import Lemma22Part0028
import Lemma22Part0029

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0018 : Replay CertLeaf := .splitT tree_Lemma22Part0024 tree_Lemma22Part0025
theorem checked_Join0018 : tree_Join0018.check rationalOk ⟨(1491/6400),(3043/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0024 tree_Lemma22Part0025 ⟨(1491/6400),(3043/12800),(151/400),(1/2)⟩ ⟨(1491/6400),(241/1024),(151/400),(1/2)⟩ ⟨(241/1024),(3043/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0024 checked_Lemma22Part0025
def tree_Join0019 : Replay CertLeaf := .splitM tree_Lemma22Part0023 tree_Join0018
theorem checked_Join0019 : tree_Join0019.check rationalOk ⟨(1491/6400),(3043/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0023 tree_Join0018 ⟨(1491/6400),(3043/12800),(51/200),(1/2)⟩ ⟨(1491/6400),(3043/12800),(51/200),(151/400)⟩ ⟨(1491/6400),(3043/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0023 checked_Join0018
def tree_Join0020 : Replay CertLeaf := .splitM tree_Lemma22Part0028 tree_Lemma22Part0029
theorem checked_Join0020 : tree_Join0020.check rationalOk ⟨(6147/25600),(97/400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0028 tree_Lemma22Part0029 ⟨(6147/25600),(97/400),(151/400),(1/2)⟩ ⟨(6147/25600),(97/400),(151/400),(351/800)⟩ ⟨(6147/25600),(97/400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0028 checked_Lemma22Part0029
def tree_Join0021 : Replay CertLeaf := .splitT tree_Lemma22Part0027 tree_Join0020
theorem checked_Join0021 : tree_Join0021.check rationalOk ⟨(3043/12800),(97/400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0027 tree_Join0020 ⟨(3043/12800),(97/400),(151/400),(1/2)⟩ ⟨(3043/12800),(6147/25600),(151/400),(1/2)⟩ ⟨(6147/25600),(97/400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0027 checked_Join0020
def tree_Join0022 : Replay CertLeaf := .splitM tree_Lemma22Part0026 tree_Join0021
theorem checked_Join0022 : tree_Join0022.check rationalOk ⟨(3043/12800),(97/400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0026 tree_Join0021 ⟨(3043/12800),(97/400),(51/200),(1/2)⟩ ⟨(3043/12800),(97/400),(51/200),(151/400)⟩ ⟨(3043/12800),(97/400),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0026 checked_Join0021
def tree_Join0023 : Replay CertLeaf := .splitT tree_Join0019 tree_Join0022
theorem checked_Join0023 : tree_Join0023.check rationalOk ⟨(1491/6400),(97/400),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0019 tree_Join0022 ⟨(1491/6400),(97/400),(51/200),(1/2)⟩ ⟨(1491/6400),(3043/12800),(51/200),(1/2)⟩ ⟨(3043/12800),(97/400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0019 checked_Join0022
def tree_Join0024 : Replay CertLeaf := .splitM tree_Lemma22Part0022 tree_Join0023
theorem checked_Join0024 : tree_Join0024.check rationalOk ⟨(1491/6400),(97/400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0022 tree_Join0023 ⟨(1491/6400),(97/400),(1/100),(1/2)⟩ ⟨(1491/6400),(97/400),(1/100),(51/200)⟩ ⟨(1491/6400),(97/400),(51/200),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0022 checked_Join0023
end Lemniscate22
#print axioms Lemniscate22.checked_Join0024
