import ReplayJoin
import Lemma22Part0169
import Lemma22Part0170
import Lemma22Part0171
import Lemma22Part0172
import Lemma22Part0173
import Lemma22Part0174
import Lemma22Part0175
import Lemma22Part0176
import Lemma22Part0177

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0164 : Replay CertLeaf := .splitT tree_Lemma22Part0169 tree_Lemma22Part0170
theorem checked_Join0164 : tree_Join0164.check rationalOk ⟨(1857/6400),(7489/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0169 tree_Lemma22Part0170 ⟨(1857/6400),(7489/25600),(151/400),(351/800)⟩ ⟨(1857/6400),(14917/51200),(151/400),(351/800)⟩ ⟨(14917/51200),(7489/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0169 checked_Lemma22Part0170
def tree_Join0165 : Replay CertLeaf := .splitM tree_Lemma22Part0171 tree_Lemma22Part0172
theorem checked_Join0165 : tree_Join0165.check rationalOk ⟨(1857/6400),(14917/51200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0171 tree_Lemma22Part0172 ⟨(1857/6400),(14917/51200),(351/800),(1/2)⟩ ⟨(1857/6400),(14917/51200),(351/800),(751/1600)⟩ ⟨(1857/6400),(14917/51200),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0171 checked_Lemma22Part0172
def tree_Join0166 : Replay CertLeaf := .splitT tree_Join0165 tree_Lemma22Part0173
theorem checked_Join0166 : tree_Join0166.check rationalOk ⟨(1857/6400),(7489/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0165 tree_Lemma22Part0173 ⟨(1857/6400),(7489/25600),(351/800),(1/2)⟩ ⟨(1857/6400),(14917/51200),(351/800),(1/2)⟩ ⟨(14917/51200),(7489/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0165 checked_Lemma22Part0173
def tree_Join0167 : Replay CertLeaf := .splitM tree_Join0164 tree_Join0166
theorem checked_Join0167 : tree_Join0167.check rationalOk ⟨(1857/6400),(7489/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0164 tree_Join0166 ⟨(1857/6400),(7489/25600),(151/400),(1/2)⟩ ⟨(1857/6400),(7489/25600),(151/400),(351/800)⟩ ⟨(1857/6400),(7489/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0164 checked_Join0166
def tree_Join0168 : Replay CertLeaf := .splitT tree_Lemma22Part0174 tree_Lemma22Part0175
theorem checked_Join0168 : tree_Join0168.check rationalOk ⟨(7489/25600),(151/512),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0174 tree_Lemma22Part0175 ⟨(7489/25600),(151/512),(151/400),(351/800)⟩ ⟨(7489/25600),(15039/51200),(151/400),(351/800)⟩ ⟨(15039/51200),(151/512),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0174 checked_Lemma22Part0175
def tree_Join0169 : Replay CertLeaf := .splitT tree_Lemma22Part0176 tree_Lemma22Part0177
theorem checked_Join0169 : tree_Join0169.check rationalOk ⟨(7489/25600),(151/512),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0176 tree_Lemma22Part0177 ⟨(7489/25600),(151/512),(351/800),(1/2)⟩ ⟨(7489/25600),(15039/51200),(351/800),(1/2)⟩ ⟨(15039/51200),(151/512),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0176 checked_Lemma22Part0177
def tree_Join0170 : Replay CertLeaf := .splitM tree_Join0168 tree_Join0169
theorem checked_Join0170 : tree_Join0170.check rationalOk ⟨(7489/25600),(151/512),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0168 tree_Join0169 ⟨(7489/25600),(151/512),(151/400),(1/2)⟩ ⟨(7489/25600),(151/512),(151/400),(351/800)⟩ ⟨(7489/25600),(151/512),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0168 checked_Join0169
def tree_Join0171 : Replay CertLeaf := .splitT tree_Join0167 tree_Join0170
theorem checked_Join0171 : tree_Join0171.check rationalOk ⟨(1857/6400),(151/512),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0167 tree_Join0170 ⟨(1857/6400),(151/512),(151/400),(1/2)⟩ ⟨(1857/6400),(7489/25600),(151/400),(1/2)⟩ ⟨(7489/25600),(151/512),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0167 checked_Join0170
end Lemniscate22
#print axioms Lemniscate22.checked_Join0171
