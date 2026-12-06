import ReplayJoin
import Lemma22Part0178
import Lemma22Part0179
import Lemma22Part0180
import Lemma22Part0181
import Lemma22Part0182
import Lemma22Part0183
import Lemma22Part0184
import Lemma22Part0185
import Lemma22Part0186
import Lemma22Part0187

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0173 : Replay CertLeaf := .splitT tree_Lemma22Part0178 tree_Lemma22Part0179
theorem checked_Join0173 : tree_Join0173.check rationalOk ⟨(151/512),(959/3200),(51/200),(151/400)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0178 tree_Lemma22Part0179 ⟨(151/512),(959/3200),(51/200),(151/400)⟩ ⟨(151/512),(7611/25600),(51/200),(151/400)⟩ ⟨(7611/25600),(959/3200),(51/200),(151/400)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0178 checked_Lemma22Part0179
def tree_Join0174 : Replay CertLeaf := .splitT tree_Lemma22Part0180 tree_Lemma22Part0181
theorem checked_Join0174 : tree_Join0174.check rationalOk ⟨(151/512),(7611/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0180 tree_Lemma22Part0181 ⟨(151/512),(7611/25600),(151/400),(351/800)⟩ ⟨(151/512),(15161/51200),(151/400),(351/800)⟩ ⟨(15161/51200),(7611/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0180 checked_Lemma22Part0181
def tree_Join0175 : Replay CertLeaf := .splitT tree_Lemma22Part0182 tree_Lemma22Part0183
theorem checked_Join0175 : tree_Join0175.check rationalOk ⟨(151/512),(7611/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0182 tree_Lemma22Part0183 ⟨(151/512),(7611/25600),(351/800),(1/2)⟩ ⟨(151/512),(15161/51200),(351/800),(1/2)⟩ ⟨(15161/51200),(7611/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0182 checked_Lemma22Part0183
def tree_Join0176 : Replay CertLeaf := .splitM tree_Join0174 tree_Join0175
theorem checked_Join0176 : tree_Join0176.check rationalOk ⟨(151/512),(7611/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0174 tree_Join0175 ⟨(151/512),(7611/25600),(151/400),(1/2)⟩ ⟨(151/512),(7611/25600),(151/400),(351/800)⟩ ⟨(151/512),(7611/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0174 checked_Join0175
def tree_Join0177 : Replay CertLeaf := .splitT tree_Lemma22Part0184 tree_Lemma22Part0185
theorem checked_Join0177 : tree_Join0177.check rationalOk ⟨(7611/25600),(959/3200),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0184 tree_Lemma22Part0185 ⟨(7611/25600),(959/3200),(151/400),(351/800)⟩ ⟨(7611/25600),(15283/51200),(151/400),(351/800)⟩ ⟨(15283/51200),(959/3200),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0184 checked_Lemma22Part0185
def tree_Join0178 : Replay CertLeaf := .splitT tree_Lemma22Part0186 tree_Lemma22Part0187
theorem checked_Join0178 : tree_Join0178.check rationalOk ⟨(7611/25600),(959/3200),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0186 tree_Lemma22Part0187 ⟨(7611/25600),(959/3200),(351/800),(1/2)⟩ ⟨(7611/25600),(15283/51200),(351/800),(1/2)⟩ ⟨(15283/51200),(959/3200),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0186 checked_Lemma22Part0187
def tree_Join0179 : Replay CertLeaf := .splitM tree_Join0177 tree_Join0178
theorem checked_Join0179 : tree_Join0179.check rationalOk ⟨(7611/25600),(959/3200),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0177 tree_Join0178 ⟨(7611/25600),(959/3200),(151/400),(1/2)⟩ ⟨(7611/25600),(959/3200),(151/400),(351/800)⟩ ⟨(7611/25600),(959/3200),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0177 checked_Join0178
def tree_Join0180 : Replay CertLeaf := .splitT tree_Join0176 tree_Join0179
theorem checked_Join0180 : tree_Join0180.check rationalOk ⟨(151/512),(959/3200),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0176 tree_Join0179 ⟨(151/512),(959/3200),(151/400),(1/2)⟩ ⟨(151/512),(7611/25600),(151/400),(1/2)⟩ ⟨(7611/25600),(959/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0176 checked_Join0179
def tree_Join0181 : Replay CertLeaf := .splitM tree_Join0173 tree_Join0180
theorem checked_Join0181 : tree_Join0181.check rationalOk ⟨(151/512),(959/3200),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0173 tree_Join0180 ⟨(151/512),(959/3200),(51/200),(1/2)⟩ ⟨(151/512),(959/3200),(51/200),(151/400)⟩ ⟨(151/512),(959/3200),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0173 checked_Join0180
end Lemniscate22
#print axioms Lemniscate22.checked_Join0181
