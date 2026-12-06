import WitnessEndpoint
import Lemma22Part0254
import DenseClockReplay1056
import DenseClockReplay1068
import DenseClockReplay1080
import DenseClockReplay1092
import DenseClockReplay1104
import DenseClockReplay1116
import DenseClockReplay1176
import DenseClockReplay1188
import DenseClockReplay1200
import DenseClockReplay1212
import DenseClockReplay1224
import DenseClockReplay1236
import DenseClockReplay1248
import DenseClockReplay1308
import DenseClockReplay1320
import DenseClockReplay1332
import DenseClockReplay1344
import DenseClockReplay1356
import DenseClockReplay1368
import DenseClockReplay1380
import DenseClockReplay1476
import DenseClockReplay1488
import DenseClockReplay1500
import DenseClockReplay1512
import DenseClockReplay1524
import DenseClockReplay1536
import DenseClockReplay1548
import DenseClockReplay1656
import DenseClockReplay1668
import DenseClockReplay1680
import DenseClockReplay1692
import DenseClockReplay1704
import DenseClockReplay1716
import DenseClockReplay1728
import DenseClockReplay1740
import DenseClockReplay1872
import DenseClockReplay1884
import DenseClockReplay1896
import DenseClockReplay1908
import DenseClockReplay1920
import DenseClockReplay1932
import DenseClockReplay1944
import DenseClockReplay1956
import DenseClockReplay1968
import DenseClockReplay2004
import DenseClockReplay2016
import DenseClockReplay2028
import DenseClockReplay2040
import DenseClockReplay2136
import DenseClockReplay2148
import DenseClockReplay2160
import DenseClockReplay2172
import DenseClockReplay2184
import DenseClockReplay2196
import DenseClockReplay2208
import DenseClockReplay2220
import DenseClockReplay2232
import DenseClockReplay2280
import DenseClockReplay2292
import DenseClockReplay2304
import DenseClockReplay2316
import DenseClockReplay2328
import DenseClockReplay2340
import DenseClockReplay2352
import DenseClockReplay2436
import DenseClockReplay2448
import DenseClockReplay2460
import LensAreaReplay1729
import LensAreaReplay1793
import LensAreaReplay1857
import LensAreaReplay1921
import LensAreaReplay2049
import LensAreaReplay2113
import LensAreaReplay2177
import LensAreaReplay2241
import LensAreaReplay2369
import LensAreaReplay2433
import LensAreaReplay2561
import LensAreaReplay2625
import LensAreaReplay2689
import LensAreaReplay2753
import LensAreaReplay2817
import LensAreaReplay2881
import LensAreaReplay2945
import LensAreaReplay3009
import LensAreaReplay3073
import LensAreaReplay3137
import LensAreaReplay3201
import TailReplay0000
import TailReplay0064
import TailReplay0128
import TailReplay0192
import TailReplay0384
import TailReplay0448
import TailReplay0512
import TailReplay0576
import TailReplay0832
import TailReplay0896
import TailReplay0960
import TailReplay1024
import TailReplay1216
import TailReplay1280
import TailReplay1344
import TailReplay1600
import TailReplay1664
import TailReplay1728
import TailReplay2048
import TailReplay2112
import TailReplay2432
import TailReplay2496
import TailReplay2880
import TailReplay3264

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (693/212) (5997665018835729/50000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(693/212),(5997665018835729/50000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (7/8) (116576200728633/250000000000000) (413886123185591/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(7/8),(116576200728633/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(7/8),(413886123185591/1000000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (11149/3392) (124346184303382603/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(11149/3392),(124346184303382603/1000000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (1801/2048) (93746636554691/200000000000000) (416447688701/1000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(1801/2048),(93746636554691/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1801/2048),(416447688701/1000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (693/310) (1518539933874199/100000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(693/310),(1518539933874199/100000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (1913/2048) (124767914508667/250000000000000) (449055650365071/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(1913/2048),(124767914508667/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1913/2048),(449055650365071/1000000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (231/136) (1297100147219991/250000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(231/136),(1297100147219991/250000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (513/512) (537049081661207/1000000000000000) (491576439418801/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨(513/512),(537049081661207/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(513/512),(491576439418801/1000000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (22237/13056) (2618555055671059/500000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(22237/13056),(2618555055671059/500000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (2057/2048) (269211151493489/500000000000000) (3852750167949/7812500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(2057/2048),(269211151493489/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2057/2048),(3852750167949/7812500000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (11149/4960) (7781771332877359/500000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(11149/4960),(7781771332877359/500000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (1923/2048) (250895736768927/500000000000000) (226017884020883/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(1923/2048),(250895736768927/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1923/2048),(226017884020883/500000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (11149/6528) (5286276926478169/1000000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(11149/6528),(5286276926478169/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (2063/2048) (108014168994761/200000000000000) (30940447184093/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(2063/2048),(108014168994761/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2063/2048),(30940447184093/62500000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (7453/4352) (1333976331855949/250000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(7453/4352),(1333976331855949/250000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (517/512) (541445195721241/1000000000000000) (248315074163141/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(517/512),(541445195721241/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(517/512),(248315074163141/500000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (5605/1696) (25779988549297501/200000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(5605/1696),(25779988549297501/200000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1811/2048) (235716502447/500000000000) (419303773575999/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(1811/2048),(235716502447/500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1811/2048),(419303773575999/1000000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (11271/3392) (6681023359554621/50000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(11271/3392),(6681023359554621/50000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (455/512) (118466078718461/250000000000000) (105470810947809/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(455/512),(118466078718461/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(455/512),(105470810947809/250000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (1121/496) (7975551215528119/500000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(1121/496),(7975551215528119/500000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (1933/2048) (504513153739137/1000000000000000) (455027644852669/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(1933/2048),(504513153739137/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1933/2048),(455027644852669/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (5605/3264) (215439985904773/40000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(5605/3264),(215439985904773/40000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (1037/1024) (67886887275943/125000000000000) (498534224272847/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(1037/1024),(67886887275943/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1037/1024),(498534224272847/1000000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (11271/4960) (16348313120630363/1000000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(11271/4960),(16348313120630363/1000000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (243/256) (507509171601659/1000000000000000) (458332431126503/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(243/256),(507509171601659/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(243/256),(458332431126503/1000000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (221/128) (1097520716663703/200000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(221/128),(1097520716663703/200000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (521/512) (54584659607553/100000000000000) (501718630470771/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1344 ⟨(521/512),(54584659607553/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(521/512),(501718630470771/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (63/46) (335899103121649/125000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(63/46),(335899103121649/125000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (553/512) (116251059811267/200000000000000) (271873801692241/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1476 ⟨(553/512),(116251059811267/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(553/512),(271873801692241/500000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (693/604) (1723002900954611/1000000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(693/604),(1723002900954611/1000000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (1199/1024) (633383767242499/1000000000000000) (609505710339373/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1656 ⟨(1199/1024),(633383767242499/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1199/1024),(609505710339373/1000000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (22237/19328) (866956520124419/500000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(22237/19328),(866956520124419/500000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (601/512) (158769910274691/250000000000000) (611729826445239/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1668 ⟨(601/512),(158769910274691/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(601/512),(611729826445239/1000000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (11149/8096) (1363996616215049/500000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(11149/8096),(1363996616215049/500000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (2223/2048) (584315209843211/1000000000000000) (547474891510353/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1476 ⟨(2223/2048),(584315209843211/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2223/2048),(547474891510353/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (11149/9664) (1744892263082831/1000000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(11149/9664),(1744892263082831/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (1205/1024) (127355289928703/200000000000000) (38372551089689/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1668 ⟨(1205/1024),(127355289928703/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1205/1024),(38372551089689/62500000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (22359/19328) (877970503448483/500000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(22359/19328),(877970503448483/500000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (151/128) (638474196656173/1000000000000000) (616198726163353/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1680 ⟨(151/128),(638474196656173/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(151/128),(616198726163353/1000000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (693/653) (1450456217792217/1000000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(693/653),(1450456217792217/1000000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (327/256) (695629162198391/1000000000000000) (695062915170917/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1872 ⟨(327/256),(695629162198391/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(327/256),(695062915170917/1000000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (77/78) (125072780867381/100000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(77/78),(125072780867381/100000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (685/512) (731656993785581/1000000000000000) (748640449681757/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2004 ⟨(685/512),(731656993785581/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(685/512),(748640449681757/1000000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (22237/20896) (145894938575181/100000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(22237/20896),(145894938575181/100000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (2623/2048) (174412591780477/250000000000000) (697984908075517/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1884 ⟨(2623/2048),(174412591780477/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2623/2048),(697984908075517/1000000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (22237/22464) (125753887936033/100000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(22237/22464),(125753887936033/100000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (2747/2048) (733705356238361/1000000000000000) (751785091543561/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2004 ⟨(2747/2048),(733705356238361/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2747/2048),(751785091543561/1000000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (693/751) (1099555421034899/1000000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(693/751),(1099555421034899/1000000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (2875/2048) (385725699965417/500000000000000) (162355312658383/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2136 ⟨(2875/2048),(385725699965417/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2875/2048),(162355312658383/200000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.lens (3187/2048) (866014190283379/1000000000000000) (981566512643657/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2436 ⟨(3187/2048),(866014190283379/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3187/2048),(981566512643657/1000000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (189/128) (408064910473511/500000000000000) (888236516273441/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2280 ⟨(189/128),(408064910473511/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(189/128),(888236516273441/1000000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (22237/24032) (1105151577746717/1000000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(22237/24032),(1105151577746717/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (2883/2048) (386914701462443/500000000000000) (163138272439717/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2136 ⟨(2883/2048),(386914701462443/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2883/2048),(163138272439717/200000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.lens (3195/2048) (542807301529/625000000000) (493221275239619/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2448 ⟨(3195/2048),(542807301529/625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3195/2048),(493221275239619/500000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (3031/2048) (818249673861081/1000000000000000) (223005950745249/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2280 ⟨(3031/2048),(818249673861081/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3031/2048),(223005950745249/250000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (11149/10448) (1467492285582731/1000000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(11149/10448),(1467492285582731/1000000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (2629/2048) (699384001087941/1000000000000000) (14009977042351/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1884 ⟨(2629/2048),(699384001087941/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2629/2048),(14009977042351/20000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (11149/11232) (632193520498937/500000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(11149/11232),(632193520498937/500000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (1377/1024) (183938830089063/250000000000000) (188735806275991/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2016 ⟨(1377/1024),(183938830089063/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(1377/1024),(188735806275991/250000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (22359/20896) (369021302122673/250000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(22359/20896),(369021302122673/250000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (659/512) (701407948217583/1000000000000000) (14068856148121/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1896 ⟨(659/512),(701407948217583/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(659/512),(14068856148121/20000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (7453/7488) (1271272495572109/1000000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(7453/7488),(1271272495572109/1000000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (2761/2048) (368903446855917/500000000000000) (379057477510641/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2016 ⟨(2761/2048),(368903446855917/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2761/2048),(379057477510641/500000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (11149/12016) (222155243188473/200000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(11149/12016),(222155243188473/200000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (1445/1024) (193978009143557/250000000000000) (204783409714741/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2148 ⟨(1445/1024),(193978009143557/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1445/1024),(204783409714741/250000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.lens (3203/2048) (217743005123939/250000000000000) (198269657124129/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2448 ⟨(3203/2048),(217743005123939/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3201 ⟨(3203/2048),(198269657124129/200000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (3039/2048) (410337371507771/500000000000000) (448187489218071/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2292 ⟨(3039/2048),(410337371507771/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3039/2048),(448187489218071/500000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (22359/24032) (27910737014439/25000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(22359/24032),(27910737014439/25000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (2897/2048) (777996434628219/1000000000000000) (164518350597963/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2148 ⟨(2897/2048),(777996434628219/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2897/2048),(164518350597963/200000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.lens (1605/1024) (873144663481133/1000000000000000) (995665397021659/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2460 ⟨(1605/1024),(873144663481133/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3201 ⟨(1605/1024),(995665397021659/1000000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (1523/1024) (411399385847123/500000000000000) (112525302856823/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2304 ⟨(1523/1024),(411399385847123/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(1523/1024),(112525302856823/125000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (5605/4048) (2769413123994423/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(5605/4048),(2769413123994423/1000000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (2235/2048) (293828232581339/500000000000000) (22062517301427/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1488 ⟨(2235/2048),(293828232581339/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2235/2048),(22062517301427/40000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (5605/4832) (1767059711901513/1000000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(5605/4832),(1767059711901513/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (1211/1024) (160043221482623/250000000000000) (618443595791361/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1680 ⟨(1211/1024),(160043221482623/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1211/1024),(618443595791361/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (11271/8096) (1405730952734157/500000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(11271/8096),(1405730952734157/500000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (1123/1024) (7384027645581/12500000000000) (34708163621231/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1500 ⟨(1123/1024),(7384027645581/12500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1123/1024),(34708163621231/62500000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (11271/9664) (894754390138881/500000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(11271/9664),(894754390138881/500000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (2435/2048) (321928315002001/500000000000000) (155832891823541/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1692 ⟨(2435/2048),(321928315002001/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2435/2048),(155832891823541/250000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (5605/5224) (296945689477313/200000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(5605/5224),(296945689477313/200000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (2643/2048) (87929172732103/125000000000000) (706398716555727/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1896 ⟨(2643/2048),(87929172732103/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2643/2048),(706398716555727/1000000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (5605/5616) (1278195446168651/1000000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(5605/5616),(1278195446168651/1000000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (2767/2048) (739566671749649/1000000000000000) (760844482299231/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2028 ⟨(2767/2048),(739566671749649/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2767/2048),(760844482299231/1000000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (22481/20896) (298684459379273/200000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(22481/20896),(298684459379273/200000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (2649/2048) (14103413125567/20000000000000) (14178838718531/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1908 ⟨(2649/2048),(14103413125567/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2649/2048),(14178838718531/20000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (22481/22464) (1285156096979057/1000000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(22481/22464),(1285156096979057/1000000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (1387/1024) (741621253911841/1000000000000000) (191010435897057/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2028 ⟨(1387/1024),(741621253911841/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(1387/1024),(191010435897057/250000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (5605/6008) (1122111517345771/1000000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(5605/6008),(1122111517345771/1000000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (363/256) (390041302755807/500000000000000) (165213166312793/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2160 ⟨(363/256),(390041302755807/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(363/256),(165213166312793/200000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (1121/1280) (1000929586252027/1000000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(1121/1280),(1000929586252027/1000000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (1527/1024) (103153579742889/125000000000000) (113074987755747/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2304 ⟨(1527/1024),(103153579742889/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(1527/1024),(113074987755747/125000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (22481/24032) (70488904542623/62500000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(22481/24032),(70488904542623/62500000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (2911/2048) (782170557694577/1000000000000000) (207389000697507/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2172 ⟨(2911/2048),(782170557694577/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2911/2048),(207389000697507/250000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (22481/25600) (50285551276773/50000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(22481/25600),(50285551276773/50000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (3061/2048) (103419610737757/125000000000000) (908468224117553/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2316 ⟨(3061/2048),(103419610737757/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3061/2048),(908468224117553/1000000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (11271/10448) (46942720417853/31250000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(11271/10448),(46942720417853/31250000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (83/64) (707198869173941/1000000000000000) (711920286104977/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1920 ⟨(83/64),(707198869173941/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(83/64),(711920286104977/1000000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (289/288) (646077326653423/500000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(289/288),(646077326653423/500000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (2781/2048) (74367746716127/100000000000000) (383626452830837/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2040 ⟨(2781/2048),(74367746716127/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2781/2048),(383626452830837/500000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (22603/22464) (1299191321573557/1000000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(22603/22464),(1299191321573557/1000000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (1331/1024) (177234634057749/250000000000000) (714482876238157/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1920 ⟨(1331/1024),(177234634057749/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1331/1024),(714482876238157/1000000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (11271/12016) (1133562493766397/1000000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(11271/12016),(1133562493766397/1000000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (1459/1024) (196065074923263/250000000000000) (104132799515901/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2172 ⟨(1459/1024),(196065074923263/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1459/1024),(104132799515901/125000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.tail (11271/12800) (505257652873951/500000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(11271/12800),(505257652873951/500000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (767/512) (829487117900713/1000000000000000) (912355873254397/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2316 ⟨(767/512),(829487117900713/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(767/512),(912355873254397/1000000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.tail (22603/24032) (9114653828227/8000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(22603/24032),(9114653828227/8000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (2925/2048) (49146990004321/62500000000000) (836585142300303/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2184 ⟨(2925/2048),(49146990004321/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2925/2048),(836585142300303/1000000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.tail (22603/25600) (1015342536000437/1000000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(22603/25600),(1015342536000437/1000000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (769/512) (831924110572073/1000000000000000) (458411387183883/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2328 ⟨(769/512),(831924110572073/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(769/512),(458411387183883/500000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.tail (2833/848) (138513864877976737/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(2833/848),(138513864877976737/1000000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (915/1024) (47656741540491/100000000000000) (212379705647509/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(915/1024),(47656741540491/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(915/1024),(212379705647509/500000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.tail (11393/3392) (143586466704957117/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(11393/3392),(143586466704957117/1000000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (1839/2048) (95800339298813/200000000000000) (42735712708159/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(1839/2048),(95800339298813/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1839/2048),(42735712708159/100000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.tail (2833/1240) (523606720611783/31250000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(2833/1240),(523606720611783/31250000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (977/1024) (51023481114839/100000000000000) (461349385214477/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(977/1024),(51023481114839/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(977/1024),(461349385214477/1000000000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.tail (2833/1632) (5591124221658801/1000000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(2833/1632),(5591124221658801/1000000000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (2095/2048) (548875655933/1000000000000) (252618711871801/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1356 ⟨(2095/2048),(548875655933/1000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2095/2048),(252618711871801/500000000000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.tail (11393/4960) (34345309115033/2000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(11393/4960),(34345309115033/2000000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.lens (491/512) (512962356946611/1000000000000000) (232189232917011/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(491/512),(512962356946611/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(491/512),(232189232917011/500000000000000)⟩ (by decide +kernel))
private def w120 := EndpointWitness.tail (11393/6528) (356037357511659/62500000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(11393/6528),(356037357511659/62500000000000)⟩ (by decide +kernel))
private def w121 := EndpointWitness.lens (1053/1024) (275953630798981/500000000000000) (254386550940033/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1368 ⟨(1053/1024),(275953630798981/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1053/1024),(254386550940033/500000000000000)⟩ (by decide +kernel))
private def w122 := EndpointWitness.tail (5727/1696) (18605604427195677/125000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(5727/1696),(18605604427195677/125000000000000)⟩ (by decide +kernel))
private def w123 := EndpointWitness.lens (1849/2048) (24085406059291/50000000000000) (6722714991643/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(1849/2048),(24085406059291/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1849/2048),(6722714991643/15625000000000)⟩ (by decide +kernel))
private def w124 := EndpointWitness.tail (11515/3392) (6171830963988047/40000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(11515/3392),(6171830963988047/40000000000000)⟩ (by decide +kernel))
private def w125 := EndpointWitness.lens (929/1024) (484145414747967/1000000000000000) (43287006804361/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(929/1024),(484145414747967/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(929/1024),(43287006804361/100000000000000)⟩ (by decide +kernel))
private def w126 := EndpointWitness.tail (5727/2480) (17600284057614883/1000000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(5727/2480),(17600284057614883/1000000000000000)⟩ (by decide +kernel))
private def w127 := EndpointWitness.lens (987/1024) (515691822541589/1000000000000000) (467419793992227/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(987/1024),(515691822541589/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(987/1024),(467419793992227/1000000000000000)⟩ (by decide +kernel))
private def w128 := EndpointWitness.tail (1909/1088) (5804060918540393/1000000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(1909/1088),(5804060918540393/1000000000000000)⟩ (by decide +kernel))
private def w129 := EndpointWitness.lens (2117/2048) (138735358127073/250000000000000) (256162925834069/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1380 ⟨(2117/2048),(138735358127073/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2117/2048),(256162925834069/500000000000000)⟩ (by decide +kernel))
private def w130 := EndpointWitness.tail (2303/992) (9019281144659841/500000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(2303/992),(9019281144659841/500000000000000)⟩ (by decide +kernel))
private def w131 := EndpointWitness.lens (31/32) (259211610774267/500000000000000) (11761837298513/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(31/32),(259211610774267/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(31/32),(11761837298513/25000000000000)⟩ (by decide +kernel))
private def w132 := EndpointWitness.tail (11515/6528) (1478387837829673/250000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(11515/6528),(1478387837829673/250000000000000)⟩ (by decide +kernel))
private def w133 := EndpointWitness.lens (2127/2048) (557702012192531/1000000000000000) (257785298724993/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1380 ⟨(2127/2048),(557702012192531/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2127/2048),(257785298724993/500000000000000)⟩ (by decide +kernel))
private def w134 := EndpointWitness.tail (2833/2024) (2854149125464827/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(2833/2024),(2854149125464827/1000000000000000)⟩ (by decide +kernel))
private def w135 := EndpointWitness.lens (1129/1024) (37129367700299/62500000000000) (139865811238637/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1512 ⟨(1129/1024),(37129367700299/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1129/1024),(139865811238637/250000000000000)⟩ (by decide +kernel))
private def w136 := EndpointWitness.tail (2833/2416) (1812243045960907/1000000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(2833/2416),(1812243045960907/1000000000000000)⟩ (by decide +kernel))
private def w137 := EndpointWitness.lens (2447/2048) (647260984820443/1000000000000000) (62787311289753/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1704 ⟨(2447/2048),(647260984820443/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2447/2048),(62787311289753/100000000000000)⟩ (by decide +kernel))
private def w138 := EndpointWitness.tail (11393/8096) (144874223878817/50000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(11393/8096),(144874223878817/50000000000000)⟩ (by decide +kernel))
private def w139 := EndpointWitness.lens (2269/2048) (597141557401847/1000000000000000) (281636140065953/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1524 ⟨(2269/2048),(597141557401847/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2269/2048),(281636140065953/500000000000000)⟩ (by decide +kernel))
private def w140 := EndpointWitness.tail (11393/9664) (18352661321527/10000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(11393/9664),(18352661321527/10000000000000)⟩ (by decide +kernel))
private def w141 := EndpointWitness.lens (2459/2048) (162667297007481/250000000000000) (126488682876101/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1716 ⟨(2459/2048),(162667297007481/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2459/2048),(126488682876101/200000000000000)⟩ (by decide +kernel))
private def w142 := EndpointWitness.tail (2833/2808) (326566577331209/250000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(2833/2808),(326566577331209/250000000000000)⟩ (by decide +kernel))
private def w143 := EndpointWitness.lens (2669/2048) (177742388185769/250000000000000) (717483985190877/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1932 ⟨(2669/2048),(177742388185769/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2669/2048),(717483985190877/1000000000000000)⟩ (by decide +kernel))
private def w144 := EndpointWitness.tail (2525/2496) (262675965047311/200000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(2525/2496),(262675965047311/200000000000000)⟩ (by decide +kernel))
private def w145 := EndpointWitness.lens (669/512) (356501044531299/500000000000000) (90062185293657/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1932 ⟨(669/512),(356501044531299/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(669/512),(90062185293657/125000000000000)⟩ (by decide +kernel))
private def w146 := EndpointWitness.tail (2833/3004) (572565162825051/500000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(2833/3004),(572565162825051/500000000000000)⟩ (by decide +kernel))
private def w147 := EndpointWitness.lens (733/512) (788445187431457/1000000000000000) (21003109332873/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2184 ⟨(733/512),(788445187431457/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(733/512),(21003109332873/25000000000000)⟩ (by decide +kernel))
private def w148 := EndpointWitness.tail (2833/3200) (510096412962689/500000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(2833/3200),(510096412962689/500000000000000)⟩ (by decide +kernel))
private def w149 := EndpointWitness.lens (3083/2048) (834058626644909/1000000000000000) (184150477176563/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2340 ⟨(3083/2048),(834058626644909/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3083/2048),(184150477176563/200000000000000)⟩ (by decide +kernel))
private def w150 := EndpointWitness.tail (22725/24032) (1150958434570489/1000000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(22725/24032),(1150958434570489/1000000000000000)⟩ (by decide +kernel))
private def w151 := EndpointWitness.lens (2939/2048) (24704385951111/31250000000000) (843680222472909/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2196 ⟨(2939/2048),(24704385951111/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2939/2048),(843680222472909/1000000000000000)⟩ (by decide +kernel))
private def w152 := EndpointWitness.tail (909/1024) (1025066285678749/1000000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(909/1024),(1025066285678749/1000000000000000)⟩ (by decide +kernel))
private def w153 := EndpointWitness.lens (1545/1024) (836195157268499/1000000000000000) (462350919428153/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2340 ⟨(1545/1024),(836195157268499/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1545/1024),(462350919428153/500000000000000)⟩ (by decide +kernel))
private def w154 := EndpointWitness.tail (11393/11232) (330133019780243/250000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(11393/11232),(330133019780243/250000000000000)⟩ (by decide +kernel))
private def w155 := EndpointWitness.lens (1341/1024) (89343184765221/125000000000000) (180772602885651/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1944 ⟨(1341/1024),(89343184765221/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1341/1024),(180772602885651/250000000000000)⟩ (by decide +kernel))
private def w156 := EndpointWitness.tail (11393/12016) (578408102744507/500000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(11393/12016),(578408102744507/500000000000000)⟩ (by decide +kernel))
private def w157 := EndpointWitness.lens (2947/2048) (79293705684123/100000000000000) (847764571572069/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2208 ⟨(2947/2048),(79293705684123/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2947/2048),(847764571572069/1000000000000000)⟩ (by decide +kernel))
private def w158 := EndpointWitness.tail (11393/12800) (1029963025942787/1000000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(11393/12800),(1029963025942787/1000000000000000)⟩ (by decide +kernel))
private def w159 := EndpointWitness.lens (1549/1024) (419319692977539/500000000000000) (929240009598461/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2352 ⟨(1549/1024),(419319692977539/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1549/1024),(929240009598461/1000000000000000)⟩ (by decide +kernel))
private def w160 := EndpointWitness.tail (22847/25600) (517441578964231/500000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(22847/25600),(517441578964231/500000000000000)⟩ (by decide +kernel))
private def w161 := EndpointWitness.lens (1477/1024) (198759034968233/250000000000000) (2128391215081/2500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2208 ⟨(1477/1024),(198759034968233/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(1477/1024),(2128391215081/2500000000000)⟩ (by decide +kernel))
private def w162 := EndpointWitness.tail (249/176) (294147780257577/100000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(249/176),(294147780257577/100000000000000)⟩ (by decide +kernel))
private def w163 := EndpointWitness.lens (2281/2048) (300247873130613/500000000000000) (283725272888419/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1536 ⟨(2281/2048),(300247873130613/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2281/2048),(283725272888419/500000000000000)⟩ (by decide +kernel))
private def w164 := EndpointWitness.tail (5727/4832) (1858581708084753/1000000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(5727/4832),(1858581708084753/1000000000000000)⟩ (by decide +kernel))
private def w165 := EndpointWitness.lens (2471/2048) (32704063538301/50000000000000) (637042833968747/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1728 ⟨(2471/2048),(32704063538301/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2471/2048),(637042833968747/1000000000000000)⟩ (by decide +kernel))
private def w166 := EndpointWitness.tail (11515/8096) (597227818130253/200000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(11515/8096),(597227818130253/200000000000000)⟩ (by decide +kernel))
private def w167 := EndpointWitness.lens (573/512) (301786720721663/500000000000000) (285650954140043/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1548 ⟨(573/512),(301786720721663/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(573/512),(285650954140043/500000000000000)⟩ (by decide +kernel))
private def w168 := EndpointWitness.tail (11515/9664) (58818546550103/31250000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(11515/9664),(58818546550103/31250000000000)⟩ (by decide +kernel))
private def w169 := EndpointWitness.lens (621/512) (65778210806347/100000000000000) (321029411933697/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1740 ⟨(621/512),(65778210806347/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(621/512),(321029411933697/500000000000000)⟩ (by decide +kernel))
private def w170 := EndpointWitness.tail (1909/1872) (266990729155201/200000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(1909/1872),(266990729155201/200000000000000)⟩ (by decide +kernel))
private def w171 := EndpointWitness.lens (2695/2048) (11226979551329/15625000000000) (728740172984809/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1956 ⟨(2695/2048),(11226979551329/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2695/2048),(728740172984809/1000000000000000)⟩ (by decide +kernel))
private def w172 := EndpointWitness.tail (5727/6400) (259956698344499/250000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(5727/6400),(259956698344499/250000000000000)⟩ (by decide +kernel))
private def w173 := EndpointWitness.lens (2961/2048) (39856853302963/50000000000000) (13358835096867/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2220 ⟨(2961/2048),(39856853302963/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2961/2048),(13358835096867/15625000000000)⟩ (by decide +kernel))
private def w174 := EndpointWitness.tail (22969/25600) (208958808913481/200000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(22969/25600),(208958808913481/200000000000000)⟩ (by decide +kernel))
private def w175 := EndpointWitness.lens (371/256) (399619922127123/500000000000000) (429295795457233/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2220 ⟨(371/256),(399619922127123/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(371/256),(429295795457233/500000000000000)⟩ (by decide +kernel))
private def w176 := EndpointWitness.tail (11515/11232) (1349532710751657/1000000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(11515/11232),(1349532710751657/1000000000000000)⟩ (by decide +kernel))
private def w177 := EndpointWitness.lens (677/512) (722313238631513/1000000000000000) (734433887650189/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1968 ⟨(677/512),(722313238631513/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(677/512),(734433887650189/1000000000000000)⟩ (by decide +kernel))
private def w178 := EndpointWitness.tail (2303/2560) (209957004861809/200000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(2303/2560),(209957004861809/200000000000000)⟩ (by decide +kernel))
private def w179 := EndpointWitness.lens (2975/2048) (801344483360859/1000000000000000) (862235060397559/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2232 ⟨(2975/2048),(801344483360859/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2975/2048),(862235060397559/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w0, w1))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w2, w3)))) (.splitT (.splitM (.leaf (w4, w5)) (.splitT (.leaf (w6, w7)) (.leaf (w8, w9)))) (.splitM (.leaf (w10, w11)) (.splitT (.leaf (w12, w13)) (.leaf (w14, w15)))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w16, w17))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w18, w19)))) (.splitT (.splitM (.leaf (w20, w21)) (.leaf (w22, w23))) (.splitM (.leaf (w24, w25)) (.leaf (w26, w27)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w28, w29)) (.splitT (.leaf (w30, w31)) (.leaf (w32, w33)))) (.splitM (.leaf (w34, w35)) (.splitT (.leaf (w36, w37)) (.leaf (w38, w39))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitM (.leaf (w44, w45)) (.leaf (w46, w47)))) (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitM (.leaf (w52, w53)) (.leaf (w54, w55))))) (.splitM (.splitT (.splitM (.leaf (w56, w57)) (.leaf (w58, w59))) (.splitM (.leaf (w60, w61)) (.leaf (w62, w63)))) (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71))))))) (.splitM (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79)))) (.splitT (.splitM (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87)))) (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95))))) (.splitM (.splitT (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))) (.leaf (w100, w101))) (.splitT (.splitM (.leaf (w102, w103)) (.leaf (w104, w105))) (.splitM (.leaf (w106, w107)) (.leaf (w108, w109))))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w110, w111))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w112, w113)))) (.splitT (.splitM (.leaf (w114, w115)) (.leaf (w116, w117))) (.splitM (.leaf (w118, w119)) (.leaf (w120, w121))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w122, w123))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w124, w125)))) (.splitT (.splitM (.leaf (w126, w127)) (.leaf (w128, w129))) (.splitM (.leaf (w130, w131)) (.leaf (w132, w133)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w134, w135)) (.leaf (w136, w137))) (.splitM (.leaf (w138, w139)) (.leaf (w140, w141)))) (.splitT (.splitM (.splitT (.leaf (w142, w143)) (.leaf (w144, w145))) (.splitT (.splitM (.leaf (w146, w147)) (.leaf (w148, w149))) (.splitM (.leaf (w150, w151)) (.leaf (w152, w153))))) (.splitM (.leaf (w154, w155)) (.splitT (.splitM (.leaf (w156, w157)) (.leaf (w158, w159))) (.leaf (w160, w161)))))) (.splitM (.splitT (.splitM (.leaf (w162, w163)) (.leaf (w164, w165))) (.splitM (.leaf (w166, w167)) (.leaf (w168, w169)))) (.splitT (.splitM (.leaf (w170, w171)) (.splitT (.leaf (w172, w173)) (.leaf (w174, w175)))) (.splitM (.leaf (w176, w177)) (.leaf (w178, w179)))))))

private theorem verified_witnesses : tree_Lemma22Part0254.checkWitness ⟨(693/1600),(1447/3200),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0254 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0254.AllLeaves (TimeAreaData Y) ⟨(693/1600),(1447/3200),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0254 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0254
