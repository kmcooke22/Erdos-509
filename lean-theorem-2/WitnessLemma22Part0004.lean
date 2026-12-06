import WitnessEndpoint
import Lemma22Part0004
import DenseClockReplay0072
import DenseClockReplay0084
import DenseClockReplay0096
import DenseClockReplay0108
import DenseClockReplay0120
import DenseClockReplay0132
import DenseClockReplay0144
import DenseClockReplay0156
import DenseClockReplay0168
import DenseClockReplay0192
import DenseClockReplay0204
import DenseClockReplay0216
import DenseClockReplay0228
import DenseClockReplay0240
import DenseClockReplay0252
import DenseClockReplay0264
import DenseClockReplay0276
import DenseClockReplay0288
import DenseClockReplay0300
import DenseClockReplay0312
import DenseClockReplay0324
import DenseClockReplay0336
import DenseClockReplay0348
import DenseClockReplay0360
import DenseClockReplay0372
import DenseClockReplay0384
import DenseClockReplay0396
import DenseClockReplay0408
import DenseClockReplay0420
import DenseClockReplay0432
import DenseClockReplay0444
import DenseClockReplay0456
import DenseClockReplay0468
import DenseClockReplay0480
import DenseClockReplay0492
import DenseClockReplay0504
import DenseClockReplay0516
import DenseClockReplay0528
import DenseClockReplay0540
import DenseClockReplay0552
import DenseClockReplay0564
import DenseClockReplay0576
import DenseClockReplay0588
import DenseClockReplay0600
import DenseClockReplay0612
import DenseClockReplay0624
import DenseClockReplay0636
import DenseClockReplay0648
import DenseClockReplay0660
import DenseClockReplay0672
import DenseClockReplay0696
import DenseClockReplay0708
import DenseClockReplay0720
import DenseClockReplay0732
import DenseClockReplay0744
import DenseClockReplay0756
import DenseClockReplay0780
import DenseClockReplay0792
import DenseClockReplay0804
import DenseClockReplay0816
import DenseClockReplay0828
import DenseClockReplay0840
import DenseClockReplay0852
import DenseClockReplay0888
import DenseClockReplay0900
import DenseClockReplay0912
import DenseClockReplay0924
import DenseClockReplay0936
import DenseClockReplay0948
import DenseClockReplay0960
import DenseClockReplay1008
import DenseClockReplay1020
import DenseClockReplay1032
import DenseClockReplay1044
import DenseClockReplay1056
import DenseClockReplay1068
import DenseClockReplay1080
import DenseClockReplay1140
import DenseClockReplay1152
import DenseClockReplay1164
import DenseClockReplay1176
import DenseClockReplay1188
import DenseClockReplay1200
import DenseClockReplay1212
import DenseClockReplay1224
import DenseClockReplay1296
import DenseClockReplay1308
import DenseClockReplay1320
import DenseClockReplay1332
import DenseClockReplay1344
import DenseClockReplay1368
import DenseClockReplay1380
import DenseClockReplay1392
import DenseClockReplay1488
import DenseClockReplay1500
import DenseClockReplay1512
import DenseClockReplay1524
import DenseClockReplay1536
import DenseClockReplay1560
import DenseClockReplay1572
import DenseClockReplay1584
import DenseClockReplay1716
import DenseClockReplay1728
import DenseClockReplay1740
import DenseClockReplay1752
import DenseClockReplay1764
import DenseClockReplay1788
import DenseClockReplay1800
import DenseClockReplay1812
import DenseClockReplay1980
import DenseClockReplay1992
import DenseClockReplay2016
import DenseClockReplay2028
import DenseClockReplay2040
import DenseClockReplay2064
import DenseClockReplay2076
import DenseClockReplay2088
import DenseClockReplay2304
import DenseClockReplay2328
import DenseClockReplay2340
import DenseClockReplay2364
import DenseClockReplay2376
import DenseClockReplay2400
import DenseClockReplay2412
import DenseClockReplay2424
import LensAreaReplay0705
import LensAreaReplay0769
import LensAreaReplay0833
import LensAreaReplay0897
import LensAreaReplay0961
import LensAreaReplay1025
import LensAreaReplay1089
import LensAreaReplay1153
import LensAreaReplay1217
import LensAreaReplay1281
import LensAreaReplay1345
import LensAreaReplay1409
import LensAreaReplay1473
import LensAreaReplay1537
import LensAreaReplay1601
import LensAreaReplay1665
import LensAreaReplay1729
import LensAreaReplay1793
import LensAreaReplay1857
import LensAreaReplay1921
import LensAreaReplay1985
import LensAreaReplay2049
import LensAreaReplay2113
import LensAreaReplay2177
import LensAreaReplay2241
import LensAreaReplay2305
import LensAreaReplay2433
import LensAreaReplay2497
import LensAreaReplay2689
import LensAreaReplay2753
import LensAreaReplay2817
import LensAreaReplay3009
import LensAreaReplay3073
import LensAreaReplay3137
import TailReplay0640
import TailReplay0704
import TailReplay0768
import TailReplay0832
import TailReplay0896
import TailReplay1728
import TailReplay2112
import TailReplay2176
import TailReplay3072
import TailReplay3136
import TailReplay3392

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (593/228) (31535725322915223/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(593/228),(31535725322915223/1000000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (365/1024) (4679129427917/25000000000000) (76945077779897/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0072 ⟨(365/1024),(4679129427917/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(365/1024),(76945077779897/500000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (3183/1216) (8152051894452397/250000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(3183/1216),(8152051894452397/250000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (367/1024) (47049162050127/250000000000000) (154762766021367/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0072 ⟨(367/1024),(47049162050127/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(367/1024),(154762766021367/1000000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (593/424) (71194266653293/25000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(593/424),(71194266653293/25000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (777/2048) (6227851747859/31250000000000) (164175128846171/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(777/2048),(6227851747859/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(777/2048),(164175128846171/1000000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (4805/1824) (8429290832458547/250000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(4805/1824),(8429290832458547/250000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (739/2048) (94743062346013/500000000000000) (77927111819887/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0084 ⟨(739/2048),(94743062346013/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(739/2048),(77927111819887/500000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (9671/2080) (1897713683287700491/1000000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(9671/2080),(1897713683287700491/1000000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (93/256) (4769393878347/25000000000000) (156946458488453/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0084 ⟨(93/256),(4769393878347/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(93/256),(156946458488453/1000000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (509/192) (1743191649369213/50000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(509/192),(1743191649369213/50000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (767/2048) (24588758636341/125000000000000) (161980917772229/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(767/2048),(24588758636341/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(767/2048),(161980917772229/1000000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (4805/3392) (2952060635201333/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(4805/3392),(2952060635201333/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (787/2048) (100936545980861/500000000000000) (166372630419453/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0108 ⟨(787/2048),(100936545980861/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(787/2048),(166372630419453/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (593/620) (9188887700121/7812500000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(593/620),(9188887700121/7812500000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (13/32) (42699925002287/200000000000000) (176303409445857/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(13/32),(42699925002287/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(13/32),(176303409445857/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (9549/9920) (74420751733717/62500000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(9549/9920),(74420751733717/62500000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (837/2048) (26849039957807/125000000000000) (35482239293091/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(837/2048),(26849039957807/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(837/2048),(35482239293091/200000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.lens (191/128) (82583650689589/100000000000000) (905703174147819/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2304 ⟨(191/128),(82583650689589/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(191/128),(905703174147819/1000000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (895/2048) (1795317975449/7812500000000) (190328628504039/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(895/2048),(1795317975449/7812500000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(895/2048),(190328628504039/1000000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.lens (2723/2048) (72668902119337/100000000000000) (741058996620687/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1980 ⟨(2723/2048),(72668902119337/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2723/2048),(741058996620687/1000000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (465/1024) (59717413001029/250000000000000) (198186102866921/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0216 ⟨(465/1024),(59717413001029/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(465/1024),(198186102866921/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.lens (3073/2048) (831009932246003/1000000000000000) (915144687997019/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2328 ⟨(3073/2048),(831009932246003/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3073/2048),(915144687997019/1000000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (225/512) (11554784512691/50000000000000) (191448165286223/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(225/512),(11554784512691/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(225/512),(191448165286223/1000000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.lens (2739/2048) (731364500886419/1000000000000000) (149638462086977/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1992 ⟨(2739/2048),(731364500886419/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2739/2048),(149638462086977/200000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (117/256) (48085057173373/200000000000000) (19953802878157/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0216 ⟨(117/256),(48085057173373/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(117/256),(19953802878157/100000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (31/32) (241093306147973/200000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(31/32),(241093306147973/200000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (843/2048) (108171892575981/500000000000000) (89370862125019/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(843/2048),(108171892575981/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(843/2048),(89370862125019/500000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (9671/9920) (1220383363243127/1000000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(9671/9920),(1220383363243127/1000000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (53/128) (217636867628359/1000000000000000) (8992574542187/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(53/128),(217636867628359/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(53/128),(8992574542187/50000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.lens (3091/2048) (52281283809643/62500000000000) (462633837930713/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2340 ⟨(3091/2048),(52281283809643/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3091/2048),(462633837930713/500000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (453/1024) (58162482038513/250000000000000) (192792897980067/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(453/1024),(58162482038513/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(453/1024),(192792897980067/1000000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.lens (2755/2048) (147209660712467/200000000000000) (755395494494727/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2016 ⟨(2755/2048),(147209660712467/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2755/2048),(755395494494727/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (471/1024) (48396240967031/200000000000000) (20089142717559/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(471/1024),(48396240967031/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(471/1024),(20089142717559/100000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.lens (777/512) (210424603136689/250000000000000) (934949858350361/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2364 ⟨(777/512),(210424603136689/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(777/512),(934949858350361/1000000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (57/128) (117102220657259/500000000000000) (48534761722651/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(57/128),(117102220657259/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(57/128),(48534761722651/250000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.lens (1385/1024) (29617880309231/40000000000000) (762213041916549/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2028 ⟨(1385/1024),(29617880309231/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(1385/1024),(762213041916549/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (947/2048) (243278023191233/1000000000000000) (202020392183049/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(947/2048),(243278023191233/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(947/2048),(202020392183049/1000000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (2433/520) (1006175492817771879/500000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(2433/520),(1006175492817771879/500000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (187/512) (191807571067121/1000000000000000) (15782080995433/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0084 ⟨(187/512),(191807571067121/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(187/512),(15782080995433/100000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (811/304) (9012374785816583/250000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(811/304),(9012374785816583/250000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (193/512) (198000581913563/1000000000000000) (16307761500899/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(193/512),(198000581913563/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(193/512),(16307761500899/100000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (9793/2080) (8535653244324419/4000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(9793/2080),(8535653244324419/4000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (753/2048) (193097481378643/1000000000000000) (158914458758053/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0084 ⟨(753/2048),(193097481378643/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(753/2048),(158914458758053/1000000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (9793/3648) (1491019520373001/40000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(9793/3648),(1491019520373001/40000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.tail (2433/1696) (765042467916041/250000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(2433/1696),(765042467916041/250000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.lens (797/2048) (204455586011279/1000000000000000) (42143367709413/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0108 ⟨(797/2048),(204455586011279/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(797/2048),(42143367709413/250000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.tail (379/80) (282852373400149193/125000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(379/80),(282852373400149193/125000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.lens (379/1024) (48596887177021/250000000000000) (1250069542327/7812500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0084 ⟨(379/1024),(48596887177021/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(379/1024),(1250069542327/7812500000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.tail (4927/1824) (9635792724965471/250000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(4927/1824),(9635792724965471/250000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.lens (391/1024) (50145523061623/250000000000000) (165273465304449/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(391/1024),(50145523061623/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(391/1024),(165273465304449/1000000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.tail (1983/416) (2399511611952052583/1000000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(1983/416),(2399511611952052583/1000000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.lens (381/1024) (97709858181069/500000000000000) (40221257782511/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0084 ⟨(381/1024),(97709858181069/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(381/1024),(40221257782511/250000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.tail (3305/1216) (797079315310009/20000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(3305/1216),(797079315310009/20000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.lens (393/1024) (50403719723417/250000000000000) (83076365406849/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0108 ⟨(393/1024),(50403719723417/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(393/1024),(83076365406849/500000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.tail (4927/3392) (1586119121635587/500000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(4927/3392),(1586119121635587/500000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.lens (807/2048) (207038746928777/1000000000000000) (42694424672379/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(807/2048),(207038746928777/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(807/2048),(42694424672379/250000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.tail (2433/2480) (1235484781453463/1000000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(2433/2480),(1235484781453463/1000000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.lens (853/2048) (54732532044737/250000000000000) (180962167224709/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0156 ⟨(853/2048),(54732532044737/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(853/2048),(180962167224709/1000000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.tail (9793/9920) (625386534747039/500000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(9793/9920),(625386534747039/500000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.lens (859/2048) (110241138737669/500000000000000) (45574047154583/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0156 ⟨(859/2048),(110241138737669/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(859/2048),(45574047154583/250000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (3125/2048) (423454187259273/500000000000000) (118094079744149/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2376 ⟨(3125/2048),(423454187259273/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3125/2048),(118094079744149/125000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.lens (917/2048) (117750040316381/500000000000000) (39052385508569/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(917/2048),(117750040316381/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(917/2048),(39052385508569/200000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (1393/1024) (372573596906107/500000000000000) (769555163590183/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2040 ⟨(1393/1024),(372573596906107/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(1393/1024),(769555163590183/1000000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.lens (953/2048) (48966893998457/200000000000000) (101688259841149/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(953/2048),(48966893998457/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(953/2048),(101688259841149/500000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (3143/2048) (852438143318099/1000000000000000) (955266281408839/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2400 ⟨(3143/2048),(852438143318099/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3143/2048),(955266281408839/1000000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.lens (923/2048) (29631887942253/125000000000000) (39322140380589/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(923/2048),(29631887942253/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(923/2048),(39322140380589/200000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (1401/1024) (29994238834511/40000000000000) (776970886454017/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2064 ⟨(1401/1024),(29994238834511/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(1401/1024),(776970886454017/1000000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.lens (959/2048) (7699725234713/31250000000000) (20473415198061/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(959/2048),(7699725234713/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(959/2048),(20473415198061/100000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.tail (4927/4176) (459666810401363/250000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(4927/4176),(459666810401363/250000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.lens (27/64) (55443983433777/250000000000000) (22926111074407/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(27/64),(55443983433777/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(27/64),(22926111074407/125000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.tail (4927/4960) (1266250539752653/1000000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(4927/4960),(1266250539752653/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (3305/2784) (1865722287512717/1000000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(3305/2784),(1865722287512717/1000000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (869/2048) (139418607287/625000000000) (18452251845557/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(869/2048),(139418607287/625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(869/2048),(18452251845557/100000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (1983/1984) (640959766615553/500000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(1983/1984),(640959766615553/500000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (901/2048) (46270942174359/200000000000000) (191672189526599/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(901/2048),(46270942174359/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(901/2048),(191672189526599/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.lens (395/256) (214418363467587/250000000000000) (241331325736267/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2412 ⟨(395/256),(214418363467587/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(395/256),(241331325736267/250000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (929/2048) (3728287613649/15625000000000) (12372557765169/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0216 ⟨(929/2048),(3728287613649/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(929/2048),(12372557765169/62500000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.lens (1409/1024) (754573432236331/1000000000000000) (392230767426107/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2076 ⟨(1409/1024),(754573432236331/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(1409/1024),(392230767426107/500000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (965/2048) (24794823773333/100000000000000) (206093300562499/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(965/2048),(24794823773333/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(965/2048),(206093300562499/1000000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.lens (3177/2048) (172584260543311/200000000000000) (12193909788131/12500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2424 ⟨(3177/2048),(172584260543311/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3177/2048),(12193909788131/12500000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (935/2048) (240165993810783/1000000000000000) (39862521169353/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0216 ⟨(935/2048),(240165993810783/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(935/2048),(39862521169353/200000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.lens (1417/1024) (75929967239837/100000000000000) (198007115473651/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2088 ⟨(1417/1024),(75929967239837/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(1417/1024),(198007115473651/250000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (971/2048) (62376390662351/250000000000000) (207453976953523/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(971/2048),(62376390662351/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(971/2048),(207453976953523/1000000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.lens (613/512) (648680600023159/1000000000000000) (157443472468841/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1716 ⟨(613/512),(648680600023159/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(613/512),(157443472468841/250000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (121/256) (248726863230203/1000000000000000) (51693361764977/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(121/256),(248726863230203/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(121/256),(51693361764977/250000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.lens (557/512) (585706996000199/1000000000000000) (549175448677997/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1488 ⟨(557/512),(585706996000199/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(557/512),(549175448677997/1000000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (1009/2048) (129687796350281/500000000000000) (54026955745293/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0288 ⟨(1009/2048),(129687796350281/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1009/2048),(54026955745293/250000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.lens (2467/2048) (2550560456499/3906250000000) (635506436185057/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1728 ⟨(2467/2048),(2550560456499/3906250000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2467/2048),(635506436185057/1000000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (487/1024) (62571084060029/250000000000000) (13008430730657/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(487/1024),(62571084060029/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(487/1024),(13008430730657/62500000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.lens (1121/1024) (73700883646811/125000000000000) (553958287831457/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1500 ⟨(1121/1024),(73700883646811/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1121/1024),(553958287831457/1000000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (1015/2048) (16308446237087/62500000000000) (108740029733717/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(1015/2048),(16308446237087/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1015/2048),(108740029733717/500000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.lens (2041/2048) (534029789281647/1000000000000000) (122030474817213/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1296 ⟨(2041/2048),(534029789281647/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2041/2048),(122030474817213/250000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (1053/2048) (135409793104491/500000000000000) (226209132680117/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(1053/2048),(135409793104491/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1053/2048),(226209132680117/1000000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.lens (941/1024) (490651937190407/1000000000000000) (439890767340487/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(941/1024),(490651937190407/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(941/1024),(439890767340487/1000000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (551/1024) (141792296152413/500000000000000) (237566257620843/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0372 ⟨(551/1024),(141792296152413/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(551/1024),(237566257620843/1000000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.lens (1027/1024) (537598308829303/1000000000000000) (492206270277843/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨(1027/1024),(537598308829303/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1027/1024),(492206270277843/1000000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (265/512) (68160452130747/250000000000000) (113912236961091/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(265/512),(68160452130747/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(265/512),(113912236961091/500000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.lens (947/1024) (493909098364057/1000000000000000) (443425408384127/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(947/1024),(493909098364057/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(947/1024),(443425408384127/1000000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (1109/2048) (285409995050269/1000000000000000) (11959918083139/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0384 ⟨(1109/2048),(285409995050269/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1109/2048),(11959918083139/50000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.lens (2481/2048) (65692765920163/100000000000000) (640898191600287/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1740 ⟨(2481/2048),(65692765920163/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2481/2048),(640898191600287/1000000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (245/512) (25184210693377/100000000000000) (104748940748173/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(245/512),(25184210693377/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(245/512),(104748940748173/500000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.lens (2255/2048) (593232648802339/1000000000000000) (111685575922109/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1512 ⟨(2255/2048),(593232648802339/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2255/2048),(111685575922109/200000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (1021/2048) (4101484348161/15625000000000) (43770784290909/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(1021/2048),(4101484348161/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1021/2048),(43770784290909/200000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.lens (39/32) (66120237420121/100000000000000) (161680023194897/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1752 ⟨(39/32),(66120237420121/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(39/32),(161680023194897/250000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (493/1024) (25340017730853/100000000000000) (210862428107177/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(493/1024),(25340017730853/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(493/1024),(210862428107177/1000000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.lens (2269/2048) (597141557401847/1000000000000000) (281636140065953/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1524 ⟨(2269/2048),(597141557401847/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2269/2048),(281636140065953/500000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (257/512) (264315229450377/1000000000000000) (55114707701401/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(257/512),(264315229450377/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(257/512),(55114707701401/250000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.lens (1033/1024) (540895393574357/1000000000000000) (495996544431743/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(1033/1024),(540895393574357/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1033/1024),(495996544431743/1000000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (1067/2048) (274464475408343/1000000000000000) (114721075458113/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(1067/2048),(274464475408343/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1067/2048),(114721075458113/500000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.lens (953/1024) (49716888957131/100000000000000) (446976502468001/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(953/1024),(49716888957131/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(953/1024),(446976502468001/1000000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (279/512) (28723586523973/100000000000000) (48166587963667/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0384 ⟨(279/512),(28723586523973/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(279/512),(48166587963667/200000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.lens (2079/2048) (272235293522473/500000000000000) (31257794421691/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(2079/2048),(272235293522473/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2079/2048),(31257794421691/62500000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (1073/2048) (276027117614241/1000000000000000) (57707651259987/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0348 ⟨(1073/2048),(276027117614241/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1073/2048),(57707651259987/250000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.lens (1917/2048) (20006374452907/40000000000000) (450246293794993/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(1917/2048),(20006374452907/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1917/2048),(450246293794993/1000000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (1123/2048) (289062206167639/1000000000000000) (15154375763937/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0396 ⟨(1123/2048),(289062206167639/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1123/2048),(15154375763937/62500000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.lens (873/1024) (9078286886303/20000000000000) (25057669826381/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1008 ⟨(873/1024),(9078286886303/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(873/1024),(25057669826381/62500000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (289/512) (148839269694283/500000000000000) (250221847851747/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0420 ⟨(289/512),(148839269694283/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(289/512),(250221847851747/1000000000000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.lens (407/512) (422285945686493/1000000000000000) (368601196122707/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(407/512),(422285945686493/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(407/512),(368601196122707/1000000000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.lens (607/1024) (62569797438157/200000000000000) (263988269030621/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0480 ⟨(607/1024),(62569797438157/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(607/1024),(263988269030621/1000000000000000)⟩ (by decide +kernel))
private def w120 := EndpointWitness.lens (1757/2048) (456874079674061/1000000000000000) (202001655128019/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1020 ⟨(1757/2048),(456874079674061/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1757/2048),(202001655128019/500000000000000)⟩ (by decide +kernel))
private def w121 := EndpointWitness.lens (1163/2048) (149753816896551/500000000000000) (50374712825477/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0432 ⟨(1163/2048),(149753816896551/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(1163/2048),(50374712825477/200000000000000)⟩ (by decide +kernel))
private def w122 := EndpointWitness.lens (819/1024) (212478977039107/500000000000000) (371290881876713/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0900 ⟨(819/1024),(212478977039107/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(819/1024),(371290881876713/1000000000000000)⟩ (by decide +kernel))
private def w123 := EndpointWitness.lens (611/1024) (157472104047801/500000000000000) (26590182474821/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0492 ⟨(611/1024),(157472104047801/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(611/1024),(26590182474821/100000000000000)⟩ (by decide +kernel))
private def w124 := EndpointWitness.lens (381/512) (394583783182203/1000000000000000) (341132173029763/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0780 ⟨(381/512),(394583783182203/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(381/512),(341132173029763/1000000000000000)⟩ (by decide +kernel))
private def w125 := EndpointWitness.lens (5/8) (20634703043383/62500000000000) (279886960782583/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0540 ⟨(5/8),(20634703043383/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(5/8),(279886960782583/1000000000000000)⟩ (by decide +kernel))
private def w126 := EndpointWitness.lens (1433/2048) (185233687998551/500000000000000) (158900264095723/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(1433/2048),(185233687998551/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1433/2048),(158900264095723/500000000000000)⟩ (by decide +kernel))
private def w127 := EndpointWitness.lens (169/256) (87272669845289/250000000000000) (5950708573807/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0612 ⟨(169/256),(87272669845289/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(169/256),(5950708573807/20000000000000)⟩ (by decide +kernel))
private def w128 := EndpointWitness.lens (767/1024) (198620380896481/500000000000000) (42966858254919/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(767/1024),(198620380896481/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(767/1024),(42966858254919/125000000000000)⟩ (by decide +kernel))
private def w129 := EndpointWitness.lens (161/256) (166128121131783/500000000000000) (281831795123249/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0552 ⟨(161/256),(166128121131783/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(161/256),(281831795123249/1000000000000000)⟩ (by decide +kernel))
private def w130 := EndpointWitness.lens (721/1024) (372847652488653/1000000000000000) (320080599712067/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0708 ⟨(721/1024),(372847652488653/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(721/1024),(320080599712067/1000000000000000)⟩ (by decide +kernel))
private def w131 := EndpointWitness.lens (1361/2048) (351461889926449/1000000000000000) (299765024916681/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0624 ⟨(1361/2048),(351461889926449/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1361/2048),(299765024916681/1000000000000000)⟩ (by decide +kernel))
private def w132 := EndpointWitness.lens (221/256) (57479476847437/125000000000000) (203547985246533/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(221/256),(57479476847437/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(221/256),(203547985246533/500000000000000)⟩ (by decide +kernel))
private def w133 := EndpointWitness.lens (585/1024) (75334305309293/250000000000000) (31690989044643/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0444 ⟨(585/1024),(75334305309293/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(585/1024),(31690989044643/125000000000000)⟩ (by decide +kernel))
private def w134 := EndpointWitness.lens (103/128) (42763147295961/100000000000000) (74797884601071/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(103/128),(42763147295961/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(103/128),(74797884601071/200000000000000)⟩ (by decide +kernel))
private def w135 := EndpointWitness.lens (615/1024) (31704011014513/100000000000000) (33477381551917/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0492 ⟨(615/1024),(31704011014513/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(615/1024),(33477381551917/125000000000000)⟩ (by decide +kernel))
private def w136 := EndpointWitness.lens (1779/2048) (115699891502299/250000000000000) (410200830662001/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(1779/2048),(115699891502299/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1779/2048),(410200830662001/1000000000000000)⟩ (by decide +kernel))
private def w137 := EndpointWitness.lens (589/1024) (303428786334529/1000000000000000) (255421845656349/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0444 ⟨(589/1024),(303428786334529/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(589/1024),(255421845656349/1000000000000000)⟩ (by decide +kernel))
private def w138 := EndpointWitness.lens (829/1024) (215153256996551/500000000000000) (94174227199503/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(829/1024),(215153256996551/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(829/1024),(94174227199503/250000000000000)⟩ (by decide +kernel))
private def w139 := EndpointWitness.lens (1237/2048) (63774917439023/200000000000000) (134749832171783/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0504 ⟨(1237/2048),(63774917439023/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1237/2048),(134749832171783/500000000000000)⟩ (by decide +kernel))
private def w140 := EndpointWitness.lens (1543/2048) (199816616230727/500000000000000) (173042051849799/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0804 ⟨(1543/2048),(199816616230727/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1543/2048),(173042051849799/500000000000000)⟩ (by decide +kernel))
private def w141 := EndpointWitness.lens (81/128) (334357959420639/1000000000000000) (283780575645509/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0564 ⟨(81/128),(334357959420639/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(81/128),(283780575645509/1000000000000000)⟩ (by decide +kernel))
private def w142 := EndpointWitness.lens (1451/2048) (3001831800419/8000000000000) (322366547113647/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0708 ⟨(1451/2048),(3001831800419/8000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1451/2048),(322366547113647/1000000000000000)⟩ (by decide +kernel))
private def w143 := EndpointWitness.lens (1369/2048) (353570452293517/1000000000000000) (301751419081683/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0624 ⟨(1369/2048),(353570452293517/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1369/2048),(301751419081683/1000000000000000)⟩ (by decide +kernel))
private def w144 := EndpointWitness.lens (1553/2048) (80458573117203/200000000000000) (348702013611933/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(1553/2048),(80458573117203/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1553/2048),(348702013611933/1000000000000000)⟩ (by decide +kernel))
private def w145 := EndpointWitness.lens (163/256) (168230202687297/500000000000000) (285733336514603/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0564 ⟨(163/256),(168230202687297/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(163/256),(285733336514603/1000000000000000)⟩ (by decide +kernel))
private def w146 := EndpointWitness.lens (365/512) (188805675767121/500000000000000) (8116460633641/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0720 ⟨(365/512),(188805675767121/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(365/512),(8116460633641/25000000000000)⟩ (by decide +kernel))
private def w147 := EndpointWitness.lens (689/1024) (355943513995997/1000000000000000) (151995628264831/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0636 ⟨(689/1024),(355943513995997/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(689/1024),(151995628264831/500000000000000)⟩ (by decide +kernel))
private def w148 := EndpointWitness.lens (1255/1024) (332598856752481/500000000000000) (652196522960019/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1764 ⟨(1255/1024),(332598856752481/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1255/1024),(652196522960019/1000000000000000)⟩ (by decide +kernel))
private def w149 := EndpointWitness.lens (31/64) (254958549364917/1000000000000000) (212228543195099/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0276 ⟨(31/64),(254958549364917/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(31/64),(212228543195099/1000000000000000)⟩ (by decide +kernel))
private def w150 := EndpointWitness.lens (1141/1024) (15019385423309/25000000000000) (141949956149387/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1536 ⟨(1141/1024),(15019385423309/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1141/1024),(141949956149387/250000000000000)⟩ (by decide +kernel))
private def w151 := EndpointWitness.lens (517/1024) (265875769562943/1000000000000000) (55459063921379/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(517/1024),(265875769562943/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(517/1024),(55459063921379/250000000000000)⟩ (by decide +kernel))
private def w152 := EndpointWitness.lens (2525/2048) (83685562405189/125000000000000) (658110539847971/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1788 ⟨(2525/2048),(83685562405189/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2525/2048),(658110539847971/1000000000000000)⟩ (by decide +kernel))
private def w153 := EndpointWitness.lens (499/1024) (256517225106633/1000000000000000) (213596238474899/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0276 ⟨(499/1024),(256517225106633/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(499/1024),(213596238474899/1000000000000000)⟩ (by decide +kernel))
private def w154 := EndpointWitness.lens (287/256) (302346662202063/500000000000000) (71588437271287/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1560 ⟨(287/256),(302346662202063/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(287/256),(71588437271287/125000000000000)⟩ (by decide +kernel))
private def w155 := EndpointWitness.lens (1041/2048) (13384840075179/50000000000000) (223445354606823/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0324 ⟨(1041/2048),(13384840075179/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1041/2048),(223445354606823/1000000000000000)⟩ (by decide +kernel))
private def w156 := EndpointWitness.lens (2091/2048) (1069870871257/1953125000000) (503955918688109/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1344 ⟨(2091/2048),(1069870871257/1953125000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2091/2048),(503955918688109/1000000000000000)⟩ (by decide +kernel))
private def w157 := EndpointWitness.lens (135/256) (277850618753463/1000000000000000) (7264145989001/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0348 ⟨(135/256),(277850618753463/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(135/256),(7264145989001/31250000000000)⟩ (by decide +kernel))
private def w158 := EndpointWitness.lens (1929/2048) (503424257043059/1000000000000000) (453829475554277/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(1929/2048),(503424257043059/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1929/2048),(453829475554277/1000000000000000)⟩ (by decide +kernel))
private def w159 := EndpointWitness.lens (565/1024) (290889021135319/1000000000000000) (4882191982147/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0396 ⟨(565/1024),(290889021135319/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(565/1024),(4882191982147/20000000000000)⟩ (by decide +kernel))
private def w160 := EndpointWitness.lens (263/256) (551355870335717/1000000000000000) (254064493510029/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1368 ⟨(263/256),(551355870335717/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(263/256),(254064493510029/500000000000000)⟩ (by decide +kernel))
private def w161 := EndpointWitness.lens (1087/2048) (279674573760571/1000000000000000) (234077129944611/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0360 ⟨(1087/2048),(279674573760571/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1087/2048),(234077129944611/1000000000000000)⟩ (by decide +kernel))
private def w162 := EndpointWitness.lens (485/512) (506419446512443/1000000000000000) (457129018048621/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(485/512),(506419446512443/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(485/512),(457129018048621/1000000000000000)⟩ (by decide +kernel))
private def w163 := EndpointWitness.lens (1137/2048) (146358156725523/500000000000000) (49150344159611/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0408 ⟨(1137/2048),(146358156725523/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1137/2048),(49150344159611/200000000000000)⟩ (by decide +kernel))
private def w164 := EndpointWitness.lens (635/512) (673777621188937/1000000000000000) (664073318764853/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1800 ⟨(635/512),(673777621188937/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(635/512),(664073318764853/1000000000000000)⟩ (by decide +kernel))
private def w165 := EndpointWitness.lens (1005/2048) (16146004165047/62500000000000) (840601155639/3906250000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0288 ⟨(1005/2048),(16146004165047/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1005/2048),(840601155639/3906250000000)⟩ (by decide +kernel))
private def w166 := EndpointWitness.lens (2309/2048) (24333424673221/40000000000000) (577294609285741/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1572 ⟨(2309/2048),(24333424673221/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2309/2048),(577294609285741/1000000000000000)⟩ (by decide +kernel))
private def w167 := EndpointWitness.lens (1047/2048) (269258032753789/1000000000000000) (11241319941361/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0324 ⟨(1047/2048),(269258032753789/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1047/2048),(11241319941361/50000000000000)⟩ (by decide +kernel))
private def w168 := EndpointWitness.lens (1277/1024) (338895154084797/500000000000000) (669683260712863/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1812 ⟨(1277/1024),(338895154084797/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1277/1024),(669683260712863/1000000000000000)⟩ (by decide +kernel))
private def w169 := EndpointWitness.lens (1011/2048) (12994770362823/50000000000000) (108282527633209/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0288 ⟨(1011/2048),(12994770362823/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1011/2048),(108282527633209/500000000000000)⟩ (by decide +kernel))
private def w170 := EndpointWitness.lens (2323/2048) (306131344635053/500000000000000) (568620430653/976562500000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1584 ⟨(2323/2048),(306131344635053/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2323/2048),(568620430653/976562500000)⟩ (by decide +kernel))
private def w171 := EndpointWitness.lens (529/512) (554665492273901/1000000000000000) (128000541005097/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1380 ⟨(529/512),(554665492273901/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(529/512),(128000541005097/250000000000000)⟩ (by decide +kernel))
private def w172 := EndpointWitness.lens (1093/2048) (140619163742153/500000000000000) (58867860332079/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0372 ⟨(1093/2048),(140619163742153/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1093/2048),(58867860332079/250000000000000)⟩ (by decide +kernel))
private def w173 := EndpointWitness.lens (61/64) (10193790623423/20000000000000) (115186257031219/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(61/64),(10193790623423/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(61/64),(115186257031219/250000000000000)⟩ (by decide +kernel))
private def w174 := EndpointWitness.lens (143/256) (294544086430101/1000000000000000) (247396397718739/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0408 ⟨(143/256),(294544086430101/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(143/256),(247396397718739/1000000000000000)⟩ (by decide +kernel))
private def w175 := EndpointWitness.lens (2129/2048) (27912719288611/50000000000000) (258110635507929/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1392 ⟨(2129/2048),(27912719288611/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2129/2048),(258110635507929/500000000000000)⟩ (by decide +kernel))
private def w176 := EndpointWitness.lens (275/512) (56612626812019/200000000000000) (59275098450593/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0372 ⟨(275/512),(56612626812019/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(275/512),(59275098450593/250000000000000)⟩ (by decide +kernel))
private def w177 := EndpointWitness.lens (491/512) (512962356946611/1000000000000000) (232189232917011/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(491/512),(512962356946611/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(491/512),(232189232917011/500000000000000)⟩ (by decide +kernel))
private def w178 := EndpointWitness.lens (1151/2048) (29637234339483/100000000000000) (249043650390961/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0420 ⟨(1151/2048),(29637234339483/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1151/2048),(249043650390961/1000000000000000)⟩ (by decide +kernel))
private def w179 := EndpointWitness.lens (1789/2048) (93099129737751/200000000000000) (41303413036693/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(1789/2048),(93099129737751/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1789/2048),(41303413036693/100000000000000)⟩ (by decide +kernel))
private def w180 := EndpointWitness.lens (1185/2048) (305259441578841/1000000000000000) (32135238034451/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0456 ⟨(1185/2048),(305259441578841/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(1185/2048),(32135238034451/125000000000000)⟩ (by decide +kernel))
private def w181 := EndpointWitness.lens (417/512) (216491544445967/500000000000000) (4742667866929/12500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0924 ⟨(417/512),(216491544445967/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(417/512),(4742667866929/12500000000000)⟩ (by decide +kernel))
private def w182 := EndpointWitness.lens (1245/2048) (64194356026899/200000000000000) (13571193238067/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0504 ⟨(1245/2048),(64194356026899/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1245/2048),(13571193238067/50000000000000)⟩ (by decide +kernel))
private def w183 := EndpointWitness.lens (225/256) (234231647333237/500000000000000) (416162654944821/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(225/256),(234231647333237/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(225/256),(416162654944821/1000000000000000)⟩ (by decide +kernel))
private def w184 := EndpointWitness.lens (149/256) (12283624016527/40000000000000) (258744660861239/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0456 ⟨(149/256),(12283624016527/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(149/256),(258744660861239/1000000000000000)⟩ (by decide +kernel))
private def w185 := EndpointWitness.lens (1679/2048) (43592910693769/100000000000000) (382412145657029/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0936 ⟨(1679/2048),(43592910693769/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1679/2048),(382412145657029/1000000000000000)⟩ (by decide +kernel))
private def w186 := EndpointWitness.lens (1253/2048) (40383708612913/125000000000000) (54670366236857/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0516 ⟨(1253/2048),(40383708612913/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1253/2048),(54670366236857/200000000000000)⟩ (by decide +kernel))
private def w187 := EndpointWitness.lens (1563/2048) (101238478012501/250000000000000) (351328051171023/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(1563/2048),(101238478012501/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1563/2048),(351328051171023/1000000000000000)⟩ (by decide +kernel))
private def w188 := EndpointWitness.lens (41/64) (8464089633727/25000000000000) (143845056051613/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0576 ⟨(41/64),(8464089633727/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(41/64),(143845056051613/500000000000000)⟩ (by decide +kernel))
private def w189 := EndpointWitness.lens (1469/2048) (189997394903721/500000000000000) (326956289766339/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0732 ⟨(1469/2048),(189997394903721/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1469/2048),(326956289766339/1000000000000000)⟩ (by decide +kernel))
private def w190 := EndpointWitness.lens (693/1024) (358053733923349/1000000000000000) (305986835877243/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0648 ⟨(693/1024),(358053733923349/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(693/1024),(305986835877243/1000000000000000)⟩ (by decide +kernel))
private def w191 := EndpointWitness.lens (393/512) (25459379473163/62500000000000) (22106156409359/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0828 ⟨(393/512),(25459379473163/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(393/512),(22106156409359/62500000000000)⟩ (by decide +kernel))
private def w192 := EndpointWitness.lens (165/256) (340667504582271/1000000000000000) (18103183562111/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0588 ⟨(165/256),(340667504582271/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(165/256),(18103183562111/62500000000000)⟩ (by decide +kernel))
private def w193 := EndpointWitness.lens (739/1024) (76475859554527/200000000000000) (329260196147807/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(739/1024),(76475859554527/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(739/1024),(329260196147807/1000000000000000)⟩ (by decide +kernel))
private def w194 := EndpointWitness.lens (1395/2048) (9010716850559/25000000000000) (308237099397751/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0660 ⟨(1395/2048),(9010716850559/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1395/2048),(308237099397751/1000000000000000)⟩ (by decide +kernel))
private def w195 := EndpointWitness.lens (1811/2048) (235716502447/500000000000) (419303773575999/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(1811/2048),(235716502447/500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1811/2048),(419303773575999/1000000000000000)⟩ (by decide +kernel))
private def w196 := EndpointWitness.lens (1199/2048) (154461133104937/500000000000000) (130205068316183/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0468 ⟨(1199/2048),(154461133104937/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(1199/2048),(130205068316183/500000000000000)⟩ (by decide +kernel))
private def w197 := EndpointWitness.lens (1689/2048) (438608941309367/1000000000000000) (77029587231567/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0948 ⟨(1689/2048),(438608941309367/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1689/2048),(77029587231567/200000000000000)⟩ (by decide +kernel))
private def w198 := EndpointWitness.lens (1261/2048) (81292064658877/250000000000000) (27528359670009/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0528 ⟨(1261/2048),(81292064658877/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1261/2048),(27528359670009/100000000000000)⟩ (by decide +kernel))
private def w199 := EndpointWitness.lens (911/1024) (474404796082933/1000000000000000) (42245762455789/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(911/1024),(474404796082933/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(911/1024),(42245762455789/100000000000000)⟩ (by decide +kernel))
private def w200 := EndpointWitness.lens (1207/2048) (311016223655241/1000000000000000) (262316894488781/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0468 ⟨(1207/2048),(311016223655241/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(1207/2048),(262316894488781/1000000000000000)⟩ (by decide +kernel))
private def w201 := EndpointWitness.lens (1699/2048) (110322586546511/250000000000000) (193946522999563/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(1699/2048),(110322586546511/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1699/2048),(193946522999563/500000000000000)⟩ (by decide +kernel))
private def w202 := EndpointWitness.lens (317/512) (16350255185333/50000000000000) (276977034130147/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0528 ⟨(317/512),(16350255185333/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(317/512),(276977034130147/1000000000000000)⟩ (by decide +kernel))
private def w203 := EndpointWitness.lens (791/1024) (102503458603471/250000000000000) (89085052852553/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(791/1024),(102503458603471/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(791/1024),(89085052852553/250000000000000)⟩ (by decide +kernel))
private def w204 := EndpointWitness.lens (83/128) (342772168326997/1000000000000000) (291615845980621/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0588 ⟨(83/128),(342772168326997/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(83/128),(291615845980621/1000000000000000)⟩ (by decide +kernel))
private def w205 := EndpointWitness.lens (1487/2048) (48095610419777/125000000000000) (10361568771277/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(1487/2048),(48095610419777/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1487/2048),(10361568771277/31250000000000)⟩ (by decide +kernel))
private def w206 := EndpointWitness.lens (1403/2048) (362540575798191/1000000000000000) (38780253668791/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0660 ⟨(1403/2048),(362540575798191/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1403/2048),(38780253668791/125000000000000)⟩ (by decide +kernel))
private def w207 := EndpointWitness.lens (1591/2048) (412412457060257/1000000000000000) (573959845081/1600000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(1591/2048),(412412457060257/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1591/2048),(573959845081/1600000000000)⟩ (by decide +kernel))
private def w208 := EndpointWitness.lens (167/256) (344877581850867/1000000000000000) (4587263657381/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0600 ⟨(167/256),(344877581850867/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(167/256),(4587263657381/15625000000000)⟩ (by decide +kernel))
private def w209 := EndpointWitness.lens (399/512) (413745534383907/1000000000000000) (360052684135041/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(399/512),(413745534383907/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(399/512),(360052684135041/1000000000000000)⟩ (by decide +kernel))
private def w210 := EndpointWitness.lens (335/512) (172965285715091/500000000000000) (7364273594549/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0600 ⟨(335/512),(172965285715091/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(335/512),(7364273594549/25000000000000)⟩ (by decide +kernel))
private def w211 := EndpointWitness.lens (187/256) (387151554520571/1000000000000000) (66777271996027/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0756 ⟨(187/256),(387151554520571/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(187/256),(66777271996027/200000000000000)⟩ (by decide +kernel))
private def w212 := EndpointWitness.lens (353/512) (182458710851807/500000000000000) (31250290630747/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0672 ⟨(353/512),(182458710851807/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(353/512),(31250290630747/100000000000000)⟩ (by decide +kernel))
private def w213 := EndpointWitness.lens (1501/2048) (48559744369793/125000000000000) (41896974449051/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0756 ⟨(1501/2048),(48559744369793/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1501/2048),(41896974449051/125000000000000)⟩ (by decide +kernel))
private def w214 := EndpointWitness.lens (177/256) (73194824928903/200000000000000) (313509565551727/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0672 ⟨(177/256),(73194824928903/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(177/256),(313509565551727/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitM (.splitT (.splitM (.splitT (.splitM (.splitT (.leaf (w0, w1)) (.leaf (w2, w3))) (.leaf (w4, w5))) (.splitM (.splitT (.leaf (w6, w7)) (.splitM (.leaf (w8, w9)) (.leaf (w10, w11)))) (.leaf (w12, w13)))) (.splitT (.splitM (.splitT (.leaf (w14, w15)) (.leaf (w16, w17))) (.splitT (.splitM (.leaf (w18, w19)) (.leaf (w20, w21))) (.splitM (.leaf (w22, w23)) (.leaf (w24, w25))))) (.splitM (.splitT (.leaf (w26, w27)) (.leaf (w28, w29))) (.splitT (.splitM (.leaf (w30, w31)) (.leaf (w32, w33))) (.splitM (.leaf (w34, w35)) (.leaf (w36, w37))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w38, w39)) (.leaf (w40, w41))) (.splitM (.leaf (w42, w43)) (.leaf (w44, w5)))) (.leaf (w45, w46))) (.splitM (.splitT (.splitM (.leaf (w47, w48)) (.leaf (w49, w50))) (.splitM (.leaf (w51, w52)) (.leaf (w53, w54)))) (.leaf (w55, w56)))) (.splitT (.splitM (.splitT (.leaf (w57, w58)) (.leaf (w59, w60))) (.splitT (.splitM (.leaf (w61, w62)) (.leaf (w63, w64))) (.splitM (.leaf (w65, w66)) (.leaf (w67, w68))))) (.splitM (.splitT (.splitM (.leaf (w69, w70)) (.leaf (w71, w19))) (.splitM (.leaf (w72, w73)) (.leaf (w74, w75)))) (.splitT (.splitM (.leaf (w76, w77)) (.leaf (w78, w79))) (.splitM (.leaf (w80, w81)) (.leaf (w82, w83)))))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w84, w85)) (.leaf (w86, w87))) (.splitM (.leaf (w88, w89)) (.leaf (w90, w91)))) (.splitT (.splitM (.leaf (w92, w93)) (.leaf (w94, w95))) (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))))) (.splitM (.splitT (.splitM (.leaf (w100, w101)) (.leaf (w102, w103))) (.splitM (.leaf (w104, w105)) (.leaf (w106, w107)))) (.splitT (.splitM (.leaf (w108, w109)) (.leaf (w110, w111))) (.splitM (.leaf (w112, w113)) (.leaf (w114, w115)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w116, w117)) (.leaf (w118, w119))) (.splitM (.leaf (w120, w121)) (.leaf (w122, w123)))) (.splitT (.splitM (.leaf (w124, w125)) (.leaf (w126, w127))) (.splitM (.leaf (w128, w129)) (.leaf (w130, w131))))) (.splitM (.splitT (.splitM (.leaf (w132, w133)) (.leaf (w134, w135))) (.splitM (.leaf (w136, w137)) (.leaf (w138, w139)))) (.splitT (.splitM (.leaf (w140, w141)) (.leaf (w142, w143))) (.splitM (.leaf (w144, w145)) (.leaf (w146, w147))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w148, w149)) (.leaf (w150, w151))) (.splitM (.leaf (w152, w153)) (.leaf (w154, w155)))) (.splitT (.splitM (.leaf (w156, w157)) (.leaf (w158, w159))) (.splitM (.leaf (w160, w161)) (.leaf (w162, w163))))) (.splitM (.splitT (.splitM (.leaf (w164, w165)) (.leaf (w166, w167))) (.splitM (.leaf (w168, w169)) (.leaf (w170, w93)))) (.splitT (.splitM (.leaf (w171, w172)) (.leaf (w173, w174))) (.splitM (.leaf (w175, w176)) (.leaf (w177, w178)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w179, w180)) (.leaf (w181, w182))) (.splitM (.leaf (w183, w184)) (.leaf (w185, w186)))) (.splitT (.splitM (.leaf (w187, w188)) (.leaf (w189, w190))) (.splitM (.leaf (w191, w192)) (.leaf (w193, w194))))) (.splitM (.splitT (.splitM (.leaf (w195, w196)) (.leaf (w197, w198))) (.splitM (.leaf (w199, w200)) (.leaf (w201, w202)))) (.splitT (.splitM (.leaf (w203, w204)) (.leaf (w205, w206))) (.splitM (.splitT (.leaf (w207, w208)) (.leaf (w209, w210))) (.splitT (.leaf (w211, w212)) (.leaf (w213, w214)))))))))

private theorem verified_witnesses : tree_Lemma22Part0004.checkWitness ⟨(593/3200),(1247/6400),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0004 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0004.AllLeaves (TimeAreaData Y) ⟨(593/3200),(1247/6400),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0004 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0004
