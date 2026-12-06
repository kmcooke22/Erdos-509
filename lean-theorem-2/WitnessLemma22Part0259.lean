import WitnessEndpoint
import Lemma22Part0259
import DenseClockReplay1800
import DenseClockReplay1824
import DenseClockReplay1836
import DenseClockReplay1860
import DenseClockReplay1884
import DenseClockReplay1896
import DenseClockReplay1920
import DenseClockReplay1932
import DenseClockReplay2184
import DenseClockReplay2196
import DenseClockReplay2220
import DenseClockReplay2244
import DenseClockReplay2268
import DenseClockReplay2280
import DenseClockReplay2304
import DenseClockReplay2328
import LensAreaReplay2497
import LensAreaReplay2561
import LensAreaReplay2625
import LensAreaReplay2881
import LensAreaReplay2945
import LensAreaReplay3009
import TailReplay0512
import TailReplay0576
import TailReplay0640
import TailReplay0704
import TailReplay0768
import TailReplay0832
import TailReplay0896
import TailReplay1664
import TailReplay1728
import TailReplay1792
import TailReplay1856
import TailReplay2304
import TailReplay2368
import TailReplay2880
import TailReplay2944

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (937/408) (8579337780800409/500000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(937/408),(8579337780800409/500000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (159/128) (337461765990933/500000000000000) (133134345527327/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1800 ⟨(159/128),(337461765990933/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(159/128),(133134345527327/200000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (2519/1088) (4453039956401417/250000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(2519/1088),(4453039956401417/250000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (2563/2048) (680372861212699/1000000000000000) (10520511573247/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1824 ⟨(2563/2048),(680372861212699/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2563/2048),(10520511573247/15625000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (937/604) (966302158652643/250000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(937/604),(966302158652643/250000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (731/512) (786052938156319/1000000000000000) (167216177332761/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2184 ⟨(731/512),(786052938156319/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(731/512),(167216177332761/200000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (937/800) (451839745818259/250000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(937/800),(451839745818259/250000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.tail (937/996) (1139845536436163/1000000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(937/996),(1139845536436163/1000000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (7557/4832) (3964041182130391/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(7557/4832),(3964041182130391/1000000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (2945/2048) (396168828068657/500000000000000) (105842677733627/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2196 ⟨(2945/2048),(396168828068657/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2945/2048),(105842677733627/125000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (7557/6400) (921071119253871/500000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(7557/6400),(921071119253871/500000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.tail (2519/2656) (578716142306019/500000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(2519/2656),(578716142306019/500000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (3809/1632) (3698106377894831/200000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(3809/1632),(3698106377894831/200000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (1291/1024) (10973321903/16000000000) (340517602488257/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1836 ⟨(1291/1024),(10973321903/16000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(1291/1024),(340517602488257/500000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (7679/3264) (2399342449926851/125000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(7679/3264),(2399342449926851/125000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (2601/2048) (691302938856679/1000000000000000) (688840785444771/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1860 ⟨(2601/2048),(691302938856679/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2601/2048),(688840785444771/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (3809/2416) (813080171296309/200000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(3809/2416),(813080171296309/200000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1483/1024) (199659715246393/250000000000000) (428776893945973/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2220 ⟨(1483/1024),(199659715246393/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(1483/1024),(428776893945973/500000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (3809/3200) (469398727411209/250000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(3809/3200),(469398727411209/250000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.tail (3809/3984) (146911297478383/125000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(3809/3984),(146911297478383/125000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (7679/4832) (2084676137874853/500000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(7679/4832),(2084676137874853/500000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (747/512) (40262903326521/50000000000000) (13578874242031/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2244 ⟨(747/512),(40262903326521/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(747/512),(13578874242031/15625000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (7679/6400) (191372987982729/100000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(7679/6400),(191372987982729/100000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.tail (7679/7968) (238684801742341/200000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(7679/7968),(238684801742341/200000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (645/272) (9962883450072091/500000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(645/272),(9962883450072091/500000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (655/512) (174195989100709/250000000000000) (348365593587989/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1884 ⟨(655/512),(174195989100709/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(655/512),(348365593587989/500000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (7801/3264) (20684635209689747/1000000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(7801/3264),(20684635209689747/1000000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (2639/2048) (10973059512139/15625000000000) (704708156610331/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1896 ⟨(2639/2048),(10973059512139/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2639/2048),(704708156610331/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (1935/1208) (2137980855145491/500000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(1935/1208),(2137980855145491/500000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (3009/2048) (811593779317349/1000000000000000) (440091498575961/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2268 ⟨(3009/2048),(811593779317349/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3009/2048),(440091498575961/500000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (387/320) (1950560280138671/1000000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(387/320),(1950560280138671/1000000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.tail (645/664) (242367484498441/200000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(645/664),(242367484498441/200000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (7801/4832) (4385297124980139/1000000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(7801/4832),(4385297124980139/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (1515/1024) (408973359485679/500000000000000) (178296324735841/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2280 ⟨(1515/1024),(408973359485679/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(1515/1024),(178296324735841/200000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (7801/6400) (397619898874967/200000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(7801/6400),(397619898874967/200000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.tail (7801/7968) (1230534937987249/1000000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(7801/7968),(1230534937987249/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (3931/1632) (21472404846552841/1000000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(3931/1632),(21472404846552841/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (1329/1024) (707778634985127/1000000000000000) (2784271417199/3906250000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1920 ⟨(1329/1024),(707778634985127/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1329/1024),(2784271417199/3906250000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (2641/1088) (11145088255611997/500000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(2641/1088),(11145088255611997/500000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (2677/2048) (713292575877071/1000000000000000) (360464499363201/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1932 ⟨(2677/2048),(713292575877071/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2677/2048),(360464499363201/500000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (3931/2416) (4497428222539061/1000000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(3931/2416),(4497428222539061/1000000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (3051/2048) (824317136654833/1000000000000000) (902947926411973/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2304 ⟨(3051/2048),(824317136654833/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3051/2048),(902947926411973/1000000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (3931/3200) (2026361163907471/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(3931/3200),(2026361163907471/1000000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.tail (3931/3984) (249904187723997/200000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(3931/3984),(249904187723997/200000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (7923/4832) (2306213243986571/500000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(7923/4832),(2306213243986571/500000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (3/2) (415352643916309/500000000000000) (114323265841727/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2328 ⟨(3/2),(415352643916309/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3/2),(114323265841727/125000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (7923/6400) (2065359192641227/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(7923/6400),(2065359192641227/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.tail (2641/2656) (126879987544567/100000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(2641/2656),(126879987544567/100000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.leaf (w0, w1))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.leaf (w2, w3)))) (.splitT (.splitM (.leaf (w4, w5)) (.leaf (w6, w7))) (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.leaf (w12, w13))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.leaf (w14, w15)))) (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23)))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.leaf (w24, w25))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.leaf (w26, w27)))) (.splitT (.splitM (.leaf (w28, w29)) (.leaf (w30, w31))) (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.leaf (w36, w37))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.leaf (w38, w39)))) (.splitT (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitM (.leaf (w44, w45)) (.leaf (w46, w47))))))

private theorem verified_witnesses : tree_Lemma22Part0259.checkWitness ⟨(937/1600),(499/800),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0259 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0259.AllLeaves (TimeAreaData Y) ⟨(937/1600),(499/800),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0259 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0259
