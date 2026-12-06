import WitnessEndpoint
import Lemma22Part0247
import DenseClockReplay0732
import DenseClockReplay0744
import DenseClockReplay0756
import DenseClockReplay0816
import DenseClockReplay0828
import DenseClockReplay0840
import DenseClockReplay0852
import DenseClockReplay0876
import DenseClockReplay0888
import DenseClockReplay0900
import DenseClockReplay0924
import DenseClockReplay0936
import DenseClockReplay0948
import DenseClockReplay0960
import DenseClockReplay0984
import DenseClockReplay0996
import DenseClockReplay1008
import DenseClockReplay1020
import DenseClockReplay1044
import DenseClockReplay1056
import DenseClockReplay1068
import DenseClockReplay1080
import DenseClockReplay1092
import DenseClockReplay1116
import DenseClockReplay1128
import DenseClockReplay1140
import DenseClockReplay1152
import LensAreaReplay1409
import LensAreaReplay1473
import LensAreaReplay1537
import LensAreaReplay1601
import LensAreaReplay1665
import LensAreaReplay1729
import LensAreaReplay1793
import LensAreaReplay1857
import TailReplay2240
import TailReplay2432
import TailReplay2624
import TailReplay2688
import TailReplay2880
import TailReplay2944
import TailReplay3136
import TailReplay3200
import TailReplay3328
import TailReplay3456

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (401/76) (3323757014065405279/500000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(401/76),(3323757014065405279/500000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (367/512) (379729910653087/1000000000000000) (326700674152603/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0732 ⟨(367/512),(379729910653087/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(367/512),(326700674152603/1000000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (1203/326) (34823526629580111/125000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(1203/326),(34823526629580111/125000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (781/1024) (50585967935381/125000000000000) (351065079316217/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(781/1024),(50585967935381/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(781/1024),(351065079316217/1000000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (1203/424) (50597135111517867/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(1203/424),(50597135111517867/1000000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (807/1024) (418547649460761/1000000000000000) (364850344762187/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(807/1024),(418547649460761/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(807/1024),(364850344762187/1000000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (19309/5216) (285181073223329619/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(19309/5216),(285181073223329619/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (1567/2048) (101504682222313/250000000000000) (3523807604637/10000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0828 ⟨(1567/2048),(101504682222313/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1567/2048),(3523807604637/10000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (19309/6784) (25757639593409653/500000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(19309/6784),(25757639593409653/500000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (1619/2048) (419882420004171/1000000000000000) (366187977136177/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(1619/2048),(419882420004171/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1619/2048),(366187977136177/1000000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (9685/1824) (444209134895392041/62500000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(9685/1824),(444209134895392041/62500000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (1477/2048) (191057149686299/500000000000000) (41125488304743/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0732 ⟨(1477/2048),(191057149686299/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1477/2048),(41125488304743/125000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (9685/2608) (291929955105866011/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(9685/2608),(291929955105866011/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (1571/2048) (407083774384541/1000000000000000) (44179348594523/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0828 ⟨(1571/2048),(407083774384541/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1571/2048),(44179348594523/125000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (9685/3392) (6556260507257007/125000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(9685/3392),(6556260507257007/125000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (203/256) (421217562664121/1000000000000000) (367527781477649/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(203/256),(421217562664121/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(203/256),(367527781477649/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (19431/5216) (298838550976956003/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(19431/5216),(298838550976956003/1000000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (197/256) (408415403903267/1000000000000000) (70950837423947/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(197/256),(408415403903267/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(197/256),(70950837423947/200000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (19431/6784) (53401852054817573/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(19431/6784),(53401852054817573/1000000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (1629/2048) (422553078884967/1000000000000000) (368869768734429/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(1629/2048),(422553078884967/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1629/2048),(368869768734429/1000000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (401/174) (68111079279781/3906250000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(401/174),(68111079279781/3906250000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (1669/2048) (4332508311969/10000000000000) (37968558181523/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0924 ⟨(1669/2048),(4332508311969/10000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1669/2048),(37968558181523/100000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (1203/620) (2103741559986193/250000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(1203/620),(2103741559986193/250000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (27/32) (449075411934043/1000000000000000) (49488429147961/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(27/32),(449075411934043/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(27/32),(49488429147961/125000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (19309/8352) (17693004517302511/1000000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(19309/8352),(17693004517302511/1000000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (837/1024) (434589774978511/1000000000000000) (381047716163221/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0936 ⟨(837/1024),(434589774978511/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(837/1024),(381047716163221/1000000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (19309/9920) (4259547876114911/500000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(19309/9920),(4259547876114911/500000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (1733/2048) (351889868097/781250000000) (198648697274941/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0996 ⟨(1733/2048),(351889868097/781250000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1733/2048),(198648697274941/500000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (1203/718) (619340574257473/125000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(1203/718),(619340574257473/125000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (1791/2048) (466035067896039/1000000000000000) (82720404491519/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(1791/2048),(466035067896039/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1791/2048),(82720404491519/200000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (401/272) (3313138959745997/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(401/272),(3313138959745997/1000000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (465/512) (484687230969297/1000000000000000) (27090792492569/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(465/512),(484687230969297/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(465/512),(27090792492569/62500000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (19309/11488) (5007623052899317/1000000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(19309/11488),(5007623052899317/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (1797/2048) (467653732654597/1000000000000000) (415308177755713/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(1797/2048),(467653732654597/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1797/2048),(415308177755713/1000000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (19309/13056) (3344243230477497/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(19309/13056),(3344243230477497/1000000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (1865/2048) (243021041817713/500000000000000) (86982228914333/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(1865/2048),(243021041817713/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1865/2048),(86982228914333/200000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (9685/4176) (4488337002209707/250000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(9685/4176),(4488337002209707/250000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (1679/2048) (43592910693769/100000000000000) (382412145657029/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0936 ⟨(1679/2048),(43592910693769/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1679/2048),(382412145657029/1000000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (1937/992) (4312256898379211/500000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(1937/992),(4312256898379211/500000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (1739/2048) (113007977522691/250000000000000) (12467767581327/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0996 ⟨(1739/2048),(113007977522691/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1739/2048),(12467767581327/31250000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (2159/928) (113859514508711/6250000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(2159/928),(113859514508711/6250000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (421/512) (437268828553771/1000000000000000) (47972360225299/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0948 ⟨(421/512),(437268828553771/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(421/512),(47972360225299/125000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (19431/9920) (2182809079561269/250000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(19431/9920),(2182809079561269/250000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (109/128) (453376424187801/1000000000000000) (200181947794337/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1008 ⟨(109/128),(453376424187801/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(109/128),(200181947794337/500000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (9685/5744) (632635784388313/125000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(9685/5744),(632635784388313/125000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (901/1024) (234501543976409/500000000000000) (416732826642673/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(901/1024),(234501543976409/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(901/1024),(416732826642673/1000000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (9685/6528) (421954939125613/125000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(9685/6528),(421954939125613/125000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (1871/2048) (121917124309179/250000000000000) (27291560435157/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(1871/2048),(121917124309179/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1871/2048),(27291560435157/62500000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (19431/11488) (639390036287803/125000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(19431/11488),(639390036287803/125000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (113/128) (470622878251223/1000000000000000) (52305730998909/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(113/128),(470622878251223/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(113/128),(52305730998909/125000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (381/256) (3407330548780993/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(381/256),(3407330548780993/1000000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (1877/2048) (489295557552959/1000000000000000) (6850356403287/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(1877/2048),(489295557552959/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1877/2048),(6850356403287/15625000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (4873/912) (7598986508416324211/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(4873/912),(7598986508416324211/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (743/1024) (384499764830187/1000000000000000) (331313230610613/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(743/1024),(384499764830187/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(743/1024),(331313230610613/1000000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (4873/1304) (38238830063542841/125000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(4873/1304),(38238830063542841/125000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (1581/2048) (409747393242739/1000000000000000) (356075665276899/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(1581/2048),(409747393242739/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1581/2048),(356075665276899/1000000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (4873/1696) (5437089099281643/100000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(4873/1696),(5437089099281643/100000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (1633/2048) (211810880899037/500000000000000) (46243117203389/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(1633/2048),(211810880899037/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1633/2048),(46243117203389/125000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (19553/5216) (12526003712745997/40000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(19553/5216),(12526003712745997/40000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (793/1024) (205539871910649/500000000000000) (357399233766989/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(793/1024),(205539871910649/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(793/1024),(357399233766989/1000000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (19553/6784) (55357514273440213/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(19553/6784),(55357514273440213/1000000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (819/1024) (212478977039107/500000000000000) (371290881876713/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0900 ⟨(819/1024),(212478977039107/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(819/1024),(371290881876713/1000000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (3269/608) (8124635365824411303/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(3269/608),(8124635365824411303/1000000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (1495/2048) (96721578744779/250000000000000) (41703587904737/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0756 ⟨(1495/2048),(96721578744779/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1495/2048),(41703587904737/125000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (9807/3392) (28181020492555717/500000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(9807/3392),(28181020492555717/500000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (1591/2048) (412412457060257/1000000000000000) (573959845081/1600000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(1591/2048),(412412457060257/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1591/2048),(573959845081/1600000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (19675/6784) (459078368051871/8000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(19675/6784),(459078368051871/8000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (399/512) (413745534383907/1000000000000000) (360052684135041/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(399/512),(413745534383907/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(399/512),(360052684135041/1000000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (4873/2088) (18485583823534671/1000000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(4873/2088),(18485583823534671/1000000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (1689/2048) (438608941309367/1000000000000000) (77029587231567/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0948 ⟨(1689/2048),(438608941309367/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1689/2048),(77029587231567/200000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (4873/2480) (2209819864677327/250000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(4873/2480),(2209819864677327/250000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (1749/2048) (227360673738767/500000000000000) (401761689736351/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1008 ⟨(1749/2048),(227360673738767/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1749/2048),(401761689736351/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (19553/8352) (4689397428315879/250000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(19553/8352),(4689397428315879/250000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (1695/2048) (440217595012633/1000000000000000) (193396938887331/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0948 ⟨(1695/2048),(440217595012633/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1695/2048),(193396938887331/500000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (19553/9920) (8948659559917199/1000000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(19553/9920),(8948659559917199/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (877/1024) (228033340743369/500000000000000) (10079048933087/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1008 ⟨(877/1024),(228033340743369/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(877/1024),(10079048933087/25000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (4873/2872) (1292432798120643/250000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(4873/2872),(1292432798120643/250000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (1813/2048) (235986587645697/500000000000000) (209938124958563/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(1813/2048),(235986587645697/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1813/2048),(209938124958563/500000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (4873/3264) (3439319104995703/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(4873/3264),(3439319104995703/1000000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (941/1024) (490651937190407/1000000000000000) (439890767340487/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(941/1024),(490651937190407/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(941/1024),(439890767340487/1000000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (19553/11488) (1044985028140841/200000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(19553/11488),(1044985028140841/200000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (1819/2048) (94718820048577/200000000000000) (52699526589309/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(1819/2048),(94718820048577/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1819/2048),(52699526589309/125000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (19553/13056) (1735803987408909/500000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(19553/13056),(1735803987408909/500000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (59/64) (246140095218789/500000000000000) (11041401086323/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(59/64),(246140095218789/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(59/64),(11041401086323/25000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (3269/1392) (19033598030221919/1000000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(3269/1392),(19033598030221919/1000000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (425/512) (220779286755109/500000000000000) (388168073140697/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(425/512),(220779286755109/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(425/512),(388168073140697/1000000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (9807/4960) (9059393165853213/1000000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(9807/4960),(9059393165853213/1000000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (55/64) (28605101662649/62500000000000) (404845560741277/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1020 ⟨(55/64),(28605101662649/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(55/64),(404845560741277/1000000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (19675/8352) (1207104229254667/62500000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(19675/8352),(1207104229254667/62500000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (1705/2048) (442899947913901/1000000000000000) (194772312031483/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(1705/2048),(442899947913901/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1705/2048),(194772312031483/500000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (3935/1984) (9171497025222369/1000000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(3935/1984),(9171497025222369/1000000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (1765/2048) (28689241849127/62500000000000) (406251313400083/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1020 ⟨(1765/2048),(28689241849127/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1765/2048),(406251313400083/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (9807/5744) (1056141671956181/200000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(9807/5744),(1056141671956181/200000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (57/64) (474945346639249/1000000000000000) (423032430845361/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(57/64),(474945346639249/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(57/64),(423032430845361/1000000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (3269/2176) (3504199977638801/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(3269/2176),(3504199977638801/1000000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (1893/2048) (98727513625187/200000000000000) (443130229249291/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(1893/2048),(98727513625187/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1893/2048),(443130229249291/1000000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (19675/11488) (1067417428196933/200000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(19675/11488),(1067417428196933/200000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (915/1024) (47656741540491/100000000000000) (212379705647509/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(915/1024),(47656741540491/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(915/1024),(212379705647509/500000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (19675/13056) (1381678890359/390625000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(19675/13056),(1381678890359/390625000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (1899/2048) (247633511888823/500000000000000) (55612877520717/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(1899/2048),(247633511888823/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1899/2048),(55612877520717/125000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.splitT (.splitM (.leaf (w2, w3)) (.leaf (w4, w5))) (.splitM (.leaf (w6, w7)) (.leaf (w8, w9))))) (.splitM (.leaf (w10, w11)) (.splitT (.splitM (.leaf (w12, w13)) (.leaf (w14, w15))) (.splitM (.leaf (w16, w17)) (.leaf (w18, w19)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w20, w21)) (.leaf (w22, w23))) (.splitM (.leaf (w24, w25)) (.leaf (w26, w27)))) (.splitT (.splitM (.leaf (w28, w29)) (.leaf (w30, w31))) (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))))) (.splitM (.splitT (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))) (.splitM (.leaf (w40, w41)) (.leaf (w42, w43)))) (.splitT (.splitM (.leaf (w44, w45)) (.leaf (w46, w47))) (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))))))) (.splitM (.splitT (.splitM (.leaf (w52, w53)) (.splitT (.splitM (.leaf (w54, w55)) (.leaf (w56, w57))) (.splitM (.leaf (w58, w59)) (.leaf (w60, w61))))) (.splitM (.leaf (w62, w63)) (.splitT (.leaf (w64, w65)) (.leaf (w66, w67))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w68, w69)) (.leaf (w70, w71))) (.splitM (.leaf (w72, w73)) (.leaf (w74, w75)))) (.splitT (.splitM (.leaf (w76, w77)) (.leaf (w78, w79))) (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))))) (.splitM (.splitT (.splitM (.leaf (w84, w85)) (.leaf (w86, w87))) (.splitM (.leaf (w88, w89)) (.leaf (w90, w91)))) (.splitT (.splitM (.leaf (w92, w93)) (.leaf (w94, w95))) (.splitM (.leaf (w96, w97)) (.leaf (w98, w99)))))))

private theorem verified_witnesses : tree_Lemma22Part0247.checkWitness ⟨(1203/3200),(2467/6400),(1/100),(51/200)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0247 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0247.AllLeaves (TimeAreaData Y) ⟨(1203/3200),(2467/6400),(1/100),(51/200)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0247 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0247
