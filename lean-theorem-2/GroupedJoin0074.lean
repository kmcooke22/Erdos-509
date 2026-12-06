import ReplayJoin
import Lemma22Part0070
import Lemma22Part0071
import Lemma22Part0072
import Lemma22Part0073
import Lemma22Part0074
import Lemma22Part0075
import Lemma22Part0076
import Lemma22Part0077
import Lemma22Part0078
import Lemma22Part0079

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0066 : Replay CertLeaf := .splitT tree_Lemma22Part0070 tree_Lemma22Part0071
theorem checked_Join0066 : tree_Join0066.check rationalOk ⟨(837/3200),(6757/25600),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0070 tree_Lemma22Part0071 ⟨(837/3200),(6757/25600),(151/400),(351/800)⟩ ⟨(837/3200),(13453/51200),(151/400),(351/800)⟩ ⟨(13453/51200),(6757/25600),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0070 checked_Lemma22Part0071
def tree_Join0067 : Replay CertLeaf := .splitT tree_Lemma22Part0072 tree_Lemma22Part0073
theorem checked_Join0067 : tree_Join0067.check rationalOk ⟨(837/3200),(6757/25600),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0072 tree_Lemma22Part0073 ⟨(837/3200),(6757/25600),(351/800),(1/2)⟩ ⟨(837/3200),(13453/51200),(351/800),(1/2)⟩ ⟨(13453/51200),(6757/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0072 checked_Lemma22Part0073
def tree_Join0068 : Replay CertLeaf := .splitM tree_Join0066 tree_Join0067
theorem checked_Join0068 : tree_Join0068.check rationalOk ⟨(837/3200),(6757/25600),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0066 tree_Join0067 ⟨(837/3200),(6757/25600),(151/400),(1/2)⟩ ⟨(837/3200),(6757/25600),(151/400),(351/800)⟩ ⟨(837/3200),(6757/25600),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0066 checked_Join0067
def tree_Join0069 : Replay CertLeaf := .splitT tree_Lemma22Part0074 tree_Lemma22Part0075
theorem checked_Join0069 : tree_Join0069.check rationalOk ⟨(6757/25600),(3409/12800),(151/400),(351/800)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0074 tree_Lemma22Part0075 ⟨(6757/25600),(3409/12800),(151/400),(351/800)⟩ ⟨(6757/25600),(543/2048),(151/400),(351/800)⟩ ⟨(543/2048),(3409/12800),(151/400),(351/800)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0074 checked_Lemma22Part0075
def tree_Join0070 : Replay CertLeaf := .splitM tree_Lemma22Part0076 tree_Lemma22Part0077
theorem checked_Join0070 : tree_Join0070.check rationalOk ⟨(6757/25600),(543/2048),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0076 tree_Lemma22Part0077 ⟨(6757/25600),(543/2048),(351/800),(1/2)⟩ ⟨(6757/25600),(543/2048),(351/800),(751/1600)⟩ ⟨(6757/25600),(543/2048),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0076 checked_Lemma22Part0077
def tree_Join0071 : Replay CertLeaf := .splitM tree_Lemma22Part0078 tree_Lemma22Part0079
theorem checked_Join0071 : tree_Join0071.check rationalOk ⟨(543/2048),(3409/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Lemma22Part0078 tree_Lemma22Part0079 ⟨(543/2048),(3409/12800),(351/800),(1/2)⟩ ⟨(543/2048),(3409/12800),(351/800),(751/1600)⟩ ⟨(543/2048),(3409/12800),(751/1600),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0078 checked_Lemma22Part0079
def tree_Join0072 : Replay CertLeaf := .splitT tree_Join0070 tree_Join0071
theorem checked_Join0072 : tree_Join0072.check rationalOk ⟨(6757/25600),(3409/12800),(351/800),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0070 tree_Join0071 ⟨(6757/25600),(3409/12800),(351/800),(1/2)⟩ ⟨(6757/25600),(543/2048),(351/800),(1/2)⟩ ⟨(543/2048),(3409/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0070 checked_Join0071
def tree_Join0073 : Replay CertLeaf := .splitM tree_Join0069 tree_Join0072
theorem checked_Join0073 : tree_Join0073.check rationalOk ⟨(6757/25600),(3409/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinM rationalOk tree_Join0069 tree_Join0072 ⟨(6757/25600),(3409/12800),(151/400),(1/2)⟩ ⟨(6757/25600),(3409/12800),(151/400),(351/800)⟩ ⟨(6757/25600),(3409/12800),(351/800),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0069 checked_Join0072
def tree_Join0074 : Replay CertLeaf := .splitT tree_Join0068 tree_Join0073
theorem checked_Join0074 : tree_Join0074.check rationalOk ⟨(837/3200),(3409/12800),(151/400),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0068 tree_Join0073 ⟨(837/3200),(3409/12800),(151/400),(1/2)⟩ ⟨(837/3200),(6757/25600),(151/400),(1/2)⟩ ⟨(6757/25600),(3409/12800),(151/400),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0068 checked_Join0073
end Lemniscate22
#print axioms Lemniscate22.checked_Join0074
