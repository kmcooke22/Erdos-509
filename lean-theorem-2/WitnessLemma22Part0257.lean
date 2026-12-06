import WitnessEndpoint
import Lemma22Part0257
import DenseClockReplay1488
import DenseClockReplay1500
import DenseClockReplay1512
import DenseClockReplay1524
import DenseClockReplay1536
import DenseClockReplay1548
import DenseClockReplay1560
import DenseClockReplay1572
import DenseClockReplay1584
import DenseClockReplay1596
import DenseClockReplay1608
import DenseClockReplay1620
import DenseClockReplay1632
import DenseClockReplay1644
import DenseClockReplay1656
import DenseClockReplay1668
import DenseClockReplay1680
import DenseClockReplay1692
import DenseClockReplay1704
import DenseClockReplay1716
import DenseClockReplay1728
import DenseClockReplay1740
import DenseClockReplay1752
import DenseClockReplay1764
import DenseClockReplay1776
import DenseClockReplay1788
import DenseClockReplay1800
import DenseClockReplay1812
import DenseClockReplay1836
import DenseClockReplay1848
import DenseClockReplay1860
import DenseClockReplay1872
import DenseClockReplay1884
import DenseClockReplay1896
import DenseClockReplay1908
import DenseClockReplay1920
import DenseClockReplay1932
import DenseClockReplay1944
import DenseClockReplay1956
import DenseClockReplay1968
import DenseClockReplay1980
import DenseClockReplay1992
import DenseClockReplay2004
import DenseClockReplay2040
import DenseClockReplay2052
import DenseClockReplay2064
import DenseClockReplay2076
import DenseClockReplay2088
import DenseClockReplay2100
import DenseClockReplay2112
import DenseClockReplay2124
import DenseClockReplay2136
import DenseClockReplay2148
import DenseClockReplay2160
import DenseClockReplay2172
import DenseClockReplay2184
import DenseClockReplay2196
import DenseClockReplay2208
import DenseClockReplay2220
import DenseClockReplay2280
import DenseClockReplay2292
import DenseClockReplay2304
import DenseClockReplay2316
import DenseClockReplay2340
import DenseClockReplay2352
import DenseClockReplay2364
import DenseClockReplay2376
import DenseClockReplay2388
import DenseClockReplay2400
import DenseClockReplay2412
import DenseClockReplay2424
import DenseClockReplay2436
import DenseClockReplay2448
import DenseClockReplay2460
import LensAreaReplay2177
import LensAreaReplay2241
import LensAreaReplay2305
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
import LensAreaReplay3009
import LensAreaReplay3073
import LensAreaReplay3137
import LensAreaReplay3201
import TailReplay0000
import TailReplay0256
import TailReplay0320
import TailReplay0384
import TailReplay0448
import TailReplay0512
import TailReplay0576
import TailReplay0640
import TailReplay0704
import TailReplay1024
import TailReplay1088
import TailReplay1152
import TailReplay1216
import TailReplay1280
import TailReplay1344
import TailReplay1664
import TailReplay1728
import TailReplay1792
import TailReplay1856
import TailReplay2048
import TailReplay2112
import TailReplay2176
import TailReplay2368
import TailReplay2432
import TailReplay2496
import TailReplay2688
import TailReplay2752
import TailReplay2816
import TailReplay3072
import TailReplay3136

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (163/62) (6672491031183083/200000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(163/62),(6672491031183083/200000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (2233/2048) (146774839602201/250000000000000) (550879993521277/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1488 ⟨(2233/2048),(146774839602201/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2233/2048),(550879993521277/1000000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (815/408) (9435363394602761/1000000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(815/408),(9435363394602761/1000000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (299/256) (631688824309541/1000000000000000) (121457685313313/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1656 ⟨(299/256),(631688824309541/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(299/256),(121457685313313/200000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (13101/4960) (3419323935253407/100000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(13101/4960),(3419323935253407/100000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (2243/2048) (147471454961707/250000000000000) (277150563636081/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1500 ⟨(2243/2048),(147471454961707/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2243/2048),(277150563636081/500000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (4367/2176) (2403339090312639/250000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(4367/2176),(2403339090312639/250000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (1201/1024) (634514246145293/1000000000000000) (30549384632073/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1656 ⟨(1201/1024),(634514246145293/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1201/1024),(30549384632073/50000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (6581/2480) (35044711546427813/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(6581/2480),(35044711546427813/1000000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (563/512) (296197812847579/500000000000000) (139348497411791/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1512 ⟨(563/512),(296197812847579/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(563/512),(139348497411791/250000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (6581/3264) (4897353533901011/500000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(6581/3264),(4897353533901011/500000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (2413/2048) (637625205604583/1000000000000000) (153769726097879/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1668 ⟨(2413/2048),(637625205604583/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2413/2048),(153769726097879/250000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (13223/4960) (35917386905353671/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(13223/4960),(35917386905353671/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (1131/1024) (595186525167909/1000000000000000) (112169206979161/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1524 ⟨(1131/1024),(595186525167909/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1131/1024),(112169206979161/200000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (13223/6528) (4989739428091449/500000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(13223/6528),(4989739428091449/500000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (2423/2048) (640456092685501/1000000000000000) (61881842053127/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1680 ⟨(2423/2048),(640456092685501/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2423/2048),(61881842053127/100000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (815/506) (1088081623100847/250000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(815/506),(1088081623100847/250000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1287/1024) (683532493979009/1000000000000000) (169443401896909/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1836 ⟨(1287/1024),(683532493979009/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(1287/1024),(169443401896909/250000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (815/604) (1290326091558721/500000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(815/604),(1290326091558721/500000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (2785/2048) (186213295364083/250000000000000) (38454706914533/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2040 ⟨(2785/2048),(186213295364083/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2785/2048),(38454706914533/50000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (1191/736) (55230113681557/12500000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(1191/736),(55230113681557/12500000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (2585/2048) (343347824005661/500000000000000) (13645241920991/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1848 ⟨(2585/2048),(343347824005661/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2585/2048),(13645241920991/20000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (13101/9664) (2613437287618397/1000000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(13101/9664),(2613437287618397/1000000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (2797/2048) (748383549557429/1000000000000000) (387322743610667/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2052 ⟨(2797/2048),(748383549557429/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2797/2048),(387322743610667/500000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (815/702) (1770574333916899/1000000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(815/702),(1770574333916899/1000000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (3031/2048) (818249673861081/1000000000000000) (223005950745249/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2280 ⟨(3031/2048),(818249673861081/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3031/2048),(223005950745249/250000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (163/160) (666123276243621/500000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(163/160),(666123276243621/500000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.tail (815/898) (1066637759819669/1000000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(815/898),(1066637759819669/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (4367/3744) (111869426515237/62500000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(4367/3744),(111869426515237/62500000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (3043/2048) (821888233808221/1000000000000000) (898559773932219/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2292 ⟨(3043/2048),(821888233808221/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3043/2048),(898559773932219/1000000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (13101/12800) (269001046788771/200000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(13101/12800),(269001046788771/200000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.tail (13101/14368) (26893330976553/25000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(13101/14368),(26893330976553/25000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (6581/4048) (2242747523726897/500000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(6581/4048),(2242747523726897/500000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (649/512) (689862349376879/1000000000000000) (686778531981943/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1860 ⟨(649/512),(689862349376879/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(649/512),(686778531981943/1000000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (6581/4832) (2646638900428441/1000000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(6581/4832),(2646638900428441/1000000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (2809/2048) (751918786091047/1000000000000000) (15604774933343/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2064 ⟨(2809/2048),(751918786091047/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2809/2048),(15604774933343/20000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (13223/8096) (4553599585349717/1000000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(13223/8096),(4553599585349717/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (2607/2048) (346516312169073/500000000000000) (172830811455913/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1860 ⟨(2607/2048),(346516312169073/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2607/2048),(172830811455913/250000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (13223/9664) (41879098639839/15625000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(13223/9664),(41879098639839/15625000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (705/512) (755163730217061/1000000000000000) (39270160058811/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2076 ⟨(705/512),(755163730217061/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(705/512),(39270160058811/50000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (6581/5616) (1809458488906039/1000000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(6581/5616),(1809458488906039/1000000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (191/128) (82583650689589/100000000000000) (905703174147819/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2304 ⟨(191/128),(82583650689589/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(191/128),(905703174147819/1000000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (6581/6400) (54315444118327/40000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(6581/6400),(54315444118327/40000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.tail (6581/7184) (135613284708147/125000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(6581/7184),(135613284708147/125000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (13223/11232) (365843926828857/200000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(13223/11232),(365843926828857/200000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (767/512) (829487117900713/1000000000000000) (912355873254397/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2316 ⟨(767/512),(829487117900713/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(767/512),(912355873254397/1000000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (13223/12800) (1370890329698083/1000000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(13223/12800),(1370890329698083/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.tail (13223/14368) (136769692124543/125000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(13223/14368),(136769692124543/125000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (3321/1240) (18405896712828861/500000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(3321/1240),(18405896712828861/500000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (71/64) (23919191342389/40000000000000) (17634830947779/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1536 ⟨(71/64),(23919191342389/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(71/64),(17634830947779/31250000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (1107/544) (2033547252645903/200000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(1107/544),(2033547252645903/200000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (1217/1024) (643573106511333/1000000000000000) (311477195970127/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1692 ⟨(1217/1024),(643573106511333/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1217/1024),(311477195970127/500000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (2669/992) (37728472251730481/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(2669/992),(37728472251730481/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (1141/1024) (15019385423309/25000000000000) (141949956149387/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1536 ⟨(1141/1024),(15019385423309/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1141/1024),(141949956149387/250000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (785/384) (1294943130403809/125000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(785/384),(1294943130403809/125000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (611/512) (646409536540377/1000000000000000) (39170940291733/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1704 ⟨(611/512),(646409536540377/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(611/512),(39170940291733/62500000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (6703/2480) (4833497250426897/125000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(6703/2480),(4833497250426897/125000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (573/512) (301786720721663/500000000000000) (285650954140043/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1548 ⟨(573/512),(301786720721663/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(573/512),(285650954140043/500000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (6703/3264) (1319371523861617/125000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(6703/3264),(1319371523861617/125000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (1227/1024) (81156079210151/125000000000000) (630535604343683/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1716 ⟨(1227/1024),(81156079210151/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1227/1024),(630535604343683/1000000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (13467/4960) (4953859888946413/125000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(13467/4960),(4953859888946413/125000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (1151/1024) (303186936673443/500000000000000) (574821013910783/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1560 ⟨(1151/1024),(303186936673443/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1151/1024),(574821013910783/1000000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (4489/2176) (430163438589703/40000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(4489/2176),(430163438589703/40000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (2465/2048) (326187371250949/500000000000000) (634739461567169/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1728 ⟨(2465/2048),(326187371250949/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2465/2048),(634739461567169/1000000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (3321/2024) (1155684543418881/250000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(3321/2024),(1155684543418881/250000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (2619/2048) (348247606441293/500000000000000) (174078440033303/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1872 ⟨(2619/2048),(348247606441293/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2619/2048),(174078440033303/250000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (3321/2416) (2714312883807281/1000000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(3321/2416),(2714312883807281/1000000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (177/128) (94838551128953/125000000000000) (791078377555751/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2088 ⟨(177/128),(94838551128953/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(177/128),(791078377555751/1000000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (13345/8096) (469292651271087/100000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(13345/8096),(469292651271087/100000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (1315/1024) (699673045645749/1000000000000000) (700918688701917/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1884 ⟨(1315/1024),(699673045645749/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1315/1024),(700918688701917/1000000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (13345/9664) (68719900992583/25000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(13345/9664),(68719900992583/25000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (711/512) (190564518226949/250000000000000) (99599642456443/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2100 ⟨(711/512),(190564518226949/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(711/512),(99599642456443/125000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (123/104) (369839318277139/200000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(123/104),(369839318277139/200000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (3081/2048) (833448559771639/1000000000000000) (36785104894609/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2340 ⟨(3081/2048),(833448559771639/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3081/2048),(36785104894609/40000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (3321/3200) (276803819107589/200000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(3321/3200),(276803819107589/200000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.tail (3321/3592) (110348768406277/100000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(3321/3592),(110348768406277/100000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (13345/11232) (373878343503801/200000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(13345/11232),(373878343503801/200000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (3093/2048) (418555716190953/500000000000000) (463200288421761/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2352 ⟨(3093/2048),(418555716190953/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3093/2048),(463200288421761/500000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (2669/2560) (698636796582967/500000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(2669/2560),(698636796582967/500000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.tail (13345/14368) (1112897391559333/1000000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(13345/14368),(1112897391559333/1000000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (6703/4048) (595522567639651/125000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(6703/4048),(595522567639651/125000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (2641/2048) (702854534439183/1000000000000000) (22048529563583/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1896 ⟨(2641/2048),(702854534439183/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2641/2048),(22048529563583/31250000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (6703/4832) (2783717276281831/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(6703/4832),(2783717276281831/1000000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (357/256) (765812762539221/1000000000000000) (802560080317073/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2112 ⟨(357/256),(765812762539221/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(357/256),(802560080317073/1000000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (13467/8096) (967303287911433/200000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(13467/8096),(967303287911433/200000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (663/512) (706039706348811/1000000000000000) (710216881942737/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1908 ⟨(663/512),(706039706348811/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(663/512),(710216881942737/1000000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (13467/9664) (2819082159004521/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(13467/9664),(2819082159004521/1000000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (2867/2048) (769075678084783/1000000000000000) (807882100071681/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2124 ⟨(2867/2048),(769075678084783/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2867/2048),(807882100071681/1000000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (6703/5616) (9449036975863/5000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(6703/5616),(9449036975863/5000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (1553/1024) (841086273482403/1000000000000000) (933804566452983/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2364 ⟨(1553/1024),(841086273482403/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1553/1024),(933804566452983/1000000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (6703/6400) (1410655026692377/1000000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(6703/6400),(1410655026692377/1000000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.tail (6703/7184) (224477467583429/200000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(6703/7184),(224477467583429/200000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (4489/3744) (1910446032995619/1000000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(4489/3744),(1910446032995619/1000000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (1559/1024) (844761622622403/1000000000000000) (1881402870069/2000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2376 ⟨(1559/1024),(844761622622403/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1559/1024),(1881402870069/2000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (13467/12800) (1424164611759147/1000000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(13467/12800),(1424164611759147/1000000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.tail (13467/14368) (1131958207352463/1000000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(13467/14368),(1131958207352463/1000000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (1691/620) (20308879080996397/500000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(1691/620),(20308879080996397/500000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (2311/2048) (608896333893671/1000000000000000) (115600581388503/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1572 ⟨(2311/2048),(608896333893671/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2311/2048),(115600581388503/200000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (1691/816) (342404872217647/31250000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(1691/816),(342404872217647/31250000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (2475/2048) (655219499210917/1000000000000000) (5108660063099/8000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1728 ⟨(2475/2048),(655219499210917/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2475/2048),(5108660063099/8000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (13589/4960) (41629212247891557/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(13589/4960),(41629212247891557/1000000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (2321/2048) (611701384974609/1000000000000000) (581554836738437/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1584 ⟨(2321/2048),(611701384974609/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2321/2048),(581554836738437/1000000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (13589/6528) (11163652887695569/1000000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(13589/6528),(11163652887695569/1000000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (1243/1024) (658351877591697/1000000000000000) (321416808087641/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1740 ⟨(1243/1024),(658351877591697/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1243/1024),(321416808087641/500000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.tail (1365/496) (42665853331157409/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(1365/496),(42665853331157409/1000000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (2331/2048) (153627222785501/250000000000000) (585124300160943/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1584 ⟨(2331/2048),(153627222785501/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2331/2048),(585124300160943/1000000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.tail (2275/1088) (5687124544885631/500000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(2275/1088),(5687124544885631/500000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (39/32) (66120237420121/100000000000000) (161680023194897/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1752 ⟨(39/32),(66120237420121/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(39/32),(161680023194897/250000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.tail (13711/4960) (10932077153153583/250000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(13711/4960),(10932077153153583/250000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (2341/2048) (308659434518599/500000000000000) (29435573882627/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1596 ⟨(2341/2048),(308659434518599/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2341/2048),(29435573882627/50000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.tail (13711/6528) (5794409036971933/500000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(13711/6528),(5794409036971933/500000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (1253/1024) (66405563265063/100000000000000) (325313794589433/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1764 ⟨(1253/1024),(66405563265063/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1253/1024),(325313794589433/500000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.tail (1691/1012) (4909950634368973/1000000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(1691/1012),(4909950634368973/1000000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (2663/2048) (354614294334043/500000000000000) (714910851186531/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1920 ⟨(2663/2048),(354614294334043/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2663/2048),(714910851186531/1000000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.tail (1691/1208) (2854896324037829/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(1691/1208),(2854896324037829/1000000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (2879/2048) (772640115508821/1000000000000000) (101716426152621/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2136 ⟨(2879/2048),(772640115508821/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2879/2048),(101716426152621/125000000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.tail (13589/8096) (4984499801296571/1000000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(13589/8096),(4984499801296571/1000000000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (1337/1024) (712421208900507/1000000000000000) (719635213562857/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1932 ⟨(1337/1024),(712421208900507/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1337/1024),(719635213562857/1000000000000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.tail (13589/9664) (90348921223473/31250000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(13589/9664),(90348921223473/31250000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.lens (2891/2048) (776209699504017/1000000000000000) (204906670643537/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2148 ⟨(2891/2048),(776209699504017/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2891/2048),(204906670643537/250000000000000)⟩ (by decide +kernel))
private def w120 := EndpointWitness.tail (1691/1404) (1931310065942119/1000000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(1691/1404),(1931310065942119/1000000000000000)⟩ (by decide +kernel))
private def w121 := EndpointWitness.lens (3131/2048) (424375049106253/500000000000000) (94824170244581/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2388 ⟨(3131/2048),(424375049106253/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3131/2048),(94824170244581/100000000000000)⟩ (by decide +kernel))
private def w122 := EndpointWitness.tail (1691/1600) (1437803575650097/1000000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(1691/1600),(1437803575650097/1000000000000000)⟩ (by decide +kernel))
private def w123 := EndpointWitness.tail (1691/1796) (45664427596641/40000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(1691/1796),(45664427596641/40000000000000)⟩ (by decide +kernel))
private def w124 := EndpointWitness.tail (13589/11232) (488100488889589/250000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(13589/11232),(488100488889589/250000000000000)⟩ (by decide +kernel))
private def w125 := EndpointWitness.lens (3143/2048) (852438143318099/1000000000000000) (955266281408839/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2400 ⟨(3143/2048),(852438143318099/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3143/2048),(955266281408839/1000000000000000)⟩ (by decide +kernel))
private def w126 := EndpointWitness.tail (13589/12800) (1451573157402551/1000000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(13589/12800),(1451573157402551/1000000000000000)⟩ (by decide +kernel))
private def w127 := EndpointWitness.tail (13589/14368) (287836370385699/250000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(13589/14368),(287836370385699/250000000000000)⟩ (by decide +kernel))
private def w128 := EndpointWitness.tail (6825/4048) (253009043463821/50000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(6825/4048),(253009043463821/50000000000000)⟩ (by decide +kernel))
private def w129 := EndpointWitness.lens (2685/2048) (715617594762181/1000000000000000) (724390333994167/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1944 ⟨(2685/2048),(715617594762181/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2685/2048),(724390333994167/1000000000000000)⟩ (by decide +kernel))
private def w130 := EndpointWitness.tail (6825/4832) (182993462789151/62500000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(6825/4832),(182993462789151/62500000000000)⟩ (by decide +kernel))
private def w131 := EndpointWitness.lens (2903/2048) (1523016547341/1953125000000) (825568552364159/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2160 ⟨(2903/2048),(1523016547341/1953125000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2903/2048),(825568552364159/1000000000000000)⟩ (by decide +kernel))
private def w132 := EndpointWitness.tail (13711/8096) (1284252756070459/250000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(13711/8096),(1284252756070459/250000000000000)⟩ (by decide +kernel))
private def w133 := EndpointWitness.lens (337/256) (143763554836883/200000000000000) (729176582619551/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1956 ⟨(337/256),(143763554836883/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(337/256),(729176582619551/1000000000000000)⟩ (by decide +kernel))
private def w134 := EndpointWitness.tail (13711/9664) (296509195417947/100000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(13711/9664),(296509195417947/100000000000000)⟩ (by decide +kernel))
private def w135 := EndpointWitness.lens (1457/1024) (39153297087447/50000000000000) (415528374408723/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2172 ⟨(1457/1024),(39153297087447/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1457/1024),(415528374408723/500000000000000)⟩ (by decide +kernel))
private def w136 := EndpointWitness.tail (175/144) (493431047568301/250000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(175/144),(493431047568301/250000000000000)⟩ (by decide +kernel))
private def w137 := EndpointWitness.lens (789/512) (428220246810301/500000000000000) (962947016332491/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2412 ⟨(789/512),(428220246810301/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(789/512),(962947016332491/1000000000000000)⟩ (by decide +kernel))
private def w138 := EndpointWitness.tail (273/256) (1465474607919869/1000000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(273/256),(1465474607919869/1000000000000000)⟩ (by decide +kernel))
private def w139 := EndpointWitness.tail (6825/7184) (1161163284102151/1000000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(6825/7184),(1161163284102151/1000000000000000)⟩ (by decide +kernel))
private def w140 := EndpointWitness.tail (13711/11232) (199527928569173/100000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(13711/11232),(199527928569173/100000000000000)⟩ (by decide +kernel))
private def w141 := EndpointWitness.lens (99/64) (172028291755877/200000000000000) (970103245858277/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2424 ⟨(99/64),(172028291755877/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(99/64),(970103245858277/1000000000000000)⟩ (by decide +kernel))
private def w142 := EndpointWitness.tail (13711/12800) (1479509190085083/1000000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(13711/12800),(1479509190085083/1000000000000000)⟩ (by decide +kernel))
private def w143 := EndpointWitness.tail (13711/14368) (146383100681059/125000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(13711/14368),(146383100681059/125000000000000)⟩ (by decide +kernel))
private def w144 := EndpointWitness.tail (3443/1240) (1400538153484311/31250000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(3443/1240),(1400538153484311/31250000000000)⟩ (by decide +kernel))
private def w145 := EndpointWitness.lens (2351/2048) (124026267080667/200000000000000) (592316551757851/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1608 ⟨(2351/2048),(124026267080667/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2351/2048),(592316551757851/1000000000000000)⟩ (by decide +kernel))
private def w146 := EndpointWitness.tail (3443/1632) (11807434784573413/1000000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(3443/1632),(11807434784573413/1000000000000000)⟩ (by decide +kernel))
private def w147 := EndpointWitness.lens (2517/2048) (667197429057329/1000000000000000) (40934398646589/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1776 ⟨(2517/2048),(667197429057329/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2517/2048),(40934398646589/62500000000000)⟩ (by decide +kernel))
private def w148 := EndpointWitness.tail (13833/4960) (4593324905438003/100000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(13833/4960),(4593324905438003/100000000000000)⟩ (by decide +kernel))
private def w149 := EndpointWitness.lens (295/256) (622664696696607/1000000000000000) (297788286324611/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1620 ⟨(295/256),(622664696696607/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(295/256),(297788286324611/500000000000000)⟩ (by decide +kernel))
private def w150 := EndpointWitness.tail (4611/2176) (12030175579804339/1000000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(4611/2176),(12030175579804339/1000000000000000)⟩ (by decide +kernel))
private def w151 := EndpointWitness.lens (2527/2048) (167514137004367/250000000000000) (329451371403873/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1788 ⟨(2527/2048),(167514137004367/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2527/2048),(329451371403873/500000000000000)⟩ (by decide +kernel))
private def w152 := EndpointWitness.tail (6947/2480) (47077068273780739/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(6947/2480),(47077068273780739/1000000000000000)⟩ (by decide +kernel))
private def w153 := EndpointWitness.lens (1185/1024) (625481937654213/1000000000000000) (23968646435913/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1632 ⟨(1185/1024),(625481937654213/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1185/1024),(23968646435913/40000000000000)⟩ (by decide +kernel))
private def w154 := EndpointWitness.tail (6947/3264) (766069891139723/62500000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(6947/3264),(766069891139723/62500000000000)⟩ (by decide +kernel))
private def w155 := EndpointWitness.lens (2537/2048) (672918486837427/1000000000000000) (662876824811349/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1800 ⟨(2537/2048),(672918486837427/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2537/2048),(662876824811349/1000000000000000)⟩ (by decide +kernel))
private def w156 := EndpointWitness.tail (2791/992) (48249370616705227/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(2791/992),(48249370616705227/1000000000000000)⟩ (by decide +kernel))
private def w157 := EndpointWitness.lens (595/512) (62830171622351/100000000000000) (75359273414893/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1644 ⟨(595/512),(62830171622351/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(595/512),(75359273414893/125000000000000)⟩ (by decide +kernel))
private def w158 := EndpointWitness.tail (13955/6528) (1248834208609403/100000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(13955/6528),(1248834208609403/100000000000000)⟩ (by decide +kernel))
private def w159 := EndpointWitness.lens (637/512) (169017474780769/250000000000000) (66727367433667/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1812 ⟨(637/512),(169017474780769/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(637/512),(66727367433667/100000000000000)⟩ (by decide +kernel))
private def w160 := EndpointWitness.tail (313/184) (1043001542645121/200000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(313/184),(1043001542645121/200000000000000)⟩ (by decide +kernel))
private def w161 := EndpointWitness.lens (2707/2048) (180505443829087/250000000000000) (733994334887627/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1968 ⟨(2707/2048),(180505443829087/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2707/2048),(733994334887627/1000000000000000)⟩ (by decide +kernel))
private def w162 := EndpointWitness.tail (3443/2416) (600552211178571/200000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(3443/2416),(600552211178571/200000000000000)⟩ (by decide +kernel))
private def w163 := EndpointWitness.lens (1463/1024) (393325389429573/500000000000000) (837089734359979/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2184 ⟨(1463/1024),(393325389429573/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1463/1024),(837089734359979/1000000000000000)⟩ (by decide +kernel))
private def w164 := EndpointWitness.tail (13833/8096) (1058837729584377/200000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(13833/8096),(1058837729584377/200000000000000)⟩ (by decide +kernel))
private def w165 := EndpointWitness.lens (1359/1024) (725229626527623/1000000000000000) (369421985825671/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1980 ⟨(1359/1024),(725229626527623/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(1359/1024),(369421985825671/500000000000000)⟩ (by decide +kernel))
private def w166 := EndpointWitness.tail (13833/9664) (760227178290153/250000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(13833/9664),(760227178290153/250000000000000)⟩ (by decide +kernel))
private def w167 := EndpointWitness.lens (1469/1024) (158048185988779/200000000000000) (105396402687093/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2196 ⟨(1469/1024),(158048185988779/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1469/1024),(105396402687093/125000000000000)⟩ (by decide +kernel))
private def w168 := EndpointWitness.tail (3443/2808) (403413956978399/200000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(3443/2808),(403413956978399/200000000000000)⟩ (by decide +kernel))
private def w169 := EndpointWitness.lens (3181/2048) (864157929134547/1000000000000000) (977928797481781/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2436 ⟨(3181/2048),(864157929134547/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3181/2048),(977928797481781/1000000000000000)⟩ (by decide +kernel))
private def w170 := EndpointWitness.tail (3443/3200) (746839089437811/500000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(3443/3200),(746839089437811/500000000000000)⟩ (by decide +kernel))
private def w171 := EndpointWitness.tail (3443/3592) (118105075947219/100000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(3443/3592),(118105075947219/100000000000000)⟩ (by decide +kernel))
private def w172 := EndpointWitness.tail (1537/1248) (2039098258725087/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(1537/1248),(2039098258725087/1000000000000000)⟩ (by decide +kernel))
private def w173 := EndpointWitness.lens (3193/2048) (433936021615679/500000000000000) (98522076835533/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2448 ⟨(3193/2048),(433936021615679/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3193/2048),(98522076835533/100000000000000)⟩ (by decide +kernel))
private def w174 := EndpointWitness.tail (13833/12800) (301596572295829/200000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(13833/12800),(301596572295829/200000000000000)⟩ (by decide +kernel))
private def w175 := EndpointWitness.tail (13833/14368) (297780466537813/250000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(13833/14368),(297780466537813/250000000000000)⟩ (by decide +kernel))
private def w176 := EndpointWitness.tail (6947/4048) (5374571809108361/1000000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(6947/4048),(5374571809108361/1000000000000000)⟩ (by decide +kernel))
private def w177 := EndpointWitness.lens (2729/2048) (91055169551387/125000000000000) (371862939632371/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1992 ⟨(2729/2048),(91055169551387/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2729/2048),(371862939632371/500000000000000)⟩ (by decide +kernel))
private def w178 := EndpointWitness.tail (6947/4832) (384942625705633/125000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(6947/4832),(384942625705633/125000000000000)⟩ (by decide +kernel))
private def w179 := EndpointWitness.lens (2949/2048) (793536607287631/1000000000000000) (848789101530233/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2208 ⟨(2949/2048),(793536607287631/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2949/2048),(848789101530233/1000000000000000)⟩ (by decide +kernel))
private def w180 := EndpointWitness.tail (13955/8096) (2728087725264649/500000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(13955/8096),(2728087725264649/500000000000000)⟩ (by decide +kernel))
private def w181 := EndpointWitness.lens (685/512) (731656993785581/1000000000000000) (748640449681757/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2004 ⟨(685/512),(731656993785581/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(685/512),(748640449681757/1000000000000000)⟩ (by decide +kernel))
private def w182 := EndpointWitness.tail (13955/9664) (3118664090245743/1000000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(13955/9664),(3118664090245743/1000000000000000)⟩ (by decide +kernel))
private def w183 := EndpointWitness.lens (2961/2048) (39856853302963/50000000000000) (13358835096867/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2220 ⟨(2961/2048),(39856853302963/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2961/2048),(13358835096867/15625000000000)⟩ (by decide +kernel))
private def w184 := EndpointWitness.tail (6947/5616) (2061367306118423/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(6947/5616),(2061367306118423/1000000000000000)⟩ (by decide +kernel))
private def w185 := EndpointWitness.lens (3205/2048) (87159255156539/100000000000000) (992579394139881/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2460 ⟨(3205/2048),(87159255156539/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3201 ⟨(3205/2048),(992579394139881/1000000000000000)⟩ (by decide +kernel))
private def w186 := EndpointWitness.tail (6947/6400) (1522424537410469/1000000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(6947/6400),(1522424537410469/1000000000000000)⟩ (by decide +kernel))
private def w187 := EndpointWitness.tail (6947/7184) (150159856450379/125000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(6947/7184),(150159856450379/125000000000000)⟩ (by decide +kernel))
private def w188 := EndpointWitness.tail (2791/2560) (1537004518629627/1000000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(2791/2560),(1537004518629627/1000000000000000)⟩ (by decide +kernel))
private def w189 := EndpointWitness.tail (13955/15936) (500373727874291/500000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(13955/15936),(500373727874291/500000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitM (.leaf (w4, w5)) (.leaf (w6, w7))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))) (.splitM (.leaf (w12, w13)) (.leaf (w14, w15)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23)))) (.splitT (.splitM (.leaf (w24, w25)) (.leaf (w26, w27))) (.splitM (.leaf (w28, w29)) (.leaf (w30, w31))))) (.splitM (.splitT (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))) (.splitM (.leaf (w36, w37)) (.leaf (w38, w39)))) (.splitT (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitM (.leaf (w44, w45)) (.leaf (w46, w47))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitM (.leaf (w52, w53)) (.leaf (w54, w55))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w56, w57)) (.leaf (w58, w59))) (.splitM (.leaf (w60, w61)) (.leaf (w62, w63)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71)))) (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79))))) (.splitM (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87)))) (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95)))))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))) (.splitM (.leaf (w100, w101)) (.leaf (w102, w103))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w104, w105)) (.leaf (w106, w107))) (.splitM (.leaf (w108, w109)) (.leaf (w110, w111)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w112, w113)) (.leaf (w114, w115))) (.splitM (.leaf (w116, w117)) (.leaf (w118, w119)))) (.splitT (.splitM (.leaf (w120, w121)) (.leaf (w122, w123))) (.splitM (.leaf (w124, w125)) (.leaf (w126, w127))))) (.splitM (.splitT (.splitM (.leaf (w128, w129)) (.leaf (w130, w131))) (.splitM (.leaf (w132, w133)) (.leaf (w134, w135)))) (.splitT (.splitM (.leaf (w136, w137)) (.leaf (w138, w139))) (.splitM (.leaf (w140, w141)) (.leaf (w142, w143))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w144, w145)) (.leaf (w146, w147))) (.splitM (.leaf (w148, w149)) (.leaf (w150, w151))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w152, w153)) (.leaf (w154, w155))) (.splitM (.leaf (w156, w157)) (.leaf (w158, w159)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w160, w161)) (.leaf (w162, w163))) (.splitM (.leaf (w164, w165)) (.leaf (w166, w167)))) (.splitT (.splitM (.leaf (w168, w169)) (.leaf (w170, w171))) (.splitM (.leaf (w172, w173)) (.leaf (w174, w175))))) (.splitM (.splitT (.splitM (.leaf (w176, w177)) (.leaf (w178, w179))) (.splitM (.leaf (w180, w181)) (.leaf (w182, w183)))) (.splitT (.splitM (.leaf (w184, w185)) (.leaf (w186, w187))) (.leaf (w188, w189)))))))

private theorem verified_witnesses : tree_Lemma22Part0257.checkWitness ⟨(163/320),(219/400),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0257 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0257.AllLeaves (TimeAreaData Y) ⟨(163/320),(219/400),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0257 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0257
