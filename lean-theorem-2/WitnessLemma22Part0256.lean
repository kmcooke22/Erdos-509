import WitnessEndpoint
import Lemma22Part0256
import DenseClockReplay1200
import DenseClockReplay1212
import DenseClockReplay1224
import DenseClockReplay1236
import DenseClockReplay1248
import DenseClockReplay1260
import DenseClockReplay1272
import DenseClockReplay1284
import DenseClockReplay1296
import DenseClockReplay1308
import DenseClockReplay1320
import DenseClockReplay1332
import DenseClockReplay1344
import DenseClockReplay1356
import DenseClockReplay1368
import DenseClockReplay1380
import DenseClockReplay1392
import DenseClockReplay1404
import DenseClockReplay1416
import DenseClockReplay1428
import DenseClockReplay1440
import DenseClockReplay1452
import DenseClockReplay1464
import DenseClockReplay1476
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
import DenseClockReplay1824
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
import DenseClockReplay2016
import DenseClockReplay2028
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
import DenseClockReplay2232
import DenseClockReplay2244
import DenseClockReplay2256
import DenseClockReplay2268
import DenseClockReplay2352
import DenseClockReplay2364
import DenseClockReplay2376
import DenseClockReplay2400
import DenseClockReplay2412
import DenseClockReplay2424
import DenseClockReplay2436
import DenseClockReplay2448
import DenseClockReplay2460
import LensAreaReplay1921
import LensAreaReplay1985
import LensAreaReplay2049
import LensAreaReplay2113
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
import TailReplay0064
import TailReplay0128
import TailReplay0192
import TailReplay0256
import TailReplay0512
import TailReplay0576
import TailReplay0640
import TailReplay0704
import TailReplay0768
import TailReplay0832
import TailReplay0896
import TailReplay0960
import TailReplay1280
import TailReplay1344
import TailReplay1408
import TailReplay1472
import TailReplay1536
import TailReplay1600
import TailReplay1856
import TailReplay1920
import TailReplay1984
import TailReplay2048
import TailReplay2240
import TailReplay2304
import TailReplay2368
import TailReplay2560
import TailReplay2624
import TailReplay2688
import TailReplay2944
import TailReplay3008
import TailReplay3072
import TailReplay3328

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (377/106) (106636624384884267/500000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(377/106),(106636624384884267/500000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (1943/2048) (101447342394279/200000000000000) (229015699027439/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(1943/2048),(101447342394279/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1943/2048),(229015699027439/500000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (12125/3392) (221083660184597971/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(12125/3392),(221083660184597971/1000000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (1953/2048) (101992432327059/200000000000000) (461047146097689/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(1953/2048),(101992432327059/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1953/2048),(461047146097689/1000000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (377/155) (5627067422642583/250000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(377/155),(5627067422642583/250000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (1037/1024) (67886887275943/125000000000000) (498534224272847/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(1037/1024),(67886887275943/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1037/1024),(498534224272847/1000000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (377/204) (3498372657138369/500000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(377/204),(3498372657138369/500000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (2223/2048) (584315209843211/1000000000000000) (547474891510353/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1476 ⟨(2223/2048),(584315209843211/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2223/2048),(547474891510353/1000000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (2425/992) (23068765453390179/1000000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(2425/992),(23068765453390179/1000000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (521/512) (54584659607553/100000000000000) (501718630470771/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1344 ⟨(521/512),(54584659607553/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(521/512),(501718630470771/1000000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (12125/6528) (178218377136189/25000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(12125/6528),(178218377136189/25000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (1117/1024) (587377900213543/1000000000000000) (551221382789331/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1488 ⟨(1117/1024),(587377900213543/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(1117/1024),(551221382789331/1000000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (6093/1696) (14323756343846429/62500000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(6093/1696),(14323756343846429/62500000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (981/1024) (512416694637677/1000000000000000) (463771673797057/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(981/1024),(512416694637677/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(981/1024),(463771673797057/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (12247/3392) (237573047598367419/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(12247/3392),(237573047598367419/1000000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (1971/2048) (514872780475691/1000000000000000) (466506102303489/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(1971/2048),(514872780475691/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1971/2048),(466506102303489/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (6093/2480) (11821609276489043/500000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(6093/2480),(11821609276489043/500000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1047/1024) (548600181947549/1000000000000000) (504916838513877/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1356 ⟨(1047/1024),(548600181947549/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1047/1024),(504916838513877/1000000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (2031/1088) (3631607385708033/500000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(2031/1088),(3631607385708033/500000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (561/512) (590164593805711/1000000000000000) (13866103216523/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1500 ⟨(561/512),(590164593805711/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(561/512),(13866103216523/25000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (12247/4960) (12115988275864563/500000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(12247/4960),(12115988275864563/500000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (263/256) (551355870335717/1000000000000000) (254064493510029/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1368 ⟨(263/256),(551355870335717/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(263/256),(254064493510029/500000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (12247/6528) (1850057835765553/250000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(12247/6528),(1850057835765553/250000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (2255/2048) (593232648802339/1000000000000000) (111685575922109/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1512 ⟨(2255/2048),(593232648802339/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2255/2048),(111685575922109/200000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (377/253) (854968585765259/250000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(377/253),(854968585765259/250000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (2395/2048) (9883377806959/15625000000000) (24335848682359/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1656 ⟨(2395/2048),(9883377806959/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2395/2048),(24335848682359/40000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (377/302) (2108665738770893/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(377/302),(2108665738770893/1000000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (2593/2048) (2755993401009/4000000000000) (685543986292743/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1848 ⟨(2593/2048),(2755993401009/4000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2593/2048),(685543986292743/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (12125/8096) (3471799260897809/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(12125/8096),(3471799260897809/1000000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (1203/1024) (317822569953197/500000000000000) (153118181030627/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1668 ⟨(1203/1024),(317822569953197/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1203/1024),(153118181030627/250000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (12125/9664) (533863659047041/250000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(12125/9664),(533863659047041/250000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (2605/2048) (138491188742809/200000000000000) (690494815858891/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1860 ⟨(2605/2048),(138491188742809/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2605/2048),(690494815858891/1000000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (29/27) (297624364375901/200000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(29/27),(297624364375901/200000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (1413/1024) (9461693112759/12500000000000) (394117688914429/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2088 ⟨(1413/1024),(9461693112759/12500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(1413/1024),(394117688914429/500000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (377/400) (571906063290333/500000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(377/400),(571906063290333/500000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (3101/2048) (839556656399201/1000000000000000) (186189722529757/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2352 ⟨(3101/2048),(839556656399201/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3101/2048),(186189722529757/200000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (12125/11232) (300874728132203/200000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(12125/11232),(300874728132203/200000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (2839/2048) (380389218933757/500000000000000) (39720449371527/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2100 ⟨(2839/2048),(380389218933757/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2839/2048),(39720449371527/50000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (485/512) (577383103010199/500000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(485/512),(577383103010199/500000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (3115/2048) (843842218596393/1000000000000000) (469485775291827/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2364 ⟨(3115/2048),(843842218596393/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3115/2048),(469485775291827/500000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (6093/4048) (3524512569424397/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(6093/4048),(3524512569424397/1000000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (2417/2048) (159689311499431/250000000000000) (616572386535417/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1680 ⟨(2417/2048),(159689311499431/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2417/2048),(616572386535417/1000000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (6093/4832) (1081291932469953/500000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(6093/4832),(1081291932469953/500000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (2617/2048) (695917815800469/1000000000000000) (695479624387709/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1872 ⟨(2617/2048),(695917815800469/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2617/2048),(695479624387709/1000000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (12247/8096) (1789013119499621/500000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(12247/8096),(1789013119499621/500000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (607/512) (80234065159331/125000000000000) (310347734894741/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1692 ⟨(607/512),(80234065159331/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(607/512),(310347734894741/500000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (12247/9664) (2190057748661223/1000000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(12247/9664),(2190057748661223/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (2629/2048) (699384001087941/1000000000000000) (14009977042351/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1884 ⟨(2629/2048),(699384001087941/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2629/2048),(14009977042351/20000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (677/624) (760401472998131/500000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(677/624),(760401472998131/500000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (713/512) (382313652525541/500000000000000) (400317077184929/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2112 ⟨(713/512),(382313652525541/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(713/512),(400317077184929/500000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (6093/6400) (1165825190674529/1000000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(6093/6400),(1165825190674529/1000000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (391/256) (52989315341451/62500000000000) (473247623255157/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2376 ⟨(391/256),(52989315341451/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(391/256),(473247623255157/500000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (12247/11232) (307482335244143/200000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(12247/11232),(307482335244143/200000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (2865/2048) (96060262825297/125000000000000) (806911640140027/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2124 ⟨(2865/2048),(96060262825297/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2865/2048),(806911640140027/1000000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (12247/12800) (1176990085201103/1000000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(12247/12800),(1176990085201103/1000000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (1571/1024) (852130571153151/1000000000000000) (954678517991889/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2400 ⟨(1571/1024),(852130571153151/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(1571/1024),(954678517991889/1000000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (3077/848) (123136678479909431/500000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(3077/848),(123136678479909431/500000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (1981/2048) (517603598025259/1000000000000000) (234778038201811/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(1981/2048),(517603598025259/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1981/2048),(234778038201811/500000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (12369/3392) (127646142862953873/500000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(12369/3392),(127646142862953873/500000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (995/1024) (130015748670201/250000000000000) (472311699537187/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(995/1024),(130015748670201/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(995/1024),(472311699537187/1000000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (3077/1240) (12417697833478503/500000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(3077/1240),(12417697833478503/500000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (1057/1024) (277056837915969/500000000000000) (102271043219927/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1368 ⟨(1057/1024),(277056837915969/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(1057/1024),(102271043219927/200000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (181/96) (7539832657345969/1000000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(181/96),(7539832657345969/1000000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (1133/1024) (596303544557023/1000000000000000) (281115733222653/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1524 ⟨(1133/1024),(596303544557023/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1133/1024),(281115733222653/500000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (399/160) (5090768197283471/200000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(399/160),(5090768197283471/200000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (531/512) (556873613108719/1000000000000000) (514595667376623/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1380 ⟨(531/512),(556873613108719/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(531/512),(514595667376623/1000000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (4123/2176) (1920516868505661/250000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(4123/2176),(1920516868505661/250000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (569/512) (18721804719013/31250000000000) (282853336533601/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1536 ⟨(569/512),(18721804719013/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(569/512),(282853336533601/500000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (6215/1696) (264641502254720023/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(6215/1696),(264641502254720023/1000000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (1999/2048) (52252397516371/100000000000000) (237538751376837/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(1999/2048),(52252397516371/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1999/2048),(237538751376837/500000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (12491/3392) (137166551109240311/500000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(12491/3392),(137166551109240311/500000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (2009/2048) (26263013386627/50000000000000) (478162668350541/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(2009/2048),(26263013386627/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2009/2048),(478162668350541/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (1243/496) (3260960836149643/125000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(1243/496),(3260960836149643/125000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (1067/1024) (279817848459997/500000000000000) (64731310501291/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1392 ⟨(1067/1024),(279817848459997/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(1067/1024),(64731310501291/125000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (6215/3264) (7826985472673491/1000000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(6215/3264),(7826985472673491/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (2287/2048) (30108706464097/50000000000000) (569548749524863/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1548 ⟨(2287/2048),(30108706464097/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2287/2048),(569548749524863/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (12491/4960) (26737316272105109/1000000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(12491/4960),(26737316272105109/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (67/64) (562399942101957/1000000000000000) (4071248521229/7812500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1404 ⟨(67/64),(562399942101957/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(67/64),(4071248521229/7812500000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (12491/6528) (7974637270058153/1000000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(12491/6528),(7974637270058153/1000000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (2297/2048) (604973355451333/1000000000000000) (573059322491339/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1560 ⟨(2297/2048),(604973355451333/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2297/2048),(573059322491339/1000000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (3077/2024) (726470484346029/200000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(3077/2024),(726470484346029/200000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (305/256) (80659330684731/125000000000000) (625220406341167/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1704 ⟨(305/256),(80659330684731/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(305/256),(625220406341167/1000000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (3077/2416) (2217880665915513/1000000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(3077/2416),(2217880665915513/1000000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (1321/1024) (21973248216199/31250000000000) (28239028341029/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1896 ⟨(1321/1024),(21973248216199/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1321/1024),(28239028341029/40000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (12369/8096) (921875863558451/250000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(12369/8096),(921875863558451/250000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (2451/2048) (129679324685037/200000000000000) (314696666923697/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1704 ⟨(2451/2048),(129679324685037/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2451/2048),(314696666923697/500000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (12369/9664) (280757131361537/125000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(12369/9664),(280757131361537/125000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (1327/1024) (22081850823443/31250000000000) (355534043268383/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1908 ⟨(1327/1024),(22081850823443/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1327/1024),(355534043268383/500000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (3077/2808) (310840358167691/200000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(3077/2808),(310840358167691/200000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (2877/2048) (386022843168597/500000000000000) (32510133973031/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2136 ⟨(2877/2048),(386022843168597/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2877/2048),(32510133973031/40000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (3077/3200) (297065475969897/250000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(3077/3200),(297065475969897/250000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (789/512) (428220246810301/500000000000000) (962947016332491/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2412 ⟨(789/512),(428220246810301/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(789/512),(962947016332491/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (4123/3744) (1571175270753361/1000000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(4123/3744),(1571175270753361/1000000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (1445/1024) (193978009143557/250000000000000) (204783409714741/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2148 ⟨(1445/1024),(193978009143557/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1445/1024),(204783409714741/250000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (12369/12800) (1199641670703021/1000000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(12369/12800),(1199641670703021/1000000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (1585/1024) (430379447842271/500000000000000) (60706388069527/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2424 ⟨(1585/1024),(430379447842271/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(1585/1024),(60706388069527/62500000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (565/368) (3743491860437219/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(565/368),(3743491860437219/1000000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (1231/1024) (651521843786889/1000000000000000) (633590525190441/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1716 ⟨(1231/1024),(651521843786889/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1231/1024),(633590525190441/1000000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (6215/4832) (2274591394113879/1000000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(6215/4832),(2274591394113879/1000000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (1333/1024) (142019786282513/200000000000000) (44762267762381/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1920 ⟨(1333/1024),(142019786282513/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1333/1024),(44762267762381/62500000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (12491/8096) (118760323575679/31250000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(12491/8096),(118760323575679/31250000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (1237/1024) (81866862662187/125000000000000) (638197281519613/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1728 ⟨(1237/1024),(81866862662187/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1237/1024),(638197281519613/1000000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (12491/9664) (2303488243151051/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(12491/9664),(2303488243151051/1000000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (1339/1024) (713583093875077/1000000000000000) (360680385064367/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1932 ⟨(1339/1024),(713583093875077/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1339/1024),(360680385064367/500000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.tail (6215/5616) (1588334118502817/1000000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(6215/5616),(1588334118502817/1000000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (2903/2048) (1523016547341/1953125000000) (825568552364159/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2160 ⟨(2903/2048),(1523016547341/1953125000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2903/2048),(825568552364159/1000000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.tail (1243/1280) (242226083894207/200000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(1243/1280),(242226083894207/200000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (199/128) (865085861154673/1000000000000000) (489872797565653/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2436 ⟨(199/128),(865085861154673/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(199/128),(489872797565653/500000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.tail (12491/11232) (401420089623493/250000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(12491/11232),(401420089623493/250000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (729/512) (24489470231813/31250000000000) (832058906543419/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2172 ⟨(729/512),(24489470231813/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(729/512),(832058906543419/1000000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.tail (12491/12800) (1222729193883771/1000000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(12491/12800),(1222729193883771/1000000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (3197/2048) (217277874882199/250000000000000) (493833094333649/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2448 ⟨(3197/2048),(217277874882199/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3197/2048),(493833094333649/500000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.tail (1569/424) (142189812126251767/500000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(1569/424),(142189812126251767/500000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (1009/1024) (527724624938309/1000000000000000) (240475132175393/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(1009/1024),(527724624938309/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1009/1024),(240475132175393/500000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.tail (12613/3392) (294794066177213333/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(12613/3392),(294794066177213333/1000000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (507/512) (106092938902551/200000000000000) (242029937040757/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(507/512),(106092938902551/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(507/512),(242029937040757/500000000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.tail (1569/620) (27403122781699621/1000000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(1569/620),(27403122781699621/1000000000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (1077/1024) (565166363573909/1000000000000000) (524403793793691/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1416 ⟨(1077/1024),(565166363573909/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(1077/1024),(524403793793691/1000000000000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.tail (523/272) (8125074437793473/1000000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(523/272),(8125074437793473/1000000000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.lens (577/512) (608055294835813/1000000000000000) (576940720340759/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1572 ⟨(577/512),(608055294835813/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(577/512),(576940720340759/1000000000000000)⟩ (by decide +kernel))
private def w120 := EndpointWitness.tail (12613/4960) (351068863151173/12500000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(12613/4960),(351068863151173/12500000000000)⟩ (by decide +kernel))
private def w121 := EndpointWitness.lens (541/512) (283967488169553/500000000000000) (527702581137807/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1428 ⟨(541/512),(283967488169553/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(541/512),(527702581137807/1000000000000000)⟩ (by decide +kernel))
private def w122 := EndpointWitness.tail (12613/6528) (4139174760183387/500000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(12613/6528),(4139174760183387/500000000000000)⟩ (by decide +kernel))
private def w123 := EndpointWitness.lens (1159/1024) (122171922524157/200000000000000) (290243712462271/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1572 ⟨(1159/1024),(122171922524157/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(1159/1024),(290243712462271/500000000000000)⟩ (by decide +kernel))
private def w124 := EndpointWitness.tail (6337/1696) (305589901814247713/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(6337/1696),(305589901814247713/1000000000000000)⟩ (by decide +kernel))
private def w125 := EndpointWitness.lens (2037/2048) (266466236858629/500000000000000) (486869678759987/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1296 ⟨(2037/2048),(266466236858629/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2037/2048),(486869678759987/1000000000000000)⟩ (by decide +kernel))
private def w126 := EndpointWitness.tail (12735/3392) (316781098418389793/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(12735/3392),(316781098418389793/1000000000000000)⟩ (by decide +kernel))
private def w127 := EndpointWitness.lens (1023/1024) (133850472450689/250000000000000) (97938030177991/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨(1023/1024),(133850472450689/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1023/1024),(97938030177991/200000000000000)⟩ (by decide +kernel))
private def w128 := EndpointWitness.tail (6337/2480) (28784887948683543/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(6337/2480),(28784887948683543/1000000000000000)⟩ (by decide +kernel))
private def w129 := EndpointWitness.lens (2173/2048) (142607153463009/250000000000000) (530684270943727/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1428 ⟨(2173/2048),(142607153463009/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2173/2048),(530684270943727/1000000000000000)⟩ (by decide +kernel))
private def w130 := EndpointWitness.tail (6337/3264) (4217258026744167/500000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(6337/3264),(4217258026744167/500000000000000)⟩ (by decide +kernel))
private def w131 := EndpointWitness.lens (2329/2048) (613947192704283/1000000000000000) (584408996155149/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1584 ⟨(2329/2048),(613947192704283/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2329/2048),(584408996155149/1000000000000000)⟩ (by decide +kernel))
private def w132 := EndpointWitness.tail (2547/992) (29501682617944227/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(2547/992),(29501682617944227/1000000000000000)⟩ (by decide +kernel))
private def w133 := EndpointWitness.lens (2183/2048) (573201431712851/1000000000000000) (53401159969621/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1440 ⟨(2183/2048),(573201431712851/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2183/2048),(53401159969621/100000000000000)⟩ (by decide +kernel))
private def w134 := EndpointWitness.tail (4245/2176) (8593628582790357/1000000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(4245/2176),(8593628582790357/1000000000000000)⟩ (by decide +kernel))
private def w135 := EndpointWitness.lens (2339/2048) (616756674917739/1000000000000000) (587992616297073/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1596 ⟨(2339/2048),(616756674917739/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2339/2048),(587992616297073/1000000000000000)⟩ (by decide +kernel))
private def w136 := EndpointWitness.tail (1569/1012) (48225398041377/12500000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(1569/1012),(48225398041377/12500000000000)⟩ (by decide +kernel))
private def w137 := EndpointWitness.lens (2485/2048) (329033489559981/500000000000000) (642446116129939/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1740 ⟨(2485/2048),(329033489559981/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2485/2048),(642446116129939/1000000000000000)⟩ (by decide +kernel))
private def w138 := EndpointWitness.tail (1569/1208) (2332752203347811/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(1569/1208),(2332752203347811/1000000000000000)⟩ (by decide +kernel))
private def w139 := EndpointWitness.lens (1345/1024) (143414349961873/200000000000000) (726562020242089/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1944 ⟨(1345/1024),(143414349961873/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(1345/1024),(726562020242089/1000000000000000)⟩ (by decide +kernel))
private def w140 := EndpointWitness.tail (12613/8096) (61197022346841/15625000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(12613/8096),(61197022346841/15625000000000)⟩ (by decide +kernel))
private def w141 := EndpointWitness.lens (39/32) (66120237420121/100000000000000) (161680023194897/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1752 ⟨(39/32),(66120237420121/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(39/32),(161680023194897/250000000000000)⟩ (by decide +kernel))
private def w142 := EndpointWitness.tail (12613/9664) (295298492319417/125000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(12613/9664),(295298492319417/125000000000000)⟩ (by decide +kernel))
private def w143 := EndpointWitness.lens (1351/1024) (720564935593221/1000000000000000) (365900258943747/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1956 ⟨(1351/1024),(720564935593221/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(1351/1024),(365900258943747/500000000000000)⟩ (by decide +kernel))
private def w144 := EndpointWitness.tail (523/468) (1623216037242581/1000000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(523/468),(1623216037242581/1000000000000000)⟩ (by decide +kernel))
private def w145 := EndpointWitness.lens (2929/2048) (787547816744183/1000000000000000) (419302766475411/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2184 ⟨(2929/2048),(787547816744183/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2929/2048),(419302766475411/500000000000000)⟩ (by decide +kernel))
private def w146 := EndpointWitness.tail (1569/1600) (154304880954587/125000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(1569/1600),(154304880954587/125000000000000)⟩ (by decide +kernel))
private def w147 := EndpointWitness.lens (3211/2048) (873455220559513/1000000000000000) (498142006699807/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2460 ⟨(3211/2048),(873455220559513/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3201 ⟨(3211/2048),(498142006699807/500000000000000)⟩ (by decide +kernel))
private def w148 := EndpointWitness.tail (12613/11232) (1640943223614453/1000000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(12613/11232),(1640943223614453/1000000000000000)⟩ (by decide +kernel))
private def w149 := EndpointWitness.lens (1471/1024) (79143883540101/100000000000000) (42260463916267/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2196 ⟨(1471/1024),(79143883540101/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1471/1024),(42260463916267/50000000000000)⟩ (by decide +kernel))
private def w150 := EndpointWitness.tail (12613/12800) (623130522258163/500000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(12613/12800),(623130522258163/500000000000000)⟩ (by decide +kernel))
private def w151 := EndpointWitness.tail (12613/14368) (502543337414429/500000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(12613/14368),(502543337414429/500000000000000)⟩ (by decide +kernel))
private def w152 := EndpointWitness.tail (6337/4048) (3976076417128043/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(6337/4048),(3976076417128043/1000000000000000)⟩ (by decide +kernel))
private def w153 := EndpointWitness.lens (2507/2048) (664341111111311/1000000000000000) (651019503438227/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1764 ⟨(2507/2048),(664341111111311/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2507/2048),(651019503438227/1000000000000000)⟩ (by decide +kernel))
private def w154 := EndpointWitness.tail (6337/4832) (299050021484409/125000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(6337/4832),(299050021484409/125000000000000)⟩ (by decide +kernel))
private def w155 := EndpointWitness.lens (1357/1024) (724062687914669/1000000000000000) (368538376997461/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1968 ⟨(1357/1024),(724062687914669/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(1357/1024),(368538376997461/500000000000000)⟩ (by decide +kernel))
private def w156 := EndpointWitness.tail (12735/8096) (2018223154056393/500000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(12735/8096),(2018223154056393/500000000000000)⟩ (by decide +kernel))
private def w157 := EndpointWitness.lens (1259/1024) (667483214597729/1000000000000000) (81918080502733/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1776 ⟨(1259/1024),(667483214597729/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1259/1024),(81918080502733/125000000000000)⟩ (by decide +kernel))
private def w158 := EndpointWitness.tail (12735/9664) (2422793686412473/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(12735/9664),(2422793686412473/1000000000000000)⟩ (by decide +kernel))
private def w159 := EndpointWitness.lens (2725/2048) (363636502024711/500000000000000) (741946881700507/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1980 ⟨(2725/2048),(363636502024711/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2725/2048),(741946881700507/1000000000000000)⟩ (by decide +kernel))
private def w160 := EndpointWitness.tail (6337/5616) (829432004534767/500000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(6337/5616),(829432004534767/500000000000000)⟩ (by decide +kernel))
private def w161 := EndpointWitness.lens (1477/1024) (198759034968233/250000000000000) (2128391215081/2500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2208 ⟨(1477/1024),(198759034968233/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(1477/1024),(2128391215081/2500000000000)⟩ (by decide +kernel))
private def w162 := EndpointWitness.tail (6337/6400) (39318633078027/31250000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(6337/6400),(39318633078027/31250000000000)⟩ (by decide +kernel))
private def w163 := EndpointWitness.tail (6337/7184) (506828646510047/500000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(6337/7184),(506828646510047/500000000000000)⟩ (by decide +kernel))
private def w164 := EndpointWitness.tail (1415/1248) (1676980507908667/1000000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(1415/1248),(1676980507908667/1000000000000000)⟩ (by decide +kernel))
private def w165 := EndpointWitness.lens (2967/2048) (159787866728813/200000000000000) (858072512826289/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2220 ⟨(2967/2048),(159787866728813/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2967/2048),(858072512826289/1000000000000000)⟩ (by decide +kernel))
private def w166 := EndpointWitness.tail (2547/2560) (127024577383777/100000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(2547/2560),(127024577383777/100000000000000)⟩ (by decide +kernel))
private def w167 := EndpointWitness.tail (12735/14368) (511150497477137/500000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(12735/14368),(511150497477137/500000000000000)⟩ (by decide +kernel))
private def w168 := EndpointWitness.tail (3199/848) (328382134747893477/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(3199/848),(328382134747893477/1000000000000000)⟩ (by decide +kernel))
private def w169 := EndpointWitness.lens (257/256) (538147617794689/1000000000000000) (246418318460953/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(257/256),(538147617794689/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(257/256),(246418318460953/500000000000000)⟩ (by decide +kernel))
private def w170 := EndpointWitness.tail (3199/1240) (3023632674344717/100000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(3199/1240),(3023632674344717/100000000000000)⟩ (by decide +kernel))
private def w171 := EndpointWitness.lens (2193/2048) (287988242429567/500000000000000) (537354170896627/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1452 ⟨(2193/2048),(287988242429567/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2193/2048),(537354170896627/1000000000000000)⟩ (by decide +kernel))
private def w172 := EndpointWitness.tail (3199/1632) (8755742682878423/1000000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(3199/1632),(8755742682878423/1000000000000000)⟩ (by decide +kernel))
private def w173 := EndpointWitness.lens (1175/1024) (154962494076557/250000000000000) (295977616876621/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1608 ⟨(1175/1024),(154962494076557/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(1175/1024),(295977616876621/500000000000000)⟩ (by decide +kernel))
private def w174 := EndpointWitness.tail (12857/4960) (6197852961650537/200000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(12857/4960),(6197852961650537/200000000000000)⟩ (by decide +kernel))
private def w175 := EndpointWitness.lens (2203/2048) (5787537886299/10000000000000) (270356069457799/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1464 ⟨(2203/2048),(5787537886299/10000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2203/2048),(270356069457799/500000000000000)⟩ (by decide +kernel))
private def w176 := EndpointWitness.tail (12857/6528) (4460457488371369/500000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(12857/6528),(4460457488371369/500000000000000)⟩ (by decide +kernel))
private def w177 := EndpointWitness.lens (295/256) (622664696696607/1000000000000000) (297788286324611/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1620 ⟨(295/256),(622664696696607/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(295/256),(297788286324611/500000000000000)⟩ (by decide +kernel))
private def w178 := EndpointWitness.tail (6459/2480) (31760952363836103/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(6459/2480),(31760952363836103/1000000000000000)⟩ (by decide +kernel))
private def w179 := EndpointWitness.lens (2213/2048) (116306671690487/200000000000000) (544085659842489/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1476 ⟨(2213/2048),(116306671690487/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2213/2048),(544085659842489/1000000000000000)⟩ (by decide +kernel))
private def w180 := EndpointWitness.tail (2153/1088) (454460157776761/50000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(2153/1088),(454460157776761/50000000000000)⟩ (by decide +kernel))
private def w181 := EndpointWitness.lens (2371/2048) (156440950259117/250000000000000) (599581130687467/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1632 ⟨(2371/2048),(156440950259117/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2371/2048),(599581130687467/1000000000000000)⟩ (by decide +kernel))
private def w182 := EndpointWitness.tail (12979/4960) (32551856305710817/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(12979/4960),(32551856305710817/1000000000000000)⟩ (by decide +kernel))
private def w183 := EndpointWitness.tail (12979/6528) (926066599871981/100000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(12979/6528),(926066599871981/100000000000000)⟩ (by decide +kernel))
private def w184 := EndpointWitness.lens (2381/2048) (628583834308453/1000000000000000) (301620505698317/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1644 ⟨(2381/2048),(628583834308453/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2381/2048),(301620505698317/500000000000000)⟩ (by decide +kernel))
private def w185 := EndpointWitness.tail (3199/2024) (1024433203049823/250000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(3199/2024),(1024433203049823/250000000000000)⟩ (by decide +kernel))
private def w186 := EndpointWitness.lens (1265/1024) (67091483271743/100000000000000) (132018535324009/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1788 ⟨(1265/1024),(67091483271743/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1265/1024),(132018535324009/200000000000000)⟩ (by decide +kernel))
private def w187 := EndpointWitness.tail (3199/2416) (1226786663018631/500000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(3199/2416),(1226786663018631/500000000000000)⟩ (by decide +kernel))
private def w188 := EndpointWitness.lens (2737/2048) (365389806300079/500000000000000) (373648425203761/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1992 ⟨(2737/2048),(365389806300079/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2737/2048),(373648425203761/500000000000000)⟩ (by decide +kernel))
private def w189 := EndpointWitness.tail (559/352) (4159949846583101/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(559/352),(4159949846583101/1000000000000000)⟩ (by decide +kernel))
private def w190 := EndpointWitness.lens (2541/2048) (337032028085707/500000000000000) (132894518026109/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1800 ⟨(2541/2048),(337032028085707/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2541/2048),(132894518026109/200000000000000)⟩ (by decide +kernel))
private def w191 := EndpointWitness.tail (12857/9664) (1242371998078723/500000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(12857/9664),(1242371998078723/500000000000000)⟩ (by decide +kernel))
private def w192 := EndpointWitness.lens (2749/2048) (367145448253193/500000000000000) (376343017077633/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2004 ⟨(2749/2048),(367145448253193/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2749/2048),(376343017077633/500000000000000)⟩ (by decide +kernel))
private def w193 := EndpointWitness.tail (3199/2808) (67811794300921/40000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(3199/2808),(67811794300921/40000000000000)⟩ (by decide +kernel))
private def w194 := EndpointWitness.lens (745/512) (802848941299127/1000000000000000) (864848223991171/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2232 ⟨(745/512),(802848941299127/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(745/512),(864848223991171/1000000000000000)⟩ (by decide +kernel))
private def w195 := EndpointWitness.tail (3199/3200) (80150667823891/62500000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(3199/3200),(80150667823891/62500000000000)⟩ (by decide +kernel))
private def w196 := EndpointWitness.tail (3199/3592) (41240736153369/40000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(3199/3592),(41240736153369/40000000000000)⟩ (by decide +kernel))
private def w197 := EndpointWitness.tail (989/864) (1713809218646291/1000000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(989/864),(1713809218646291/1000000000000000)⟩ (by decide +kernel))
private def w198 := EndpointWitness.lens (2993/2048) (806765020271433/1000000000000000) (871684529221581/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2244 ⟨(2993/2048),(806765020271433/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2993/2048),(871684529221581/1000000000000000)⟩ (by decide +kernel))
private def w199 := EndpointWitness.tail (12857/12800) (647346048828367/500000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(12857/12800),(647346048828367/500000000000000)⟩ (by decide +kernel))
private def w200 := EndpointWitness.tail (12857/14368) (41592405927079/40000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(12857/14368),(41592405927079/40000000000000)⟩ (by decide +kernel))
private def w201 := EndpointWitness.tail (6459/4048) (4223111539768469/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(6459/4048),(4223111539768469/1000000000000000)⟩ (by decide +kernel))
private def w202 := EndpointWitness.lens (319/256) (338608361919033/500000000000000) (33443958694739/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1812 ⟨(319/256),(338608361919033/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(319/256),(33443958694739/50000000000000)⟩ (by decide +kernel))
private def w203 := EndpointWitness.tail (6459/4832) (2516310664500069/1000000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(6459/4832),(2516310664500069/1000000000000000)⟩ (by decide +kernel))
private def w204 := EndpointWitness.lens (2761/2048) (368903446855917/500000000000000) (379057477510641/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2016 ⟨(2761/2048),(368903446855917/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2761/2048),(379057477510641/500000000000000)⟩ (by decide +kernel))
private def w205 := EndpointWitness.tail (12979/8096) (535904029347093/125000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(12979/8096),(535904029347093/125000000000000)⟩ (by decide +kernel))
private def w206 := EndpointWitness.lens (2563/2048) (680372861212699/1000000000000000) (10520511573247/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1824 ⟨(2563/2048),(680372861212699/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2563/2048),(10520511573247/15625000000000)⟩ (by decide +kernel))
private def w207 := EndpointWitness.tail (12979/9664) (159267397618947/62500000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(12979/9664),(159267397618947/62500000000000)⟩ (by decide +kernel))
private def w208 := EndpointWitness.lens (2773/2048) (46332977655721/62500000000000) (152716828684903/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2028 ⟨(2773/2048),(46332977655721/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2773/2048),(152716828684903/200000000000000)⟩ (by decide +kernel))
private def w209 := EndpointWitness.tail (2153/1872) (866262887804789/500000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(2153/1872),(866262887804789/500000000000000)⟩ (by decide +kernel))
private def w210 := EndpointWitness.lens (3005/2048) (202596414086613/250000000000000) (878049547628377/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2256 ⟨(3005/2048),(202596414086613/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(3005/2048),(878049547628377/1000000000000000)⟩ (by decide +kernel))
private def w211 := EndpointWitness.tail (6459/6400) (163386390871401/125000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(6459/6400),(163386390871401/125000000000000)⟩ (by decide +kernel))
private def w212 := EndpointWitness.tail (6459/7184) (1048676861859071/1000000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(6459/7184),(1048676861859071/1000000000000000)⟩ (by decide +kernel))
private def w213 := EndpointWitness.tail (12979/11232) (218930842074893/125000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(12979/11232),(218930842074893/125000000000000)⟩ (by decide +kernel))
private def w214 := EndpointWitness.lens (1509/1024) (814314343780449/1000000000000000) (885004999390743/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2268 ⟨(1509/1024),(814314343780449/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(1509/1024),(885004999390743/1000000000000000)⟩ (by decide +kernel))
private def w215 := EndpointWitness.tail (12979/12800) (1319608899520633/1000000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(12979/12800),(1319608899520633/1000000000000000)⟩ (by decide +kernel))
private def w216 := EndpointWitness.tail (12979/14368) (1057619184162277/1000000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(12979/14368),(1057619184162277/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w0, w1))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w2, w3)))) (.splitT (.splitM (.leaf (w4, w5)) (.leaf (w6, w7))) (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w12, w13))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w14, w15)))) (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w24, w25)) (.leaf (w26, w27))) (.splitM (.leaf (w28, w29)) (.leaf (w30, w31)))) (.splitT (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))) (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))))) (.splitM (.splitT (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitM (.leaf (w44, w45)) (.leaf (w46, w47)))) (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitM (.leaf (w52, w53)) (.leaf (w54, w55))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w56, w57))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w58, w59)))) (.splitT (.splitM (.leaf (w60, w61)) (.leaf (w62, w63))) (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w68, w69))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w70, w71)))) (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87)))) (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95))))) (.splitM (.splitT (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))) (.splitM (.leaf (w100, w101)) (.leaf (w102, w103)))) (.splitT (.splitM (.leaf (w104, w105)) (.leaf (w106, w107))) (.splitM (.leaf (w108, w109)) (.leaf (w110, w111)))))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w112, w113))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w114, w115)))) (.splitT (.splitM (.leaf (w116, w117)) (.leaf (w118, w119))) (.splitM (.leaf (w120, w121)) (.leaf (w122, w123))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w124, w125))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w126, w127)))) (.splitT (.splitM (.leaf (w128, w129)) (.leaf (w130, w131))) (.splitM (.leaf (w132, w133)) (.leaf (w134, w135)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w136, w137)) (.leaf (w138, w139))) (.splitM (.leaf (w140, w141)) (.leaf (w142, w143)))) (.splitT (.splitM (.leaf (w144, w145)) (.leaf (w146, w147))) (.splitM (.leaf (w148, w149)) (.leaf (w150, w151))))) (.splitM (.splitT (.splitM (.leaf (w152, w153)) (.leaf (w154, w155))) (.splitM (.leaf (w156, w157)) (.leaf (w158, w159)))) (.splitT (.splitM (.leaf (w160, w161)) (.leaf (w162, w163))) (.splitM (.leaf (w164, w165)) (.leaf (w166, w167))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w168, w169))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w170, w171)) (.leaf (w172, w173))) (.splitM (.leaf (w174, w175)) (.leaf (w176, w177))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w178, w179)) (.leaf (w180, w181))) (.splitM (.leaf (w182, w7)) (.leaf (w183, w184)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w185, w186)) (.leaf (w187, w188))) (.splitM (.leaf (w189, w190)) (.leaf (w191, w192)))) (.splitT (.splitM (.leaf (w193, w194)) (.leaf (w195, w196))) (.splitM (.leaf (w197, w198)) (.leaf (w199, w200))))) (.splitM (.splitT (.splitM (.leaf (w201, w202)) (.leaf (w203, w204))) (.splitM (.leaf (w205, w206)) (.leaf (w207, w208)))) (.splitT (.splitM (.leaf (w209, w210)) (.leaf (w211, w212))) (.splitM (.leaf (w213, w214)) (.leaf (w215, w216))))))))

private theorem verified_witnesses : tree_Lemma22Part0256.checkWitness ⟨(377/800),(163/320),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0256 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0256.AllLeaves (TimeAreaData Y) ⟨(377/800),(163/320),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0256 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0256
