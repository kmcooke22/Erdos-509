import WitnessEndpoint
import Lemma22Part0249
import DenseClockReplay0768
import DenseClockReplay0780
import DenseClockReplay0792
import DenseClockReplay0864
import DenseClockReplay0876
import DenseClockReplay0888
import DenseClockReplay0972
import DenseClockReplay0984
import DenseClockReplay0996
import DenseClockReplay1008
import DenseClockReplay1032
import DenseClockReplay1044
import DenseClockReplay1056
import DenseClockReplay1068
import DenseClockReplay1092
import DenseClockReplay1104
import DenseClockReplay1116
import DenseClockReplay1128
import DenseClockReplay1164
import DenseClockReplay1176
import DenseClockReplay1188
import DenseClockReplay1200
import DenseClockReplay1236
import DenseClockReplay1248
import DenseClockReplay1260
import DenseClockReplay1272
import DenseClockReplay1284
import DenseClockReplay1320
import DenseClockReplay1332
import DenseClockReplay1344
import DenseClockReplay1356
import DenseClockReplay1404
import DenseClockReplay1416
import DenseClockReplay1428
import DenseClockReplay1440
import DenseClockReplay1452
import DenseClockReplay1500
import DenseClockReplay1512
import DenseClockReplay1524
import DenseClockReplay1536
import DenseClockReplay1548
import DenseClockReplay1608
import DenseClockReplay1620
import DenseClockReplay1632
import DenseClockReplay1644
import DenseClockReplay1656
import DenseClockReplay1716
import DenseClockReplay1728
import DenseClockReplay1740
import DenseClockReplay1752
import DenseClockReplay1764
import DenseClockReplay1848
import DenseClockReplay1860
import DenseClockReplay1872
import DenseClockReplay1884
import DenseClockReplay1896
import DenseClockReplay1980
import DenseClockReplay1992
import DenseClockReplay2004
import DenseClockReplay2016
import DenseClockReplay2028
import DenseClockReplay2052
import DenseClockReplay2136
import DenseClockReplay2148
import DenseClockReplay2160
import DenseClockReplay2172
import DenseClockReplay2184
import DenseClockReplay2208
import DenseClockReplay2292
import DenseClockReplay2304
import DenseClockReplay2316
import DenseClockReplay2328
import DenseClockReplay2340
import DenseClockReplay2352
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
import TailReplay0000
import TailReplay0064
import TailReplay0128
import TailReplay0192
import TailReplay0576
import TailReplay0640
import TailReplay0704
import TailReplay1024
import TailReplay1088
import TailReplay1152
import TailReplay1472
import TailReplay1536
import TailReplay1792
import TailReplay1856
import TailReplay2048
import TailReplay2112
import TailReplay2240
import TailReplay2304
import TailReplay2432
import TailReplay2496
import TailReplay2688
import TailReplay2944
import TailReplay3200
import TailReplay3456

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (2467/456) (868664521966095101/100000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(2467/456),(868664521966095101/100000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (47/64) (194636978900439/500000000000000) (167975190657709/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(47/64),(194636978900439/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(47/64),(167975190657709/500000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (2467/848) (3651631881969613/62500000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(2467/848),(3651631881969613/62500000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (25/32) (10370306483571/25000000000000) (7222328727879/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(25/32),(10370306483571/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(25/32),(7222328727879/20000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (9929/1824) (9287531289055583007/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(9929/1824),(9287531289055583007/1000000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (1513/2048) (391662701305457/1000000000000000) (338278322272313/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(1513/2048),(391662701305457/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1513/2048),(338278322272313/1000000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (9929/3392) (60565768788686767/1000000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(9929/3392),(60565768788686767/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (805/1024) (52185012497663/125000000000000) (363781795353751/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(805/1024),(52185012497663/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(805/1024),(363781795353751/1000000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (2467/1044) (19597858387076821/1000000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(2467/1044),(19597858387076821/1000000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (855/1024) (111060429930061/250000000000000) (390923542325599/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(855/1024),(111060429930061/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(855/1024),(390923542325599/1000000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (2467/1240) (9284988093983471/1000000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(2467/1240),(9284988093983471/1000000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (885/1024) (460374528198559/1000000000000000) (407659579179549/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(885/1024),(460374528198559/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(885/1024),(407659579179549/1000000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (6599/2784) (19886230826824743/1000000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(6599/2784),(19886230826824743/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (1715/2048) (445583890429177/1000000000000000) (392304839767389/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(1715/2048),(445583890429177/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1715/2048),(392304839767389/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (19797/9920) (4699941768956989/500000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(19797/9920),(4699941768956989/500000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (111/128) (5774888366683/12500000000000) (409352833072461/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(111/128),(5774888366683/12500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(111/128),(409352833072461/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (2467/1436) (5394067842755419/1000000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(2467/1436),(5394067842755419/1000000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1835/2048) (119479904702951/250000000000000) (426201509473189/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(1835/2048),(119479904702951/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1835/2048),(426201509473189/1000000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (2467/1632) (892576198109069/250000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(2467/1632),(892576198109069/250000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (1905/2048) (496897139297913/1000000000000000) (27917496547167/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(1905/2048),(496897139297913/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1905/2048),(27917496547167/62500000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (19797/11488) (1090331378283627/200000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(19797/11488),(1090331378283627/200000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (1841/2048) (59942855075137/125000000000000) (85587116919227/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(1841/2048),(59942855075137/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1841/2048),(85587116919227/200000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (6599/4352) (144152935061459/40000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(6599/4352),(144152935061459/40000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (955/1024) (31141004688429/62500000000000) (224081945354303/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(955/1024),(31141004688429/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(955/1024),(224081945354303/500000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (9929/4176) (2522355814899473/125000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(9929/4176),(2522355814899473/125000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (215/256) (446926461544009/1000000000000000) (196844264141077/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(215/256),(446926461544009/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(215/256),(196844264141077/500000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (9929/4960) (9516200735206203/1000000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(9929/4960),(9516200735206203/1000000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (1781/2048) (463338647762451/1000000000000000) (205383335943311/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(1781/2048),(463338647762451/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1781/2048),(205383335943311/500000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (19919/8352) (10237883950738469/500000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(19919/8352),(10237883950738469/500000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (1725/2048) (448269434571453/1000000000000000) (197537309909557/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(1725/2048),(448269434571453/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1725/2048),(197537309909557/500000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (19919/9920) (2408489319773939/250000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(19919/9920),(2408489319773939/250000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (893/1024) (464686646765171/1000000000000000) (103045766027371/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(893/1024),(464686646765171/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(893/1024),(103045766027371/250000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (9929/5744) (5509860781907553/1000000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(9929/5744),(5509860781907553/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (923/1024) (96179201742679/200000000000000) (214691813675061/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(923/1024),(96179201742679/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(923/1024),(214691813675061/500000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (9929/6528) (1818828319193503/500000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(9929/6528),(1818828319193503/500000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (479/512) (31242962980183/62500000000000) (44994845788839/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(479/512),(31242962980183/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(479/512),(44994845788839/100000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (19919/11488) (5568686078500767/1000000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(19919/11488),(5568686078500767/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (463/512) (482520392784699/1000000000000000) (21556243749853/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(463/512),(482520392784699/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(463/512),(21556243749853/50000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (19919/13056) (7171499086391/1953125000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(19919/13056),(7171499086391/1953125000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (961/1024) (50151940829553/100000000000000) (11293430725939/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(961/1024),(50151940829553/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(961/1024),(11293430725939/25000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (1665/304) (9929982779767709399/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(1665/304),(9929982779767709399/1000000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (761/1024) (394052553531599/1000000000000000) (340612583976443/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0780 ⟨(761/1024),(394052553531599/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(761/1024),(340612583976443/1000000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (4995/1696) (62783785228272761/1000000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(4995/1696),(62783785228272761/1000000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (405/512) (420149418720663/1000000000000000) (183227881948723/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(405/512),(420149418720663/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(405/512),(183227881948723/500000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (529/96) (5308437459730394187/500000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(529/96),(5308437459730394187/500000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (1531/2048) (9911088063677/25000000000000) (85738306184923/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(1531/2048),(9911088063677/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1531/2048),(85738306184923/250000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (10051/3392) (16270757254575249/250000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(10051/3392),(16270757254575249/250000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (1629/2048) (422553078884967/1000000000000000) (368869768734429/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(1629/2048),(422553078884967/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1629/2048),(368869768734429/1000000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (555/232) (4155411665937613/200000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(555/232),(4155411665937613/200000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (865/1024) (112403202755409/250000000000000) (396463126383259/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(865/1024),(112403202755409/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(865/1024),(396463126383259/1000000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (999/496) (4876585490261381/500000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(999/496),(4876585490261381/500000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (1791/2048) (466035067896039/1000000000000000) (82720404491519/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(1791/2048),(466035067896039/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1791/2048),(82720404491519/200000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (20041/8352) (21082782092100189/1000000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(20041/8352),(21082782092100189/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (1735/2048) (450956592408121/1000000000000000) (397854060035729/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0996 ⟨(1735/2048),(450956592408121/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1735/2048),(397854060035729/1000000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (20041/9920) (2468464967706391/250000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(20041/9920),(2468464967706391/250000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (1797/2048) (467653732654597/1000000000000000) (415308177755713/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(1797/2048),(467653732654597/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1797/2048),(415308177755713/1000000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (4995/2872) (225125576622299/40000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(4995/2872),(225125576622299/40000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (1857/2048) (48387453333827/100000000000000) (43257892755203/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(1857/2048),(48387453333827/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1857/2048),(43257892755203/100000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (1665/1088) (3706279040051243/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(1665/1088),(3706279040051243/1000000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (1927/2048) (100575984221893/200000000000000) (453231101130139/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(1927/2048),(100575984221893/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1927/2048),(453231101130139/1000000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (20041/11488) (284411374913413/50000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(20041/11488),(284411374913413/50000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (931/1024) (485229118479107/1000000000000000) (434035733587631/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(931/1024),(485229118479107/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(931/1024),(434035733587631/1000000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (20041/13056) (3741074171818699/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(20041/13056),(3741074171818699/1000000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (1933/2048) (504513153739137/1000000000000000) (455027644852669/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(1933/2048),(504513153739137/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1933/2048),(455027644852669/1000000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (10051/4176) (5348251105738417/250000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(10051/4176),(5348251105738417/250000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (1741/2048) (452569666724023/1000000000000000) (199763200620481/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0996 ⟨(1741/2048),(452569666724023/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1741/2048),(199763200620481/500000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (10051/4960) (2499010551117027/250000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(10051/4960),(2499010551117027/250000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (901/1024) (234501543976409/500000000000000) (416732826642673/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(901/1024),(234501543976409/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(901/1024),(416732826642673/1000000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (6721/2784) (21707791516376821/1000000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(6721/2784),(21707791516376821/1000000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (873/1024) (9078286886303/20000000000000) (25057669826381/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1008 ⟨(873/1024),(9078286886303/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(873/1024),(25057669826381/62500000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (20163/9920) (5059868230900543/500000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(20163/9920),(5059868230900543/500000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (1807/2048) (47035287037419/100000000000000) (418160082759567/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(1807/2048),(47035287037419/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1807/2048),(418160082759567/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (10051/5744) (1149791420682149/200000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(10051/5744),(1149791420682149/200000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (467/512) (243427604885793/500000000000000) (43578755470417/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(467/512),(243427604885793/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(467/512),(43578755470417/100000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (10051/6528) (3776195965767177/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(10051/6528),(3776195965767177/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (1939/2048) (253073531229329/500000000000000) (22841423202659/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(1939/2048),(253073531229329/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1939/2048),(22841423202659/50000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (20163/11488) (5810335080113949/1000000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(20163/11488),(5810335080113949/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (1873/2048) (488210778679981/1000000000000000) (437250466678951/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(1873/2048),(488210778679981/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1873/2048),(437250466678951/1000000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (6721/4352) (476455936081589/125000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(6721/4352),(476455936081589/125000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (243/256) (507509171601659/1000000000000000) (458332431126503/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(243/256),(507509171601659/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(243/256),(458332431126503/1000000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (2467/1828) (51636234987753/20000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(2467/1828),(51636234987753/20000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (495/512) (4041643977047/7812500000000) (234625260255009/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(495/512),(4041643977047/7812500000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(495/512),(234625260255009/500000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (2467/2024) (99398467442043/50000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(2467/2024),(99398467442043/50000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (2061/2048) (539521248819553/1000000000000000) (24720745230807/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(2061/2048),(539521248819553/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2061/2048),(24720745230807/50000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (19797/14624) (520688095932443/200000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(19797/14624),(520688095932443/200000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (993/1024) (16217804205077/31250000000000) (471085726751741/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(993/1024),(16217804205077/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(993/1024),(471085726751741/1000000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (19797/16192) (1001502221653929/500000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(19797/16192),(1001502221653929/500000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (2067/2048) (27058514216513/50000000000000) (496313278531801/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(2067/2048),(27058514216513/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2067/2048),(496313278531801/1000000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (2467/2220) (1603019722390427/1000000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(2467/2220),(1603019722390427/1000000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (537/512) (563506248697647/1000000000000000) (104486327387473/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1404 ⟨(537/512),(563506248697647/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(537/512),(104486327387473/200000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (2467/2416) (1338547669548553/1000000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(2467/2416),(1338547669548553/1000000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (561/512) (590164593805711/1000000000000000) (13866103216523/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1500 ⟨(561/512),(590164593805711/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(561/512),(13866103216523/25000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (6599/5920) (161406936555901/100000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(6599/5920),(161406936555901/100000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (2155/2048) (565443125993947/1000000000000000) (524733003881729/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1416 ⟨(2155/2048),(565443125993947/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2155/2048),(524733003881729/1000000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (19797/19328) (33675585484201/25000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(19797/19328),(33675585484201/25000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (1125/1024) (36989857966509/62500000000000) (278352773556159/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1512 ⟨(1125/1024),(36989857966509/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1125/1024),(278352773556159/500000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (9929/7312) (2625250401293353/1000000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(9929/7312),(2625250401293353/1000000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (1991/2048) (520336358559437/1000000000000000) (472618506619513/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(1991/2048),(520336358559437/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1991/2048),(472618506619513/1000000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (9929/8096) (2018153248816613/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(9929/8096),(2018153248816613/1000000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (2073/2048) (542820062704611/1000000000000000) (498216537461767/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(2073/2048),(542820062704611/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2073/2048),(498216537461767/1000000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (19919/14624) (529448606436749/200000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(19919/14624),(529448606436749/200000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (1997/2048) (130494238305911/250000000000000) (94892399076861/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(1997/2048),(130494238305911/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1997/2048),(94892399076861/200000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (19919/16192) (508354156342109/250000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(19919/16192),(508354156342109/250000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (2079/2048) (272235293522473/500000000000000) (31257794421691/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(2079/2048),(272235293522473/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2079/2048),(31257794421691/62500000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.tail (9929/8880) (162519517411249/100000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(9929/8880),(162519517411249/100000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (2161/2048) (113420832305533/200000000000000) (526711381621477/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1416 ⟨(2161/2048),(113420832305533/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2161/2048),(526711381621477/1000000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.tail (9929/9664) (677776419026573/500000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(9929/9664),(677776419026573/500000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (2257/2048) (148447695391699/250000000000000) (55911795896459/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1512 ⟨(2257/2048),(148447695391699/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2257/2048),(55911795896459/100000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.tail (19919/17760) (818198836530103/500000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(19919/17760),(818198836530103/500000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (2167/2048) (568765989724281/1000000000000000) (264347563242053/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1428 ⟨(2167/2048),(568765989724281/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2167/2048),(264347563242053/500000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.tail (19919/19328) (682068132718887/500000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(19919/19328),(682068132718887/500000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (2263/2048) (29773287229573/50000000000000) (140298036178263/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1524 ⟨(2263/2048),(29773287229573/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2263/2048),(140298036178263/250000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.tail (2467/2612) (574183320592909/500000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(2467/2612),(574183320592909/500000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (2347/2048) (619006049164539/1000000000000000) (590872362750841/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1608 ⟨(2347/2048),(619006049164539/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2347/2048),(590872362750841/1000000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.tail (2467/2808) (503255130901013/500000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(2467/2808),(503255130901013/500000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (2461/2048) (325618799115027/500000000000000) (316603976181079/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1716 ⟨(2461/2048),(325618799115027/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2461/2048),(316603976181079/500000000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.tail (19797/20896) (144386364891981/125000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(19797/20896),(144386364891981/125000000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (1177/1024) (31048778154039/50000000000000) (593401591382131/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1608 ⟨(1177/1024),(31048778154039/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(1177/1024),(593401591382131/1000000000000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.tail (6599/7488) (505995700228847/500000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(6599/7488),(505995700228847/500000000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.lens (617/512) (326613942332353/500000000000000) (635890229242421/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1728 ⟨(617/512),(326613942332353/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(617/512),(635890229242421/1000000000000000)⟩ (by decide +kernel))
private def w120 := EndpointWitness.lens (95/64) (820978055826347/1000000000000000) (224230149945093/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2292 ⟨(95/64),(820978055826347/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(95/64),(224230149945093/250000000000000)⟩ (by decide +kernel))
private def w121 := EndpointWitness.lens (2585/2048) (343347824005661/500000000000000) (13645241920991/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1848 ⟨(2585/2048),(343347824005661/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2585/2048),(13645241920991/20000000000000)⟩ (by decide +kernel))
private def w122 := EndpointWitness.lens (3045/2048) (102811902378767/125000000000000) (899654486365273/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2304 ⟨(3045/2048),(102811902378767/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3045/2048),(899654486365273/1000000000000000)⟩ (by decide +kernel))
private def w123 := EndpointWitness.lens (2589/2048) (687846763968391/1000000000000000) (683901185516793/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1848 ⟨(2589/2048),(687846763968391/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2589/2048),(683901185516793/1000000000000000)⟩ (by decide +kernel))
private def w124 := EndpointWitness.lens (1477/1024) (198759034968233/250000000000000) (2128391215081/2500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2208 ⟨(1477/1024),(198759034968233/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(1477/1024),(2128391215081/2500000000000)⟩ (by decide +kernel))
private def w125 := EndpointWitness.lens (1361/1024) (726397078020691/1000000000000000) (740615456474011/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1980 ⟨(1361/1024),(726397078020691/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(1361/1024),(740615456474011/1000000000000000)⟩ (by decide +kernel))
private def w126 := EndpointWitness.lens (2873/2048) (385428628047927/500000000000000) (810801048228541/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2136 ⟨(2873/2048),(385428628047927/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2873/2048),(810801048228541/1000000000000000)⟩ (by decide +kernel))
private def w127 := EndpointWitness.lens (2795/2048) (149558963570773/200000000000000) (773717367085479/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2052 ⟨(2795/2048),(149558963570773/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2795/2048),(773717367085479/1000000000000000)⟩ (by decide +kernel))
private def w128 := EndpointWitness.lens (2877/2048) (386022843168597/500000000000000) (32510133973031/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2136 ⟨(2877/2048),(386022843168597/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2877/2048),(32510133973031/40000000000000)⟩ (by decide +kernel))
private def w129 := EndpointWitness.lens (1363/1024) (363782521888057/500000000000000) (742391227222979/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1980 ⟨(1363/1024),(363782521888057/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(1363/1024),(742391227222979/1000000000000000)⟩ (by decide +kernel))
private def w130 := EndpointWitness.lens (3049/2048) (205927417557901/250000000000000) (3522845933299/3906250000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2304 ⟨(3049/2048),(205927417557901/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3049/2048),(3522845933299/3906250000000)⟩ (by decide +kernel))
private def w131 := EndpointWitness.lens (81/64) (5509683276153/8000000000000) (171283234323871/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1848 ⟨(81/64),(5509683276153/8000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(81/64),(171283234323871/250000000000000)⟩ (by decide +kernel))
private def w132 := EndpointWitness.lens (3053/2048) (412462381961389/500000000000000) (904048852963247/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2304 ⟨(3053/2048),(412462381961389/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3053/2048),(904048852963247/1000000000000000)⟩ (by decide +kernel))
private def w133 := EndpointWitness.lens (649/512) (689862349376879/1000000000000000) (686778531981943/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1860 ⟨(649/512),(689862349376879/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(649/512),(686778531981943/1000000000000000)⟩ (by decide +kernel))
private def w134 := EndpointWitness.lens (2881/2048) (773234687639893/1000000000000000) (407355372938153/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2136 ⟨(2881/2048),(773234687639893/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2881/2048),(407355372938153/500000000000000)⟩ (by decide +kernel))
private def w135 := EndpointWitness.lens (2729/2048) (91055169551387/125000000000000) (371862939632371/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1992 ⟨(2729/2048),(91055169551387/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2729/2048),(371862939632371/500000000000000)⟩ (by decide +kernel))
private def w136 := EndpointWitness.lens (2885/2048) (30976970462343/40000000000000) (816673261102619/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2148 ⟨(2885/2048),(30976970462343/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2885/2048),(816673261102619/1000000000000000)⟩ (by decide +kernel))
private def w137 := EndpointWitness.lens (2733/2048) (91201278182951/125000000000000) (4659432473893/6250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1992 ⟨(2733/2048),(91201278182951/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2733/2048),(4659432473893/6250000000000)⟩ (by decide +kernel))
private def w138 := EndpointWitness.tail (9929/10448) (580927285597721/500000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(9929/10448),(580927285597721/500000000000000)⟩ (by decide +kernel))
private def w139 := EndpointWitness.lens (2361/2048) (311473153543217/500000000000000) (595939707154991/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1620 ⟨(2361/2048),(311473153543217/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2361/2048),(595939707154991/1000000000000000)⟩ (by decide +kernel))
private def w140 := EndpointWitness.tail (9929/11232) (1017502387672391/1000000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(9929/11232),(1017502387672391/1000000000000000)⟩ (by decide +kernel))
private def w141 := EndpointWitness.lens (2475/2048) (655219499210917/1000000000000000) (5108660063099/8000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1728 ⟨(2475/2048),(655219499210917/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2475/2048),(5108660063099/8000000000000)⟩ (by decide +kernel))
private def w142 := EndpointWitness.tail (19919/20896) (233731565584057/200000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(19919/20896),(233731565584057/200000000000000)⟩ (by decide +kernel))
private def w143 := EndpointWitness.lens (37/32) (624918287000699/1000000000000000) (149621693567099/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1632 ⟨(37/32),(624918287000699/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(37/32),(149621693567099/250000000000000)⟩ (by decide +kernel))
private def w144 := EndpointWitness.tail (19919/22464) (1023043385991991/1000000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(19919/22464),(1023043385991991/1000000000000000)⟩ (by decide +kernel))
private def w145 := EndpointWitness.lens (1241/1024) (328606224061337/500000000000000) (64128486181993/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1740 ⟨(1241/1024),(328606224061337/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1241/1024),(64128486181993/100000000000000)⟩ (by decide +kernel))
private def w146 := EndpointWitness.lens (3057/2048) (165228100376831/200000000000000) (453127699048921/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2316 ⟨(3057/2048),(165228100376831/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3057/2048),(453127699048921/500000000000000)⟩ (by decide +kernel))
private def w147 := EndpointWitness.lens (325/256) (27640590470973/40000000000000) (688427865852007/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1860 ⟨(325/256),(27640590470973/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(325/256),(688427865852007/1000000000000000)⟩ (by decide +kernel))
private def w148 := EndpointWitness.lens (2889/2048) (387807204826311/500000000000000) (818640918355429/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2148 ⟨(2889/2048),(387807204826311/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2889/2048),(818640918355429/1000000000000000)⟩ (by decide +kernel))
private def w149 := EndpointWitness.lens (2737/2048) (365389806300079/500000000000000) (373648425203761/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1992 ⟨(2737/2048),(365389806300079/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2737/2048),(373648425203761/500000000000000)⟩ (by decide +kernel))
private def w150 := EndpointWitness.lens (2893/2048) (388402566743093/500000000000000) (820613741114559/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2148 ⟨(2893/2048),(388402566743093/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2893/2048),(820613741114559/1000000000000000)⟩ (by decide +kernel))
private def w151 := EndpointWitness.lens (2741/2048) (731949519217961/1000000000000000) (749088862151593/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2004 ⟨(2741/2048),(731949519217961/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2741/2048),(749088862151593/1000000000000000)⟩ (by decide +kernel))
private def w152 := EndpointWitness.lens (3065/2048) (828573917768649/1000000000000000) (71147450077/78125000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2316 ⟨(3065/2048),(828573917768649/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3065/2048),(71147450077/78125000000)⟩ (by decide +kernel))
private def w153 := EndpointWitness.lens (2607/2048) (346516312169073/500000000000000) (172830811455913/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1860 ⟨(2607/2048),(346516312169073/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2607/2048),(172830811455913/250000000000000)⟩ (by decide +kernel))
private def w154 := EndpointWitness.lens (2897/2048) (777996434628219/1000000000000000) (164518350597963/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2148 ⟨(2897/2048),(777996434628219/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2897/2048),(164518350597963/200000000000000)⟩ (by decide +kernel))
private def w155 := EndpointWitness.lens (2745/2048) (733119946718269/1000000000000000) (375442625144497/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2004 ⟨(2745/2048),(733119946718269/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2745/2048),(375442625144497/500000000000000)⟩ (by decide +kernel))
private def w156 := EndpointWitness.tail (4995/3656) (106776796118083/40000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(4995/3656),(106776796118083/40000000000000)⟩ (by decide +kernel))
private def w157 := EndpointWitness.lens (2003/2048) (130904563821279/250000000000000) (119077510051721/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(2003/2048),(130904563821279/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2003/2048),(119077510051721/250000000000000)⟩ (by decide +kernel))
private def w158 := EndpointWitness.tail (4995/4048) (2048795439468869/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(4995/4048),(2048795439468869/1000000000000000)⟩ (by decide +kernel))
private def w159 := EndpointWitness.lens (2085/2048) (273060930231861/500000000000000) (100407565583291/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1344 ⟨(2085/2048),(273060930231861/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2085/2048),(100407565583291/200000000000000)⟩ (by decide +kernel))
private def w160 := EndpointWitness.tail (20041/14624) (2691782557039537/1000000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(20041/14624),(2691782557039537/1000000000000000)⟩ (by decide +kernel))
private def w161 := EndpointWitness.lens (2009/2048) (26263013386627/50000000000000) (478162668350541/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(2009/2048),(26263013386627/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2009/2048),(478162668350541/1000000000000000)⟩ (by decide +kernel))
private def w162 := EndpointWitness.tail (20041/16192) (2064290564176869/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(20041/16192),(2064290564176869/1000000000000000)⟩ (by decide +kernel))
private def w163 := EndpointWitness.lens (2091/2048) (1069870871257/1953125000000) (503955918688109/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1344 ⟨(2091/2048),(1069870871257/1953125000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2091/2048),(503955918688109/1000000000000000)⟩ (by decide +kernel))
private def w164 := EndpointWitness.tail (9/8) (411919347757599/250000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(9/8),(411919347757599/250000000000000)⟩ (by decide +kernel))
private def w165 := EndpointWitness.lens (1087/1024) (71338224435703/125000000000000) (33188520142079/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1428 ⟨(1087/1024),(71338224435703/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(1087/1024),(33188520142079/62500000000000)⟩ (by decide +kernel))
private def w166 := EndpointWitness.tail (4995/4832) (171596755438459/125000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(4995/4832),(171596755438459/125000000000000)⟩ (by decide +kernel))
private def w167 := EndpointWitness.lens (1135/1024) (119484188479649/200000000000000) (563619550359873/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1524 ⟨(1135/1024),(119484188479649/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1135/1024),(563619550359873/1000000000000000)⟩ (by decide +kernel))
private def w168 := EndpointWitness.tail (20041/17760) (1659034860295139/1000000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(20041/17760),(1659034860295139/1000000000000000)⟩ (by decide +kernel))
private def w169 := EndpointWitness.lens (545/512) (572369352345263/1000000000000000) (266505903796377/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1440 ⟨(545/512),(572369352345263/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(545/512),(266505903796377/500000000000000)⟩ (by decide +kernel))
private def w170 := EndpointWitness.tail (20041/19328) (690733258207029/500000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(20041/19328),(690733258207029/500000000000000)⟩ (by decide +kernel))
private def w171 := EndpointWitness.lens (569/512) (18721804719013/31250000000000) (282853336533601/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1536 ⟨(569/512),(18721804719013/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(569/512),(282853336533601/500000000000000)⟩ (by decide +kernel))
private def w172 := EndpointWitness.tail (10051/7312) (2714332550817277/1000000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(10051/7312),(2714332550817277/1000000000000000)⟩ (by decide +kernel))
private def w173 := EndpointWitness.lens (2015/2048) (526902993564033/1000000000000000) (240009953624401/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(2015/2048),(526902993564033/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2015/2048),(240009953624401/500000000000000)⟩ (by decide +kernel))
private def w174 := EndpointWitness.tail (437/352) (2079902879154377/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(437/352),(2079902879154377/1000000000000000)⟩ (by decide +kernel))
private def w175 := EndpointWitness.lens (2097/2048) (274713333518711/500000000000000) (3952179788837/7812500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1356 ⟨(2097/2048),(274713333518711/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2097/2048),(3952179788837/7812500000000)⟩ (by decide +kernel))
private def w176 := EndpointWitness.tail (20163/14624) (2737071453694691/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(20163/14624),(2737071453694691/1000000000000000)⟩ (by decide +kernel))
private def w177 := EndpointWitness.lens (2021/2048) (528546435787197/1000000000000000) (481881784506857/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(2021/2048),(528546435787197/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2021/2048),(481881784506857/1000000000000000)⟩ (by decide +kernel))
private def w178 := EndpointWitness.tail (1833/1472) (2095633270716251/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(1833/1472),(2095633270716251/1000000000000000)⟩ (by decide +kernel))
private def w179 := EndpointWitness.lens (2103/2048) (551080206468433/1000000000000000) (2031228563469/4000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1356 ⟨(2103/2048),(551080206468433/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2103/2048),(2031228563469/4000000000000)⟩ (by decide +kernel))
private def w180 := EndpointWitness.tail (10051/8880) (1670470616795481/1000000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(10051/8880),(1670470616795481/1000000000000000)⟩ (by decide +kernel))
private def w181 := EndpointWitness.lens (1093/1024) (287016856127767/500000000000000) (535012763608417/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1440 ⟨(1093/1024),(287016856127767/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(1093/1024),(535012763608417/1000000000000000)⟩ (by decide +kernel))
private def w182 := EndpointWitness.tail (10051/9664) (1390214030487331/1000000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(10051/9664),(1390214030487331/1000000000000000)⟩ (by decide +kernel))
private def w183 := EndpointWitness.lens (2283/2048) (300527555757399/500000000000000) (4438666186803/7812500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1536 ⟨(2283/2048),(300527555757399/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2283/2048),(4438666186803/7812500000000)⟩ (by decide +kernel))
private def w184 := EndpointWitness.tail (6721/5920) (210248150020839/125000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(6721/5920),(210248150020839/125000000000000)⟩ (by decide +kernel))
private def w185 := EndpointWitness.lens (137/128) (575698878520187/1000000000000000) (107403844696051/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1452 ⟨(137/128),(575698878520187/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(137/128),(107403844696051/200000000000000)⟩ (by decide +kernel))
private def w186 := EndpointWitness.tail (20163/19328) (699508467125437/500000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(20163/19328),(699508467125437/500000000000000)⟩ (by decide +kernel))
private def w187 := EndpointWitness.lens (2289/2048) (18835430689227/31250000000000) (570249503759197/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1548 ⟨(2289/2048),(18835430689227/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2289/2048),(570249503759197/1000000000000000)⟩ (by decide +kernel))
private def w188 := EndpointWitness.tail (4995/5224) (1175500921216081/1000000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(4995/5224),(1175500921216081/1000000000000000)⟩ (by decide +kernel))
private def w189 := EndpointWitness.lens (1187/1024) (78326192951311/125000000000000) (300338574118607/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1632 ⟨(1187/1024),(78326192951311/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1187/1024),(300338574118607/500000000000000)⟩ (by decide +kernel))
private def w190 := EndpointWitness.tail (185/208) (128576819855943/125000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(185/208),(128576819855943/125000000000000)⟩ (by decide +kernel))
private def w191 := EndpointWitness.lens (2489/2048) (82400842210301/125000000000000) (64399736518967/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1752 ⟨(2489/2048),(82400842210301/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2489/2048),(64399736518967/100000000000000)⟩ (by decide +kernel))
private def w192 := EndpointWitness.tail (20041/20896) (591192042173233/500000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(20041/20896),(591192042173233/500000000000000)⟩ (by decide +kernel))
private def w193 := EndpointWitness.lens (2381/2048) (628583834308453/1000000000000000) (301620505698317/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1644 ⟨(2381/2048),(628583834308453/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2381/2048),(301620505698317/500000000000000)⟩ (by decide +kernel))
private def w194 := EndpointWitness.tail (20041/22464) (103421607056009/100000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(20041/22464),(103421607056009/100000000000000)⟩ (by decide +kernel))
private def w195 := EndpointWitness.lens (39/32) (66120237420121/100000000000000) (161680023194897/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1752 ⟨(39/32),(66120237420121/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(39/32),(161680023194897/250000000000000)⟩ (by decide +kernel))
private def w196 := EndpointWitness.lens (1537/1024) (166262923497629/200000000000000) (1831407298743/2000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2328 ⟨(1537/1024),(166262923497629/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1537/1024),(1831407298743/2000000000000)⟩ (by decide +kernel))
private def w197 := EndpointWitness.lens (1307/1024) (69505194477177/100000000000000) (694230212766557/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1872 ⟨(1307/1024),(69505194477177/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(1307/1024),(694230212766557/1000000000000000)⟩ (by decide +kernel))
private def w198 := EndpointWitness.lens (2905/2048) (195095193784403/250000000000000) (413281719591577/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2160 ⟨(2905/2048),(195095193784403/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2905/2048),(413281719591577/500000000000000)⟩ (by decide +kernel))
private def w199 := EndpointWitness.lens (43/32) (183792363111631/250000000000000) (754039518441253/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2016 ⟨(43/32),(183792363111631/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(43/32),(754039518441253/1000000000000000)⟩ (by decide +kernel))
private def w200 := EndpointWitness.lens (1541/1024) (166750714533191/200000000000000) (920189801903853/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2340 ⟨(1541/1024),(166750714533191/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1541/1024),(920189801903853/1000000000000000)⟩ (by decide +kernel))
private def w201 := EndpointWitness.lens (1311/1024) (13947230670047/20000000000000) (697566760889123/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1884 ⟨(1311/1024),(13947230670047/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(1311/1024),(697566760889123/1000000000000000)⟩ (by decide +kernel))
private def w202 := EndpointWitness.lens (2913/2048) (156553488765839/200000000000000) (166111233689471/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2172 ⟨(2913/2048),(156553488765839/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2913/2048),(166111233689471/200000000000000)⟩ (by decide +kernel))
private def w203 := EndpointWitness.lens (345/256) (737513712991087/1000000000000000) (757661014324431/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2016 ⟨(345/256),(737513712991087/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(345/256),(757661014324431/1000000000000000)⟩ (by decide +kernel))
private def w204 := EndpointWitness.tail (10051/10448) (1189307551940951/1000000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(10051/10448),(1189307551940951/1000000000000000)⟩ (by decide +kernel))
private def w205 := EndpointWitness.lens (597/512) (315279688840457/500000000000000) (605814012248861/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1644 ⟨(597/512),(315279688840457/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(597/512),(605814012248861/1000000000000000)⟩ (by decide +kernel))
private def w206 := EndpointWitness.tail (10051/11232) (519924043172757/500000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(10051/11232),(519924043172757/500000000000000)⟩ (by decide +kernel))
private def w207 := EndpointWitness.lens (2503/2048) (663199364019043/1000000000000000) (649453120012913/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1764 ⟨(2503/2048),(663199364019043/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2503/2048),(649453120012913/1000000000000000)⟩ (by decide +kernel))
private def w208 := EndpointWitness.tail (20163/20896) (598135780001463/500000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(20163/20896),(598135780001463/500000000000000)⟩ (by decide +kernel))
private def w209 := EndpointWitness.lens (2395/2048) (9883377806959/15625000000000) (24335848682359/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1656 ⟨(2395/2048),(9883377806959/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2395/2048),(24335848682359/40000000000000)⟩ (by decide +kernel))
private def w210 := EndpointWitness.tail (517/576) (261377693079853/250000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(517/576),(261377693079853/250000000000000)⟩ (by decide +kernel))
private def w211 := EndpointWitness.lens (1255/1024) (332598856752481/500000000000000) (652196522960019/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1764 ⟨(1255/1024),(332598856752481/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1255/1024),(652196522960019/1000000000000000)⟩ (by decide +kernel))
private def w212 := EndpointWitness.lens (1545/1024) (836195157268499/1000000000000000) (462350919428153/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2340 ⟨(1545/1024),(836195157268499/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1545/1024),(462350919428153/500000000000000)⟩ (by decide +kernel))
private def w213 := EndpointWitness.lens (2629/2048) (699384001087941/1000000000000000) (14009977042351/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1884 ⟨(2629/2048),(699384001087941/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2629/2048),(14009977042351/20000000000000)⟩ (by decide +kernel))
private def w214 := EndpointWitness.lens (2921/2048) (49072278339347/62500000000000) (33382805377257/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2172 ⟨(2921/2048),(49072278339347/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2921/2048),(33382805377257/40000000000000)⟩ (by decide +kernel))
private def w215 := EndpointWitness.lens (173/128) (369930041958131/500000000000000) (15226007738551/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2028 ⟨(173/128),(369930041958131/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(173/128),(15226007738551/20000000000000)⟩ (by decide +kernel))
private def w216 := EndpointWitness.lens (3099/2048) (6554258603023/7812500000000) (232452282751927/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2352 ⟨(3099/2048),(6554258603023/7812500000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3099/2048),(232452282751927/250000000000000)⟩ (by decide +kernel))
private def w217 := EndpointWitness.lens (659/512) (701407948217583/1000000000000000) (14068856148121/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1896 ⟨(659/512),(701407948217583/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(659/512),(14068856148121/20000000000000)⟩ (by decide +kernel))
private def w218 := EndpointWitness.lens (2929/2048) (787547816744183/1000000000000000) (419302766475411/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2184 ⟨(2929/2048),(787547816744183/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2929/2048),(419302766475411/500000000000000)⟩ (by decide +kernel))
private def w219 := EndpointWitness.lens (2775/2048) (370957449309787/500000000000000) (764499627439743/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2028 ⟨(2775/2048),(370957449309787/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2775/2048),(764499627439743/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitM (.leaf (w4, w5)) (.leaf (w6, w7)))) (.splitT (.splitM (.splitT (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))) (.splitM (.leaf (w12, w13)) (.leaf (w14, w15)))) (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23))))) (.splitM (.splitT (.splitM (.leaf (w24, w25)) (.leaf (w26, w27))) (.splitM (.leaf (w28, w29)) (.leaf (w30, w31)))) (.splitT (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))) (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))))))) (.splitM (.splitT (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitM (.leaf (w44, w45)) (.leaf (w46, w47)))) (.splitT (.splitM (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitM (.leaf (w52, w53)) (.leaf (w54, w55)))) (.splitT (.splitM (.leaf (w56, w57)) (.leaf (w58, w59))) (.splitM (.leaf (w60, w61)) (.leaf (w62, w63))))) (.splitM (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71)))) (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79)))))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87)))) (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95))))) (.splitM (.splitT (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))) (.splitM (.leaf (w100, w101)) (.leaf (w102, w103)))) (.splitT (.splitM (.leaf (w104, w105)) (.leaf (w106, w107))) (.splitM (.leaf (w108, w109)) (.leaf (w110, w111)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w112, w113)) (.leaf (w114, w115))) (.splitM (.leaf (w116, w117)) (.leaf (w118, w119)))) (.splitT (.splitM (.splitT (.leaf (w120, w121)) (.leaf (w122, w123))) (.splitT (.splitM (.leaf (w124, w125)) (.leaf (w126, w127))) (.leaf (w128, w129)))) (.splitM (.splitT (.leaf (w130, w131)) (.leaf (w132, w133))) (.splitT (.leaf (w134, w135)) (.leaf (w136, w137)))))) (.splitM (.splitT (.splitM (.leaf (w138, w139)) (.leaf (w140, w141))) (.splitM (.leaf (w142, w143)) (.leaf (w144, w145)))) (.splitT (.splitM (.leaf (w146, w147)) (.splitT (.leaf (w148, w149)) (.leaf (w150, w151)))) (.splitM (.leaf (w152, w153)) (.leaf (w154, w155))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w156, w157)) (.leaf (w158, w159))) (.splitM (.leaf (w160, w161)) (.leaf (w162, w163)))) (.splitT (.splitM (.leaf (w164, w165)) (.leaf (w166, w167))) (.splitM (.leaf (w168, w169)) (.leaf (w170, w171))))) (.splitM (.splitT (.splitM (.leaf (w172, w173)) (.leaf (w174, w175))) (.splitM (.leaf (w176, w177)) (.leaf (w178, w179)))) (.splitT (.splitM (.leaf (w180, w181)) (.leaf (w182, w183))) (.splitM (.leaf (w184, w185)) (.leaf (w186, w187)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w188, w189)) (.leaf (w190, w191))) (.splitM (.leaf (w192, w193)) (.leaf (w194, w195)))) (.splitT (.splitM (.leaf (w196, w197)) (.leaf (w198, w199))) (.splitM (.leaf (w200, w201)) (.leaf (w202, w203))))) (.splitM (.splitT (.splitM (.leaf (w204, w205)) (.leaf (w206, w207))) (.splitM (.leaf (w208, w209)) (.leaf (w210, w211)))) (.splitT (.splitM (.leaf (w212, w213)) (.leaf (w214, w215))) (.splitM (.leaf (w216, w217)) (.leaf (w218, w219))))))))

private theorem verified_witnesses : tree_Lemma22Part0249.checkWitness ⟨(2467/6400),(79/200),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0249 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0249.AllLeaves (TimeAreaData Y) ⟨(2467/6400),(79/200),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0249 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0249
