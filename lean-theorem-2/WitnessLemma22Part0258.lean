import WitnessEndpoint
import Lemma22Part0258
import DenseClockReplay1644
import DenseClockReplay1656
import DenseClockReplay1668
import DenseClockReplay1680
import DenseClockReplay1692
import DenseClockReplay1704
import DenseClockReplay1716
import DenseClockReplay1728
import DenseClockReplay1740
import DenseClockReplay1764
import DenseClockReplay1788
import DenseClockReplay1812
import DenseClockReplay1824
import DenseClockReplay1836
import DenseClockReplay1848
import DenseClockReplay1860
import DenseClockReplay1872
import DenseClockReplay1884
import DenseClockReplay1896
import DenseClockReplay2004
import DenseClockReplay2016
import DenseClockReplay2028
import DenseClockReplay2040
import DenseClockReplay2052
import DenseClockReplay2076
import DenseClockReplay2100
import DenseClockReplay2112
import DenseClockReplay2136
import DenseClockReplay2160
import DenseClockReplay2232
import LensAreaReplay2369
import LensAreaReplay2433
import LensAreaReplay2497
import LensAreaReplay2561
import LensAreaReplay2625
import LensAreaReplay2689
import LensAreaReplay2753
import LensAreaReplay2817
import LensAreaReplay2881
import LensAreaReplay2945
import TailReplay0000
import TailReplay0064
import TailReplay0128
import TailReplay0192
import TailReplay0256
import TailReplay0320
import TailReplay0384
import TailReplay0448
import TailReplay1408
import TailReplay1472
import TailReplay1536
import TailReplay1600
import TailReplay1664
import TailReplay2176
import TailReplay2240
import TailReplay2304
import TailReplay2496
import TailReplay2816
import TailReplay2880
import TailReplay3136
import TailReplay3200

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (438/155) (49450865363354597/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(438/155),(49450865363354597/1000000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (2389/2048) (630841700766557/1000000000000000) (606182333590301/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1644 ⟨(2389/2048),(630841700766557/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2389/2048),(606182333590301/1000000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (73/34) (3180981956230197/250000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(73/34),(3180981956230197/250000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (1279/1024) (135787564310049/200000000000000) (335647058951341/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1812 ⟨(1279/1024),(135787564310049/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1279/1024),(335647058951341/500000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (14077/4960) (50682279456262409/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(14077/4960),(50682279456262409/1000000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (2399/2048) (506933078509/800000000000) (609875920744049/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1656 ⟨(2399/2048),(506933078509/800000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2399/2048),(609875920744049/1000000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (14077/6528) (12963957759778939/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(14077/6528),(12963957759778939/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (321/256) (42613038941307/62500000000000) (168834250982769/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1824 ⟨(321/256),(42613038941307/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(321/256),(168834250982769/250000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (7069/2480) (25972178970058997/500000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(7069/2480),(25972178970058997/500000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (2409/2048) (159123395787563/250000000000000) (306794253183001/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1668 ⟨(2409/2048),(159123395787563/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2409/2048),(306794253183001/500000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (7069/3264) (6604257863997267/500000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(7069/3264),(6604257863997267/500000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (2579/2048) (27398794127343/40000000000000) (169952596492673/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1836 ⟨(2579/2048),(27398794127343/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2579/2048),(169952596492673/250000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (14199/4960) (13309466103135627/250000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(14199/4960),(13309466103135627/250000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (2419/2048) (639323423272953/1000000000000000) (617320288155277/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1680 ⟨(2419/2048),(639323423272953/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2419/2048),(617320288155277/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (4733/2176) (13457687148438669/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(4733/2176),(13457687148438669/1000000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (2589/2048) (687846763968391/1000000000000000) (683901185516793/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1848 ⟨(2589/2048),(687846763968391/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2589/2048),(683901185516793/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (438/253) (5539018103080747/1000000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(438/253),(5539018103080747/1000000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (2751/2048) (183719141924661/250000000000000) (9419851006963/12500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2004 ⟨(2751/2048),(183719141924661/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2751/2048),(9419851006963/12500000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (219/151) (789571050520159/250000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(219/151),(789571050520159/250000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (743/512) (200110566683129/250000000000000) (430335721512491/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2232 ⟨(743/512),(200110566683129/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(743/512),(430335721512491/500000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (14077/9664) (1599203827739931/500000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(14077/9664),(1599203827739931/500000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (2761/2048) (368903446855917/500000000000000) (379057477510641/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2016 ⟨(2761/2048),(368903446855917/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2761/2048),(379057477510641/500000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (219/200) (387931032415263/250000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(219/200),(387931032415263/250000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.tail (73/83) (1008438201639261/1000000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(73/83),(1008438201639261/1000000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (14077/12800) (1566584707713909/1000000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(14077/12800),(1566584707713909/1000000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.tail (14077/15936) (1016188050925123/1000000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(14077/15936),(1016188050925123/1000000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (7069/4832) (1619520422496011/500000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(7069/4832),(1619520422496011/500000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (693/512) (74103406433621/100000000000000) (763126826634031/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2028 ⟨(693/512),(74103406433621/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(693/512),(763126826634031/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (14199/9664) (51252972600051/15625000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(14199/9664),(51252972600051/15625000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (2783/2048) (744265257328347/1000000000000000) (15363458978003/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2040 ⟨(2783/2048),(744265257328347/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2783/2048),(15363458978003/20000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (7069/6400) (316317520560713/200000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(7069/6400),(316317520560713/200000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.tail (7069/7968) (1023997457815859/1000000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(7069/7968),(1023997457815859/1000000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (23/8) (54563581486090319/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(23/8),(54563581486090319/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (607/512) (80234065159331/125000000000000) (310347734894741/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1692 ⟨(607/512),(80234065159331/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(607/512),(310347734894741/500000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (3565/1632) (13711559051362749/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(3565/1632),(13711559051362749/1000000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (2599/2048) (345363307152507/500000000000000) (688015180960269/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1860 ⟨(2599/2048),(345363307152507/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2599/2048),(688015180960269/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (14321/4960) (55922311261753177/1000000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(14321/4960),(55922311261753177/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (1219/1024) (80588419951861/125000000000000) (624464277444621/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1692 ⟨(1219/1024),(80588419951861/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1219/1024),(624464277444621/1000000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (14321/6528) (6985110054398169/500000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(14321/6528),(6985110054398169/500000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (2609/2048) (346804711985911/500000000000000) (692152621658813/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1872 ⟨(2609/2048),(346804711985911/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2609/2048),(692152621658813/1000000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (7191/2480) (28657437907128853/500000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(7191/2480),(28657437907128853/500000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (153/128) (161886213584877/250000000000000) (628252868078161/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1704 ⟨(153/128),(161886213584877/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(153/128),(628252868078161/1000000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (141/64) (7116880332759113/500000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(141/64),(7116880332759113/500000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (655/512) (174195989100709/250000000000000) (348365593587989/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1884 ⟨(655/512),(174195989100709/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(655/512),(348365593587989/500000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (14443/4960) (14685529422361763/250000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(14443/4960),(14685529422361763/250000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (2457/2048) (325050442796939/500000000000000) (78959960652903/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1716 ⟨(2457/2048),(325050442796939/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2457/2048),(78959960652903/125000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (14443/6528) (3625568192653031/250000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(14443/6528),(3625568192653031/250000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (1315/1024) (699673045645749/1000000000000000) (700918688701917/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1884 ⟨(1315/1024),(699673045645749/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1315/1024),(700918688701917/1000000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (3565/2416) (830465604442359/250000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(3565/2416),(830465604442359/250000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (1397/1024) (149500100531511/200000000000000) (773253742767101/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2052 ⟨(1397/1024),(149500100531511/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(1397/1024),(773253742767101/1000000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (713/640) (1612025808922827/1000000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(713/640),(1612025808922827/1000000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.tail (3565/3984) (3249364933533/3125000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(3565/3984),(3249364933533/3125000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (7191/4832) (3406801720222271/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(7191/4832),(3406801720222271/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (11/8) (753983271422719/1000000000000000) (156704212068833/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2076 ⟨(11/8),(753983271422719/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(11/8),(156704212068833/200000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (7191/6400) (1643049808955823/1000000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(7191/6400),(1643049808955823/1000000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.tail (2397/2656) (1055839868357243/1000000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(2397/2656),(1055839868357243/1000000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (1813/620) (7525612551755831/125000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(1813/620),(7525612551755831/125000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (2467/2048) (2550560456499/3906250000000) (635506436185057/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1728 ⟨(2467/2048),(2550560456499/3906250000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2467/2048),(635506436185057/1000000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (1813/816) (7387925104808543/500000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(1813/816),(7387925104808543/500000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (165/128) (43910322274927/62500000000000) (705130428817689/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1896 ⟨(165/128),(43910322274927/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(165/128),(705130428817689/1000000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (4855/2176) (3763647134321299/250000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(4855/2176),(3763647134321299/250000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (2477/2048) (163947194187937/250000000000000) (1278707155379/2000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1740 ⟨(2477/2048),(163947194187937/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2477/2048),(1278707155379/2000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (7313/3264) (15338585110956777/1000000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(7313/3264),(15338585110956777/1000000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (1243/1024) (658351877591697/1000000000000000) (321416808087641/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1740 ⟨(1243/1024),(658351877591697/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1243/1024),(321416808087641/500000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (1813/1208) (1746956451119791/500000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(1813/1208),(1746956451119791/500000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (1419/1024) (190120653825561/250000000000000) (1240519177441/1562500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2100 ⟨(1419/1024),(190120653825561/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(1419/1024),(1240519177441/1562500000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (1813/1600) (1674670876711133/1000000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(1813/1600),(1674670876711133/1000000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.tail (1813/1992) (214426097563727/200000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(1813/1992),(214426097563727/200000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (7313/4832) (1791625749155693/500000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(7313/4832),(1791625749155693/500000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (2859/2048) (766702225025179/1000000000000000) (20100194719663/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2112 ⟨(2859/2048),(766702225025179/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2859/2048),(20100194719663/25000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (7313/6400) (1706900502965727/1000000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(7313/6400),(1706900502965727/1000000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.tail (7313/7968) (1088672456268059/1000000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(7313/7968),(1088672456268059/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (1229/544) (3980687910820433/250000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(1229/544),(3980687910820433/250000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (1253/1024) (66405563265063/100000000000000) (325313794589433/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1764 ⟨(1253/1024),(66405563265063/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1253/1024),(325313794589433/500000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (7435/3264) (16529166025393307/1000000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(7435/3264),(16529166025393307/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (2525/2048) (83685562405189/125000000000000) (658110539847971/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1788 ⟨(2525/2048),(83685562405189/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2525/2048),(658110539847971/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (3687/2416) (734974892586509/200000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(3687/2416),(734974892586509/200000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (2881/2048) (773234687639893/1000000000000000) (407355372938153/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2136 ⟨(2881/2048),(773234687639893/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2881/2048),(407355372938153/500000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (3687/3200) (173975039964059/100000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(3687/3200),(173975039964059/100000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.tail (1229/1328) (276367412946199/250000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(1229/1328),(276367412946199/250000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (7435/4832) (1884420103456017/500000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(7435/4832),(1884420103456017/500000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (1451/1024) (155897275058759/200000000000000) (2062679003021/2500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2160 ⟨(1451/1024),(155897275058759/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1451/1024),(2062679003021/2500000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (1487/1280) (443308126014181/250000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(1487/1280),(443308126014181/250000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.tail (7435/7968) (280631503070813/250000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(7435/7968),(280631503070813/250000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitM (.leaf (w4, w5)) (.leaf (w6, w7))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))) (.splitM (.leaf (w12, w13)) (.leaf (w14, w15)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.leaf (w20, w21))) (.splitT (.leaf (w22, w23)) (.leaf (w24, w25)))) (.splitM (.splitT (.leaf (w26, w27)) (.leaf (w28, w29))) (.leaf (w30, w31))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))) (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitM (.leaf (w44, w45)) (.leaf (w46, w47)))))) (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitM (.leaf (w52, w53)) (.leaf (w54, w55)))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w56, w57)) (.leaf (w58, w59))) (.leaf (w60, w61)))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.leaf (w62, w63)))) (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.leaf (w72, w73))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.leaf (w74, w75)))) (.splitT (.splitM (.leaf (w76, w77)) (.leaf (w78, w79))) (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))))))

private theorem verified_witnesses : tree_Lemma22Part0258.checkWitness ⟨(219/400),(937/1600),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0258 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0258.AllLeaves (TimeAreaData Y) ⟨(219/400),(937/1600),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0258 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0258
