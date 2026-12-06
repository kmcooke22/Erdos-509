import WitnessEndpoint
import Lemma22Part0250
import DenseClockReplay0804
import DenseClockReplay0816
import DenseClockReplay0828
import DenseClockReplay0900
import DenseClockReplay0912
import DenseClockReplay0924
import DenseClockReplay1008
import DenseClockReplay1020
import DenseClockReplay1032
import DenseClockReplay1044
import DenseClockReplay1068
import DenseClockReplay1080
import DenseClockReplay1092
import DenseClockReplay1104
import DenseClockReplay1140
import DenseClockReplay1152
import DenseClockReplay1164
import DenseClockReplay1176
import DenseClockReplay1212
import DenseClockReplay1224
import DenseClockReplay1236
import DenseClockReplay1248
import DenseClockReplay1284
import DenseClockReplay1296
import DenseClockReplay1308
import DenseClockReplay1320
import DenseClockReplay1368
import DenseClockReplay1380
import DenseClockReplay1392
import DenseClockReplay1404
import DenseClockReplay1452
import DenseClockReplay1464
import DenseClockReplay1476
import DenseClockReplay1488
import DenseClockReplay1500
import DenseClockReplay1560
import DenseClockReplay1572
import DenseClockReplay1584
import DenseClockReplay1596
import DenseClockReplay1656
import DenseClockReplay1668
import DenseClockReplay1680
import DenseClockReplay1692
import DenseClockReplay1704
import DenseClockReplay1776
import DenseClockReplay1788
import DenseClockReplay1800
import DenseClockReplay1812
import DenseClockReplay1824
import DenseClockReplay1908
import DenseClockReplay1920
import DenseClockReplay1932
import DenseClockReplay1944
import DenseClockReplay1956
import DenseClockReplay2040
import DenseClockReplay2052
import DenseClockReplay2064
import DenseClockReplay2076
import DenseClockReplay2088
import DenseClockReplay2196
import DenseClockReplay2208
import DenseClockReplay2220
import DenseClockReplay2232
import DenseClockReplay2244
import DenseClockReplay2364
import DenseClockReplay2376
import DenseClockReplay2388
import DenseClockReplay2400
import DenseClockReplay2412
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
import LensAreaReplay3073
import LensAreaReplay3137
import TailReplay0192
import TailReplay0256
import TailReplay0320
import TailReplay0384
import TailReplay0704
import TailReplay0768
import TailReplay0832
import TailReplay1152
import TailReplay1216
import TailReplay1280
import TailReplay1536
import TailReplay1600
import TailReplay1664
import TailReplay1856
import TailReplay1920
import TailReplay2112
import TailReplay2304
import TailReplay2496
import TailReplay2560
import TailReplay2688
import TailReplay2752
import TailReplay2944
import TailReplay3008
import TailReplay3200
import TailReplay3456

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (316/57) (11351281825497339473/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(316/57),(11351281825497339473/1000000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (385/512) (398835616448979/1000000000000000) (345300303323311/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0804 ⟨(385/512),(398835616448979/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(385/512),(345300303323311/1000000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (158/53) (67466474835760387/1000000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(158/53),(67466474835760387/1000000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (1639/2048) (106306309450571/250000000000000) (74312067206149/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0900 ⟨(1639/2048),(106306309450571/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1639/2048),(74312067206149/200000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (3391/608) (12136490262843392333/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(3391/608),(12136490262843392333/1000000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (1549/2048) (401228843363949/1000000000000000) (347653878943341/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0804 ⟨(1549/2048),(401228843363949/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1549/2048),(347653878943341/1000000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (10173/3392) (4371075393445121/62500000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(10173/3392),(4371075393445121/62500000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (103/128) (42763147295961/100000000000000) (74797884601071/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(103/128),(42763147295961/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(103/128),(74797884601071/200000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (632/261) (11013605270255471/500000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(632/261),(11013605270255471/500000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (1751/2048) (227629715854631/500000000000000) (100580374817239/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1008 ⟨(1751/2048),(227629715854631/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1751/2048),(100580374817239/250000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (316/155) (10244961351856841/1000000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(316/155),(10244961351856841/1000000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (1813/2048) (235986587645697/500000000000000) (209938124958563/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(1813/2048),(235986587645697/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1813/2048),(209938124958563/500000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (20285/8352) (447026593036839/20000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(20285/8352),(447026593036839/20000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (439/512) (228302465217269/500000000000000) (10093068992067/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1020 ⟨(439/512),(228302465217269/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(439/512),(10093068992067/25000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (4057/1984) (10371735815179567/1000000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(4057/1984),(10371735815179567/1000000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (909/1024) (473323902910793/1000000000000000) (3370474301613/8000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(909/1024),(473323902910793/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(909/1024),(3370474301613/8000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (632/359) (5872368350630687/1000000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(632/359),(5872368350630687/1000000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1879/2048) (489838055190427/1000000000000000) (439009655004597/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(1879/2048),(489838055190427/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1879/2048),(439009655004597/1000000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (79/51) (961857959005639/250000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(79/51),(961857959005639/250000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (975/1024) (12728608183393/25000000000000) (230070577565239/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(975/1024),(12728608183393/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(975/1024),(230070577565239/500000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (20285/11488) (1187012782223661/200000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(20285/11488),(1187012782223661/200000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (471/512) (49119461570481/100000000000000) (440478739898573/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(471/512),(49119461570481/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(471/512),(440478739898573/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (20285/13056) (1941776066242701/500000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(20285/13056),(1941776066242701/500000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (489/512) (127695041843867/250000000000000) (461954227361413/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(489/512),(127695041843867/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(489/512),(461954227361413/1000000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (3391/1392) (22680218009743579/1000000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(3391/1392),(22680218009743579/1000000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (1761/2048) (457950842022683/1000000000000000) (405126510822553/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1020 ⟨(1761/2048),(457950842022683/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1761/2048),(405126510822553/1000000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (10173/4960) (656254939168109/62500000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(10173/4960),(656254939168109/62500000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (1823/2048) (474675062686359/1000000000000000) (422744974458723/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(1823/2048),(474675062686359/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1823/2048),(422744974458723/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (20407/8352) (2876743223904269/125000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(20407/8352),(2876743223904269/125000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (883/1024) (91859433601789/200000000000000) (81306553021281/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1020 ⟨(883/1024),(91859433601789/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(883/1024),(81306553021281/200000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (20407/9920) (1328751299823051/125000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(20407/9920),(1328751299823051/125000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (457/512) (95205331239761/200000000000000) (84836664673209/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(457/512),(95205331239761/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(457/512),(84836664673209/200000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (10173/5744) (5998428832427687/1000000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(10173/5744),(5998428832427687/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (945/1024) (123205771716207/250000000000000) (110561344061989/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(945/1024),(123205771716207/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(945/1024),(110561344061989/250000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (3391/2176) (392001153198429/100000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(3391/2176),(392001153198429/100000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (1961/2048) (512143892246141/1000000000000000) (463468461186331/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(1961/2048),(512143892246141/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1961/2048),(463468461186331/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (20407/11488) (3031235130450359/500000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(20407/11488),(3031235130450359/500000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (1895/2048) (494180646866223/1000000000000000) (443720701774839/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(1895/2048),(494180646866223/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1895/2048),(443720701774839/1000000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (20407/13056) (3956813218071967/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(20407/13056),(3956813218071967/1000000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (1967/2048) (64222624303539/125000000000000) (4652895727517/10000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(1967/2048),(64222624303539/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1967/2048),(4652895727517/10000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (5117/912) (12976014353660199227/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(5117/912),(12976014353660199227/1000000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (779/1024) (201811605724247/500000000000000) (350014011276093/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(779/1024),(201811605724247/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(779/1024),(350014011276093/1000000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (5117/1696) (72498419937805741/1000000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(5117/1696),(72498419937805741/1000000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (829/1024) (215153256996551/500000000000000) (94174227199503/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(829/1024),(215153256996551/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(829/1024),(94174227199503/250000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (10295/1824) (13873611304406046989/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(10295/1824),(13873611304406046989/1000000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (1567/2048) (101504682222313/250000000000000) (3523807604637/10000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0828 ⟨(1567/2048),(101504682222313/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1567/2048),(3523807604637/10000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (10295/3392) (75153429367753941/1000000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(10295/3392),(75153429367753941/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (417/512) (216491544445967/500000000000000) (4742667866929/12500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0924 ⟨(417/512),(216491544445967/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(417/512),(4742667866929/12500000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (5117/2088) (729768256435971/31250000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(5117/2088),(729768256435971/31250000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (1771/2048) (230321954966067/500000000000000) (101985383752751/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(1771/2048),(230321954966067/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1771/2048),(101985383752751/250000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (5117/2480) (10761549583273591/1000000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(5117/2480),(10761549583273591/1000000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (917/1024) (477649143177667/1000000000000000) (42591287474201/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(917/1024),(477649143177667/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(917/1024),(42591287474201/100000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (2281/928) (4739241102268987/200000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(2281/928),(4739241102268987/200000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (111/128) (5774888366683/12500000000000) (409352833072461/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(111/128),(5774888366683/12500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(111/128),(409352833072461/1000000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (20529/9920) (10894716476352497/1000000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(20529/9920),(10894716476352497/1000000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (1839/2048) (95800339298813/200000000000000) (42735712708159/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(1839/2048),(95800339298813/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1839/2048),(42735712708159/100000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (5117/2872) (6127195419176223/1000000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(5117/2872),(6127195419176223/1000000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (1901/2048) (495810322158811/1000000000000000) (445494867849677/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(1901/2048),(495810322158811/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1901/2048),(445494867849677/1000000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (301/192) (3993960404188879/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(301/192),(3993960404188879/1000000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (493/512) (16098305474573/31250000000000) (233405271353741/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(493/512),(16098305474573/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(493/512),(233405271353741/500000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (20529/11488) (1238522321400927/200000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(20529/11488),(1238522321400927/200000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (953/1024) (49716888957131/100000000000000) (446976502468001/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(953/1024),(49716888957131/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(953/1024),(446976502468001/1000000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (6843/4352) (4031456333943763/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(6843/4352),(4031456333943763/1000000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (989/1024) (516784149370113/1000000000000000) (14644993184639/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(989/1024),(516784149370113/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(989/1024),(14644993184639/31250000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (355/144) (1502805189256097/62500000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(355/144),(1502805189256097/62500000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (1781/2048) (463338647762451/1000000000000000) (205383335943311/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(1781/2048),(463338647762451/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1781/2048),(205383335943311/500000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (2059/992) (5514765609805457/500000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(2059/992),(5514765609805457/500000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (461/512) (480354688631193/1000000000000000) (13400127630397/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(461/512),(480354688631193/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(461/512),(13400127630397/31250000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (20651/8352) (24398691155767287/1000000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(20651/8352),(24398691155767287/1000000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (893/1024) (464686646765171/1000000000000000) (103045766027371/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(893/1024),(464686646765171/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(893/1024),(103045766027371/250000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (20651/9920) (11166014204079501/1000000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(20651/9920),(11166014204079501/1000000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (1849/2048) (24085406059291/50000000000000) (6722714991643/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(1849/2048),(24085406059291/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1849/2048),(6722714991643/15625000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (10295/5744) (6258726202071131/1000000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(10295/5744),(6258726202071131/1000000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (1911/2048) (498527917529241/1000000000000000) (7007203557659/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(1911/2048),(498527917529241/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1911/2048),(7007203557659/15625000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (10295/6528) (2034652140698417/500000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(10295/6528),(2034652140698417/500000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (31/32) (259211610774267/500000000000000) (11761837298513/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(31/32),(259211610774267/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(31/32),(11761837298513/25000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (20651/11488) (316277333041391/50000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(20651/11488),(316277333041391/50000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (1917/2048) (20006374452907/40000000000000) (450246293794993/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(1917/2048),(20006374452907/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1917/2048),(450246293794993/1000000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (20651/13056) (2053753775672867/500000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(20651/13056),(2053753775672867/500000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (1989/2048) (519789650355547/1000000000000000) (472005018134037/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(1989/2048),(519789650355547/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1989/2048),(472005018134037/1000000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (632/457) (690000212057167/250000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(632/457),(690000212057167/250000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (2027/2048) (530190597419181/1000000000000000) (483748327903003/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(2027/2048),(530190597419181/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2027/2048),(483748327903003/1000000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (316/253) (2111482631880587/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(316/253),(2111482631880587/1000000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (2109/2048) (138183626882547/250000000000000) (1274350831681/2500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1368 ⟨(2109/2048),(138183626882547/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2109/2048),(1274350831681/2500000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (20285/14624) (2783122330233719/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(20285/14624),(2783122330233719/1000000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (127/128) (106312256768853/200000000000000) (121326841326373/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1296 ⟨(127/128),(106312256768853/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(127/128),(121326841326373/250000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (20285/16192) (531862965604853/250000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(20285/16192),(531862965604853/250000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (2115/2048) (138597393346673/250000000000000) (511678618878427/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1368 ⟨(2115/2048),(138597393346673/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2115/2048),(511678618878427/1000000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (632/555) (846789576881921/500000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(632/555),(846789576881921/500000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (2199/2048) (577642596061297/1000000000000000) (134841773534713/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1452 ⟨(2199/2048),(577642596061297/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2199/2048),(134841773534713/250000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (158/151) (175984447304367/125000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(158/151),(175984447304367/125000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (287/256) (302346662202063/500000000000000) (71588437271287/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1560 ⟨(287/256),(302346662202063/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(287/256),(71588437271287/125000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (4057/3552) (1705253024687237/1000000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(4057/3552),(1705253024687237/1000000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (2205/2048) (144827380203757/250000000000000) (541385593842953/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1464 ⟨(2205/2048),(144827380203757/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2205/2048),(541385593842953/1000000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (20285/19328) (708395157995303/500000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(20285/19328),(708395157995303/500000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (1151/1024) (303186936673443/500000000000000) (574821013910783/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1560 ⟨(1151/1024),(303186936673443/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1151/1024),(574821013910783/1000000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (10173/7312) (1403218754446529/500000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(10173/7312),(1403218754446529/500000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (1019/1024) (266603386130263/500000000000000) (121795634003719/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1296 ⟨(1019/1024),(266603386130263/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1019/1024),(121795634003719/250000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (10173/8096) (2143541868909763/1000000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(10173/8096),(2143541868909763/1000000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (2121/2048) (11120908144249/20000000000000) (32101376885921/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1380 ⟨(2121/2048),(11120908144249/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2121/2048),(32101376885921/62500000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (20407/14624) (1414974003435277/500000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(20407/14624),(1414974003435277/500000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (511/512) (534852988686529/1000000000000000) (489062452520377/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨(511/512),(534852988686529/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(511/512),(489062452520377/1000000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (20407/16192) (431950712957033/200000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(20407/16192),(431950712957033/200000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (2127/2048) (557702012192531/1000000000000000) (257785298724993/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1380 ⟨(2127/2048),(557702012192531/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2127/2048),(257785298724993/500000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.tail (3391/2960) (107312960238027/62500000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(3391/2960),(107312960238027/62500000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (2211/2048) (580977262460287/1000000000000000) (543409703873803/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1464 ⟨(2211/2048),(580977262460287/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2211/2048),(543409703873803/1000000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.tail (10173/9664) (1425761502103879/1000000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(10173/9664),(1425761502103879/1000000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (2309/2048) (24333424673221/40000000000000) (577294609285741/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1572 ⟨(2309/2048),(24333424673221/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2309/2048),(577294609285741/1000000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.tail (20407/17760) (864421362898067/500000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(20407/17760),(864421362898067/500000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (2217/2048) (72830728043577/125000000000000) (272719729161451/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1476 ⟨(2217/2048),(72830728043577/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2217/2048),(272719729161451/500000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.tail (20407/19328) (1434789494209803/1000000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(20407/19328),(1434789494209803/1000000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (2315/2048) (610018060776513/1000000000000000) (579421586287493/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1572 ⟨(2315/2048),(610018060776513/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2315/2048),(579421586287493/1000000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.tail (632/653) (1203276345917701/1000000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(632/653),(1203276345917701/1000000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (1201/1024) (634514246145293/1000000000000000) (30549384632073/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1656 ⟨(1201/1024),(634514246145293/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1201/1024),(30549384632073/50000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.tail (316/351) (210240859100399/200000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(316/351),(210240859100399/200000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (2517/2048) (667197429057329/1000000000000000) (40934398646589/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1776 ⟨(2517/2048),(667197429057329/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2517/2048),(40934398646589/62500000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.tail (20285/20896) (1210322148460601/1000000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(20285/20896),(1210322148460601/1000000000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (301/256) (127242148541597/200000000000000) (122643277451341/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1668 ⟨(301/256),(127242148541597/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(301/256),(122643277451341/200000000000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.tail (20285/22464) (1056928823823013/1000000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(20285/22464),(1056928823823013/1000000000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.lens (631/512) (334599258552017/500000000000000) (164428690888717/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1788 ⟨(631/512),(334599258552017/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(631/512),(164428690888717/250000000000000)⟩ (by decide +kernel))
private def w120 := EndpointWitness.lens (3107/2048) (841392322111833/1000000000000000) (14599640687757/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2364 ⟨(3107/2048),(841392322111833/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3107/2048),(14599640687757/15625000000000)⟩ (by decide +kernel))
private def w121 := EndpointWitness.lens (661/512) (351861425637499/500000000000000) (70682197038983/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1908 ⟨(661/512),(351861425637499/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(661/512),(70682197038983/100000000000000)⟩ (by decide +kernel))
private def w122 := EndpointWitness.lens (2937/2048) (3159766186633/4000000000000) (421331281008631/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2196 ⟨(2937/2048),(3159766186633/4000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2937/2048),(421331281008631/500000000000000)⟩ (by decide +kernel))
private def w123 := EndpointWitness.lens (2783/2048) (744265257328347/1000000000000000) (15363458978003/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2040 ⟨(2783/2048),(744265257328347/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2783/2048),(15363458978003/20000000000000)⟩ (by decide +kernel))
private def w124 := EndpointWitness.lens (3115/2048) (843842218596393/1000000000000000) (469485775291827/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2364 ⟨(3115/2048),(843842218596393/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3115/2048),(469485775291827/500000000000000)⟩ (by decide +kernel))
private def w125 := EndpointWitness.lens (2651/2048) (705749992355023/1000000000000000) (354895826044467/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1908 ⟨(2651/2048),(705749992355023/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2651/2048),(354895826044467/500000000000000)⟩ (by decide +kernel))
private def w126 := EndpointWitness.lens (2945/2048) (396168828068657/500000000000000) (105842677733627/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2196 ⟨(2945/2048),(396168828068657/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2945/2048),(105842677733627/125000000000000)⟩ (by decide +kernel))
private def w127 := EndpointWitness.lens (2791/2048) (74661775941697/100000000000000) (385932304464611/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2052 ⟨(2791/2048),(74661775941697/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2791/2048),(385932304464611/500000000000000)⟩ (by decide +kernel))
private def w128 := EndpointWitness.tail (10173/10448) (12174092078051/10000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(10173/10448),(12174092078051/10000000000000)⟩ (by decide +kernel))
private def w129 := EndpointWitness.lens (2415/2048) (25527646939541/40000000000000) (307912629574459/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1668 ⟨(2415/2048),(25527646939541/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2415/2048),(307912629574459/500000000000000)⟩ (by decide +kernel))
private def w130 := EndpointWitness.tail (3391/3744) (1062684526126707/1000000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(3391/3744),(1062684526126707/1000000000000000)⟩ (by decide +kernel))
private def w131 := EndpointWitness.lens (2531/2048) (2097503075321/3125000000000) (132097951328497/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1788 ⟨(2531/2048),(2097503075321/3125000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2531/2048),(132097951328497/200000000000000)⟩ (by decide +kernel))
private def w132 := EndpointWitness.tail (20407/20896) (244907553106203/200000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(20407/20896),(244907553106203/200000000000000)⟩ (by decide +kernel))
private def w133 := EndpointWitness.lens (1211/1024) (160043221482623/250000000000000) (618443595791361/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1680 ⟨(1211/1024),(160043221482623/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1211/1024),(618443595791361/1000000000000000)⟩ (by decide +kernel))
private def w134 := EndpointWitness.tail (20407/22464) (534235786088397/500000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(20407/22464),(534235786088397/500000000000000)⟩ (by decide +kernel))
private def w135 := EndpointWitness.lens (1269/1024) (673204836541003/1000000000000000) (165818859084517/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1800 ⟨(1269/1024),(673204836541003/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1269/1024),(165818859084517/250000000000000)⟩ (by decide +kernel))
private def w136 := EndpointWitness.lens (781/512) (105825196113859/125000000000000) (236043155248033/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2376 ⟨(781/512),(105825196113859/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(781/512),(236043155248033/250000000000000)⟩ (by decide +kernel))
private def w137 := EndpointWitness.lens (1329/1024) (707778634985127/1000000000000000) (2784271417199/3906250000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1920 ⟨(1329/1024),(707778634985127/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1329/1024),(2784271417199/3906250000000)⟩ (by decide +kernel))
private def w138 := EndpointWitness.lens (2953/2048) (397368079114051/500000000000000) (850842315001687/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2208 ⟨(2953/2048),(397368079114051/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2953/2048),(850842315001687/1000000000000000)⟩ (by decide +kernel))
private def w139 := EndpointWitness.lens (1399/1024) (187169491527583/250000000000000) (775109983687153/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2052 ⟨(1399/1024),(187169491527583/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(1399/1024),(775109983687153/1000000000000000)⟩ (by decide +kernel))
private def w140 := EndpointWitness.lens (783/512) (424528600389781/500000000000000) (948824711819477/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2388 ⟨(783/512),(424528600389781/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(783/512),(948824711819477/1000000000000000)⟩ (by decide +kernel))
private def w141 := EndpointWitness.lens (1333/1024) (142019786282513/200000000000000) (44762267762381/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1920 ⟨(1333/1024),(142019786282513/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1333/1024),(44762267762381/62500000000000)⟩ (by decide +kernel))
private def w142 := EndpointWitness.lens (2961/2048) (39856853302963/50000000000000) (13358835096867/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2220 ⟨(2961/2048),(39856853302963/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2961/2048),(13358835096867/15625000000000)⟩ (by decide +kernel))
private def w143 := EndpointWitness.lens (1403/1024) (375517259189989/500000000000000) (778836471926337/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2064 ⟨(1403/1024),(375517259189989/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(1403/1024),(778836471926337/1000000000000000)⟩ (by decide +kernel))
private def w144 := EndpointWitness.tail (5117/3656) (570731092084747/200000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(5117/3656),(570731092084747/200000000000000)⟩ (by decide +kernel))
private def w145 := EndpointWitness.lens (1025/1024) (536499936176549/1000000000000000) (15342098227421/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨(1025/1024),(536499936176549/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1025/1024),(15342098227421/31250000000000)⟩ (by decide +kernel))
private def w146 := EndpointWitness.tail (5117/4048) (217608787038747/100000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(5117/4048),(217608787038747/100000000000000)⟩ (by decide +kernel))
private def w147 := EndpointWitness.lens (2133/2048) (559359391522631/1000000000000000) (517524351793789/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1392 ⟨(2133/2048),(559359391522631/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2133/2048),(517524351793789/1000000000000000)⟩ (by decide +kernel))
private def w148 := EndpointWitness.tail (20529/14624) (2877561519517571/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(20529/14624),(2877561519517571/1000000000000000)⟩ (by decide +kernel))
private def w149 := EndpointWitness.lens (257/256) (538147617794689/1000000000000000) (246418318460953/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(257/256),(538147617794689/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(257/256),(246418318460953/500000000000000)⟩ (by decide +kernel))
private def w150 := EndpointWitness.tail (20529/16192) (2192545713019121/1000000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(20529/16192),(2192545713019121/1000000000000000)⟩ (by decide +kernel))
private def w151 := EndpointWitness.lens (2139/2048) (561017548409141/1000000000000000) (259741662249219/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1392 ⟨(2139/2048),(561017548409141/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2139/2048),(259741662249219/500000000000000)⟩ (by decide +kernel))
private def w152 := EndpointWitness.tail (5117/4440) (1740759669142383/1000000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(5117/4440),(1740759669142383/1000000000000000)⟩ (by decide +kernel))
private def w153 := EndpointWitness.lens (139/128) (584593521068609/1000000000000000) (547814684897111/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1488 ⟨(139/128),(584593521068609/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(139/128),(547814684897111/1000000000000000)⟩ (by decide +kernel))
private def w154 := EndpointWitness.tail (5117/4832) (57754986080269/40000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(5117/4832),(57754986080269/40000000000000)⟩ (by decide +kernel))
private def w155 := EndpointWitness.lens (1161/1024) (152995506209667/250000000000000) (145477747776631/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1584 ⟨(1161/1024),(152995506209667/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(1161/1024),(145477747776631/250000000000000)⟩ (by decide +kernel))
private def w156 := EndpointWitness.tail (6843/5920) (438189689047231/250000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(6843/5920),(438189689047231/250000000000000)⟩ (by decide +kernel))
private def w157 := EndpointWitness.lens (1115/1024) (586263871703533/1000000000000000) (274928393481921/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1488 ⟨(1115/1024),(586263871703533/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(1115/1024),(274928393481921/500000000000000)⟩ (by decide +kernel))
private def w158 := EndpointWitness.tail (20529/19328) (181627167183827/125000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(20529/19328),(181627167183827/125000000000000)⟩ (by decide +kernel))
private def w159 := EndpointWitness.lens (291/256) (613666380519507/1000000000000000) (146012902351861/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1584 ⟨(291/256),(613666380519507/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(291/256),(146012902351861/250000000000000)⟩ (by decide +kernel))
private def w160 := EndpointWitness.tail (10295/7312) (145083392396971/50000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(10295/7312),(145083392396971/50000000000000)⟩ (by decide +kernel))
private def w161 := EndpointWitness.lens (1031/1024) (539796036614939/1000000000000000) (24736548113561/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(1031/1024),(539796036614939/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1031/1024),(24736548113561/50000000000000)⟩ (by decide +kernel))
private def w162 := EndpointWitness.tail (10295/8096) (2209128026995781/1000000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(10295/8096),(2209128026995781/1000000000000000)⟩ (by decide +kernel))
private def w163 := EndpointWitness.lens (2145/2048) (56267648606921/100000000000000) (521447547060637/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1404 ⟨(2145/2048),(56267648606921/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2145/2048),(521447547060637/1000000000000000)⟩ (by decide +kernel))
private def w164 := EndpointWitness.tail (20651/14624) (1462988061707353/500000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(20651/14624),(1462988061707353/500000000000000)⟩ (by decide +kernel))
private def w165 := EndpointWitness.lens (2067/2048) (27058514216513/50000000000000) (496313278531801/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(2067/2048),(27058514216513/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2067/2048),(496313278531801/1000000000000000)⟩ (by decide +kernel))
private def w166 := EndpointWitness.tail (20651/16192) (556458938424847/250000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(20651/16192),(556458938424847/250000000000000)⟩ (by decide +kernel))
private def w167 := EndpointWitness.lens (2151/2048) (282168103865407/500000000000000) (261708525591631/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1404 ⟨(2151/2048),(282168103865407/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2151/2048),(261708525591631/500000000000000)⟩ (by decide +kernel))
private def w168 := EndpointWitness.tail (2059/1776) (882420276576863/500000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(2059/1776),(882420276576863/500000000000000)⟩ (by decide +kernel))
private def w169 := EndpointWitness.lens (559/512) (587935053271967/1000000000000000) (551904642922881/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1500 ⟨(559/512),(587935053271967/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(559/512),(551904642922881/1000000000000000)⟩ (by decide +kernel))
private def w170 := EndpointWitness.tail (10295/9664) (2924435829739/2000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(10295/9664),(2924435829739/2000000000000)⟩ (by decide +kernel))
private def w171 := EndpointWitness.lens (2335/2048) (307816292378711/500000000000000) (293278517647107/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1596 ⟨(2335/2048),(307816292378711/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2335/2048),(293278517647107/500000000000000)⟩ (by decide +kernel))
private def w172 := EndpointWitness.tail (20651/17760) (888502815078859/500000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(20651/17760),(888502815078859/500000000000000)⟩ (by decide +kernel))
private def w173 := EndpointWitness.lens (2243/2048) (147471454961707/250000000000000) (277150563636081/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1500 ⟨(2243/2048),(147471454961707/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2243/2048),(277150563636081/500000000000000)⟩ (by decide +kernel))
private def w174 := EndpointWitness.tail (20651/19328) (1471476750777963/1000000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(20651/19328),(1471476750777963/1000000000000000)⟩ (by decide +kernel))
private def w175 := EndpointWitness.lens (2341/2048) (308659434518599/500000000000000) (29435573882627/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1596 ⟨(2341/2048),(308659434518599/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2341/2048),(29435573882627/50000000000000)⟩ (by decide +kernel))
private def w176 := EndpointWitness.tail (5117/5224) (615854032316367/500000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(5117/5224),(615854032316367/500000000000000)⟩ (by decide +kernel))
private def w177 := EndpointWitness.lens (2429/2048) (32107794303961/50000000000000) (310535733086287/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1692 ⟨(2429/2048),(32107794303961/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2429/2048),(310535733086287/500000000000000)⟩ (by decide +kernel))
private def w178 := EndpointWitness.tail (5117/5616) (1074290132661469/1000000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(5117/5616),(1074290132661469/1000000000000000)⟩ (by decide +kernel))
private def w179 := EndpointWitness.lens (2545/2048) (337605040468351/500000000000000) (41629492628401/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1800 ⟨(2545/2048),(337605040468351/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2545/2048),(41629492628401/62500000000000)⟩ (by decide +kernel))
private def w180 := EndpointWitness.tail (20529/20896) (1238920349527507/1000000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(20529/20896),(1238920349527507/1000000000000000)⟩ (by decide +kernel))
private def w181 := EndpointWitness.lens (2435/2048) (321928315002001/500000000000000) (155832891823541/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1692 ⟨(2435/2048),(321928315002001/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2435/2048),(155832891823541/250000000000000)⟩ (by decide +kernel))
private def w182 := EndpointWitness.tail (2281/2496) (27003509479961/25000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(2281/2496),(27003509479961/25000000000000)⟩ (by decide +kernel))
private def w183 := EndpointWitness.lens (319/256) (338608361919033/500000000000000) (33443958694739/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1812 ⟨(319/256),(338608361919033/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(319/256),(33443958694739/50000000000000)⟩ (by decide +kernel))
private def w184 := EndpointWitness.lens (785/512) (425757777657067/500000000000000) (476752147541647/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2388 ⟨(785/512),(425757777657067/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(785/512),(476752147541647/500000000000000)⟩ (by decide +kernel))
private def w185 := EndpointWitness.lens (2673/2048) (712130815511051/1000000000000000) (359602230300331/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1932 ⟨(2673/2048),(712130815511051/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2673/2048),(359602230300331/500000000000000)⟩ (by decide +kernel))
private def w186 := EndpointWitness.lens (371/256) (399619922127123/500000000000000) (429295795457233/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2220 ⟨(371/256),(399619922127123/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(371/256),(429295795457233/500000000000000)⟩ (by decide +kernel))
private def w187 := EndpointWitness.lens (2813/2048) (94137285873129/125000000000000) (782112577403479/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2076 ⟨(2813/2048),(94137285873129/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2813/2048),(782112577403479/1000000000000000)⟩ (by decide +kernel))
private def w188 := EndpointWitness.lens (787/512) (426988323899309/500000000000000) (119776454916061/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2400 ⟨(787/512),(426988323899309/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(787/512),(119776454916061/125000000000000)⟩ (by decide +kernel))
private def w189 := EndpointWitness.lens (335/256) (357082111752763/500000000000000) (28889003164751/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1944 ⟨(335/256),(357082111752763/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(335/256),(28889003164751/40000000000000)⟩ (by decide +kernel))
private def w190 := EndpointWitness.lens (93/64) (801645298522909/1000000000000000) (86275697854471/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2232 ⟨(93/64),(801645298522909/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(93/64),(86275697854471/100000000000000)⟩ (by decide +kernel))
private def w191 := EndpointWitness.lens (2821/2048) (94432366337891/125000000000000) (785874482104821/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2076 ⟨(2821/2048),(94432366337891/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2821/2048),(785874482104821/1000000000000000)⟩ (by decide +kernel))
private def w192 := EndpointWitness.tail (10295/10448) (1246174866063767/1000000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(10295/10448),(1246174866063767/1000000000000000)⟩ (by decide +kernel))
private def w193 := EndpointWitness.lens (1221/1024) (645842037738667/1000000000000000) (6259773281979/10000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1704 ⟨(1221/1024),(645842037738667/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1221/1024),(6259773281979/10000000000000)⟩ (by decide +kernel))
private def w194 := EndpointWitness.tail (10295/11232) (543011242169997/500000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(10295/11232),(543011242169997/500000000000000)⟩ (by decide +kernel))
private def w195 := EndpointWitness.lens (2559/2048) (679224771824003/1000000000000000) (335848696330201/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1812 ⟨(2559/2048),(679224771824003/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2559/2048),(335848696330201/500000000000000)⟩ (by decide +kernel))
private def w196 := EndpointWitness.tail (20651/20896) (15668398269119/12500000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(20651/20896),(15668398269119/12500000000000)⟩ (by decide +kernel))
private def w197 := EndpointWitness.lens (2449/2048) (323914375300671/500000000000000) (157158205789413/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1704 ⟨(2449/2048),(323914375300671/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2449/2048),(157158205789413/250000000000000)⟩ (by decide +kernel))
private def w198 := EndpointWitness.tail (20651/22464) (545968310789041/500000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(20651/22464),(545968310789041/500000000000000)⟩ (by decide +kernel))
private def w199 := EndpointWitness.lens (1283/1024) (136246846300863/200000000000000) (337263309929073/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1824 ⟨(1283/1024),(136246846300863/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(1283/1024),(337263309929073/500000000000000)⟩ (by decide +kernel))
private def w200 := EndpointWitness.lens (3157/2048) (856748668712829/1000000000000000) (192708184634887/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2412 ⟨(3157/2048),(856748668712829/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3157/2048),(192708184634887/200000000000000)⟩ (by decide +kernel))
private def w201 := EndpointWitness.lens (21/16) (358244996783503/500000000000000) (72569257173549/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1944 ⟨(21/16),(358244996783503/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(21/16),(72569257173549/100000000000000)⟩ (by decide +kernel))
private def w202 := EndpointWitness.lens (373/256) (402026598370091/500000000000000) (866945206032797/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2244 ⟨(373/256),(402026598370091/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(373/256),(866945206032797/1000000000000000)⟩ (by decide +kernel))
private def w203 := EndpointWitness.lens (2829/2048) (378910886780009/500000000000000) (98706940030829/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2088 ⟨(2829/2048),(378910886780009/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2829/2048),(98706940030829/125000000000000)⟩ (by decide +kernel))
private def w204 := EndpointWitness.lens (3165/2048) (171843126112549/200000000000000) (193661633195397/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2412 ⟨(3165/2048),(171843126112549/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3165/2048),(193661633195397/200000000000000)⟩ (by decide +kernel))
private def w205 := EndpointWitness.lens (2695/2048) (11226979551329/15625000000000) (728740172984809/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1956 ⟨(2695/2048),(11226979551329/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2695/2048),(728740172984809/1000000000000000)⟩ (by decide +kernel))
private def w206 := EndpointWitness.lens (187/128) (806463552359549/1000000000000000) (174231297467231/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2244 ⟨(187/128),(806463552359549/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(187/128),(174231297467231/200000000000000)⟩ (by decide +kernel))
private def w207 := EndpointWitness.lens (709/512) (2374659607581/3125000000000) (792979759652291/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2088 ⟨(709/512),(2374659607581/3125000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(709/512),(792979759652291/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitM (.leaf (w4, w5)) (.leaf (w6, w7)))) (.splitT (.splitM (.splitT (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))) (.splitM (.leaf (w12, w13)) (.leaf (w14, w15)))) (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23))))) (.splitM (.splitT (.splitM (.leaf (w24, w25)) (.leaf (w26, w27))) (.splitM (.leaf (w28, w29)) (.leaf (w30, w31)))) (.splitT (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))) (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))))))) (.splitM (.splitT (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitM (.leaf (w44, w45)) (.leaf (w46, w47)))) (.splitT (.splitM (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitM (.leaf (w52, w53)) (.leaf (w54, w55)))) (.splitT (.splitM (.leaf (w56, w57)) (.leaf (w58, w59))) (.splitM (.leaf (w60, w61)) (.leaf (w62, w63))))) (.splitM (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71)))) (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79)))))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87)))) (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95))))) (.splitM (.splitT (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))) (.splitM (.leaf (w100, w101)) (.leaf (w102, w103)))) (.splitT (.splitM (.leaf (w104, w105)) (.leaf (w106, w107))) (.splitM (.leaf (w108, w109)) (.leaf (w110, w111)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w112, w113)) (.leaf (w114, w115))) (.splitM (.leaf (w116, w117)) (.leaf (w118, w119)))) (.splitT (.splitM (.leaf (w120, w121)) (.leaf (w122, w123))) (.splitM (.leaf (w124, w125)) (.leaf (w126, w127))))) (.splitM (.splitT (.splitM (.leaf (w128, w129)) (.leaf (w130, w131))) (.splitM (.leaf (w132, w133)) (.leaf (w134, w135)))) (.splitT (.splitM (.leaf (w136, w137)) (.leaf (w138, w139))) (.splitM (.leaf (w140, w141)) (.leaf (w142, w143))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w144, w145)) (.leaf (w146, w147))) (.splitM (.leaf (w148, w149)) (.leaf (w150, w151)))) (.splitT (.splitM (.leaf (w152, w153)) (.leaf (w154, w155))) (.splitM (.leaf (w156, w157)) (.leaf (w158, w159))))) (.splitM (.splitT (.splitM (.leaf (w160, w161)) (.leaf (w162, w163))) (.splitM (.leaf (w164, w165)) (.leaf (w166, w167)))) (.splitT (.splitM (.leaf (w168, w169)) (.leaf (w170, w171))) (.splitM (.leaf (w172, w173)) (.leaf (w174, w175)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w176, w177)) (.leaf (w178, w179))) (.splitM (.leaf (w180, w181)) (.leaf (w182, w183)))) (.splitT (.splitM (.leaf (w184, w185)) (.leaf (w186, w187))) (.splitM (.leaf (w188, w189)) (.leaf (w190, w191))))) (.splitM (.splitT (.splitM (.leaf (w192, w193)) (.leaf (w194, w195))) (.splitM (.leaf (w196, w197)) (.leaf (w198, w199)))) (.splitT (.splitM (.leaf (w200, w201)) (.leaf (w202, w203))) (.splitM (.leaf (w204, w205)) (.leaf (w206, w207))))))))

private theorem verified_witnesses : tree_Lemma22Part0250.checkWitness ⟨(79/200),(2589/6400),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0250 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0250.AllLeaves (TimeAreaData Y) ⟨(79/200),(2589/6400),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0250 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0250
