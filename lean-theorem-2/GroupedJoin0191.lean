import ReplayJoin
import Lemma22Part0189
import Lemma22Part0190
import Lemma22Part0191
import Lemma22Part0192
import Lemma22Part0193
import Lemma22Part0194
import Lemma22Part0195
import Lemma22Part0196

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0185 : Replay CertLeaf := .splitT tree_Lemma22Part0190 tree_Lemma22Part0191
theorem checked_Join0185 : tree_Join0185.check rationalOk ⟨(959/3200),(7733/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0190 tree_Lemma22Part0191 ⟨(959/3200),(7733/25600),(151/400),(351/800)⟩ ⟨(959/3200),(3081/10240),(151/400),(351/800)⟩ ⟨(3081/10240),(7733/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0190 checked_Lemma22Part0191
def tree_Join0186 : Replay CertLeaf := .splitT tree_Lemma22Part0192 tree_Lemma22Part0193
theorem checked_Join0186 : tree_Join0186.check rationalOk ⟨(959/3200),(7733/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0192 tree_Lemma22Part0193 ⟨(959/3200),(7733/25600),(351/800),(1/2)⟩ ⟨(959/3200),(3081/10240),(351/800),(1/2)⟩ ⟨(3081/10240),(7733/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0192 checked_Lemma22Part0193
def tree_Join0187 : Replay CertLeaf := .splitM tree_Join0185 tree_Join0186
theorem checked_Join0187 : tree_Join0187.check rationalOk ⟨(959/3200),(7733/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0185 tree_Join0186 ⟨(959/3200),(7733/25600),(151/400),(1/2)⟩ ⟨(959/3200),(7733/25600),(151/400),(351/800)⟩ ⟨(959/3200),(7733/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0185 checked_Join0186
def tree_Join0188 : Replay CertLeaf := .splitT tree_Lemma22Part0195 tree_Lemma22Part0196
theorem checked_Join0188 : tree_Join0188.check rationalOk ⟨(7733/25600),(3897/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0195 tree_Lemma22Part0196 ⟨(7733/25600),(3897/12800),(351/800),(1/2)⟩ ⟨(7733/25600),(15527/51200),(351/800),(1/2)⟩ ⟨(15527/51200),(3897/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0195 checked_Lemma22Part0196
def tree_Join0189 : Replay CertLeaf := .splitM tree_Lemma22Part0194 tree_Join0188
theorem checked_Join0189 : tree_Join0189.check rationalOk ⟨(7733/25600),(3897/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0194 tree_Join0188 ⟨(7733/25600),(3897/12800),(151/400),(1/2)⟩ ⟨(7733/25600),(3897/12800),(151/400),(351/800)⟩ ⟨(7733/25600),(3897/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0194 checked_Join0188
def tree_Join0190 : Replay CertLeaf := .splitT tree_Join0187 tree_Join0189
theorem checked_Join0190 : tree_Join0190.check rationalOk ⟨(959/3200),(3897/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0187 tree_Join0189 ⟨(959/3200),(3897/12800),(151/400),(1/2)⟩ ⟨(959/3200),(7733/25600),(151/400),(1/2)⟩ ⟨(7733/25600),(3897/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0187 checked_Join0189
def tree_Join0191 : Replay CertLeaf := .splitM tree_Lemma22Part0189 tree_Join0190
theorem checked_Join0191 : tree_Join0191.check rationalOk ⟨(959/3200),(3897/12800),(51/200),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0189 tree_Join0190 ⟨(959/3200),(3897/12800),(51/200),(1/2)⟩ ⟨(959/3200),(3897/12800),(51/200),(151/400)⟩ ⟨(959/3200),(3897/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0189 checked_Join0190
end Lemniscate22
#print axioms Lemniscate22.checked_Join0191
