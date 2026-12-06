import ReplayJoin
import Lemma22Part0250
import Lemma22Part0251
import Lemma22Part0252
import Lemma22Part0253
import Lemma22Part0254
import Lemma22Part0255
import Lemma22Part0256
import Lemma22Part0257

set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2200000
namespace Lemniscate22
def tree_Join0249 : Replay CertLeaf := .splitT tree_Lemma22Part0250 tree_Lemma22Part0251
theorem checked_Join0249 : tree_Join0249.check rationalOk ⟨(79/200),(53/128),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0250 tree_Lemma22Part0251 ⟨(79/200),(53/128),(1/100),(1/2)⟩ ⟨(79/200),(2589/6400),(1/100),(1/2)⟩ ⟨(2589/6400),(53/128),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0250 checked_Lemma22Part0251
def tree_Join0250 : Replay CertLeaf := .splitT tree_Lemma22Part0252 tree_Lemma22Part0253
theorem checked_Join0250 : tree_Join0250.check rationalOk ⟨(53/128),(693/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0252 tree_Lemma22Part0253 ⟨(53/128),(693/1600),(1/100),(1/2)⟩ ⟨(53/128),(2711/6400),(1/100),(1/2)⟩ ⟨(2711/6400),(693/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0252 checked_Lemma22Part0253
def tree_Join0251 : Replay CertLeaf := .splitT tree_Join0249 tree_Join0250
theorem checked_Join0251 : tree_Join0251.check rationalOk ⟨(79/200),(693/1600),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0249 tree_Join0250 ⟨(79/200),(693/1600),(1/100),(1/2)⟩ ⟨(79/200),(53/128),(1/100),(1/2)⟩ ⟨(53/128),(693/1600),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0249 checked_Join0250
def tree_Join0252 : Replay CertLeaf := .splitT tree_Lemma22Part0254 tree_Lemma22Part0255
theorem checked_Join0252 : tree_Join0252.check rationalOk ⟨(693/1600),(377/800),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0254 tree_Lemma22Part0255 ⟨(693/1600),(377/800),(1/100),(1/2)⟩ ⟨(693/1600),(1447/3200),(1/100),(1/2)⟩ ⟨(1447/3200),(377/800),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0254 checked_Lemma22Part0255
def tree_Join0253 : Replay CertLeaf := .splitT tree_Join0251 tree_Join0252
theorem checked_Join0253 : tree_Join0253.check rationalOk ⟨(79/200),(377/800),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0251 tree_Join0252 ⟨(79/200),(377/800),(1/100),(1/2)⟩ ⟨(79/200),(693/1600),(1/100),(1/2)⟩ ⟨(693/1600),(377/800),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0251 checked_Join0252
def tree_Join0254 : Replay CertLeaf := .splitT tree_Lemma22Part0256 tree_Lemma22Part0257
theorem checked_Join0254 : tree_Join0254.check rationalOk ⟨(377/800),(219/400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Lemma22Part0256 tree_Lemma22Part0257 ⟨(377/800),(219/400),(1/100),(1/2)⟩ ⟨(377/800),(163/320),(1/100),(1/2)⟩ ⟨(163/320),(219/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Lemma22Part0256 checked_Lemma22Part0257
def tree_Join0255 : Replay CertLeaf := .splitT tree_Join0253 tree_Join0254
theorem checked_Join0255 : tree_Join0255.check rationalOk ⟨(79/200),(219/400),(1/100),(1/2)⟩ = true := by
  exact Replay.check_joinT rationalOk tree_Join0253 tree_Join0254 ⟨(79/200),(219/400),(1/100),(1/2)⟩ ⟨(79/200),(377/800),(1/100),(1/2)⟩ ⟨(377/800),(219/400),(1/100),(1/2)⟩
    (by decide +kernel) (by decide +kernel) checked_Join0253 checked_Join0254
end Lemniscate22
#print axioms Lemniscate22.checked_Join0255
