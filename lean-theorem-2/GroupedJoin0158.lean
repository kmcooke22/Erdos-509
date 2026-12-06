import ReplayJoin
import Lemma22Part0160
import Lemma22Part0161
import Lemma22Part0162
import Lemma22Part0163
import Lemma22Part0164
import Lemma22Part0165

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0154 : Replay CertLeaf := .splitT tree_Lemma22Part0160 tree_Lemma22Part0161
theorem checked_Join0154 : tree_Join0154.check rationalOk ⟨(7367/25600),(1857/6400),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0160 tree_Lemma22Part0161 ⟨(7367/25600),(1857/6400),(151/400),(351/800)⟩ ⟨(7367/25600),(2959/10240),(151/400),(351/800)⟩ ⟨(2959/10240),(1857/6400),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0160 checked_Lemma22Part0161
def tree_Join0155 : Replay CertLeaf := .splitM tree_Lemma22Part0162 tree_Lemma22Part0163
theorem checked_Join0155 : tree_Join0155.check rationalOk ⟨(7367/25600),(2959/10240),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0162 tree_Lemma22Part0163 ⟨(7367/25600),(2959/10240),(351/800),(1/2)⟩ ⟨(7367/25600),(2959/10240),(351/800),(751/1600)⟩ ⟨(7367/25600),(2959/10240),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0162 checked_Lemma22Part0163
def tree_Join0156 : Replay CertLeaf := .splitM tree_Lemma22Part0164 tree_Lemma22Part0165
theorem checked_Join0156 : tree_Join0156.check rationalOk ⟨(2959/10240),(1857/6400),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0164 tree_Lemma22Part0165 ⟨(2959/10240),(1857/6400),(351/800),(1/2)⟩ ⟨(2959/10240),(1857/6400),(351/800),(751/1600)⟩ ⟨(2959/10240),(1857/6400),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0164 checked_Lemma22Part0165
def tree_Join0157 : Replay CertLeaf := .splitT tree_Join0155 tree_Join0156
theorem checked_Join0157 : tree_Join0157.check rationalOk ⟨(7367/25600),(1857/6400),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0155 tree_Join0156 ⟨(7367/25600),(1857/6400),(351/800),(1/2)⟩ ⟨(7367/25600),(2959/10240),(351/800),(1/2)⟩ ⟨(2959/10240),(1857/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0155 checked_Join0156
def tree_Join0158 : Replay CertLeaf := .splitM tree_Join0154 tree_Join0157
theorem checked_Join0158 : tree_Join0158.check rationalOk ⟨(7367/25600),(1857/6400),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0154 tree_Join0157 ⟨(7367/25600),(1857/6400),(151/400),(1/2)⟩ ⟨(7367/25600),(1857/6400),(151/400),(351/800)⟩ ⟨(7367/25600),(1857/6400),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0154 checked_Join0157
end Lemniscate22
#print axioms Lemniscate22.checked_Join0158
