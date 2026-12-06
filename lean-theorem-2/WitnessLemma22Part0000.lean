import WitnessEndpoint
import Lemma22Part0000
import DenseClockReplay0000
import DenseClockReplay0012
import DenseClockReplay0024
import DenseClockReplay0036
import DenseClockReplay0048
import DenseClockReplay0060
import DenseClockReplay0084
import DenseClockReplay0096
import DenseClockReplay0120
import DenseClockReplay0144
import DenseClockReplay0180
import DenseClockReplay0204
import DenseClockReplay0240
import DenseClockReplay0300
import DenseClockReplay0348
import DenseClockReplay0396
import DenseClockReplay0444
import DenseClockReplay0480
import DenseClockReplay0528
import DenseClockReplay0696
import DenseClockReplay0768
import DenseClockReplay0840
import DenseClockReplay0912
import DenseClockReplay0972
import DenseClockReplay1044
import DenseClockReplay1116
import DenseClockReplay2064
import DenseClockReplay2184
import DenseClockReplay2304
import DenseClockReplay2412
import LensAreaReplay0321
import LensAreaReplay0385
import LensAreaReplay0449
import LensAreaReplay0513
import LensAreaReplay0577
import LensAreaReplay0641
import LensAreaReplay0705
import LensAreaReplay0769
import LensAreaReplay0833
import LensAreaReplay0897
import LensAreaReplay1025
import LensAreaReplay1089
import LensAreaReplay1153
import LensAreaReplay1217
import LensAreaReplay1409
import LensAreaReplay1473
import LensAreaReplay1537
import LensAreaReplay1601
import LensAreaReplay1665
import LensAreaReplay1729
import LensAreaReplay1793
import LensAreaReplay2753
import LensAreaReplay2881
import LensAreaReplay3009
import LensAreaReplay3137
import TailReplay0192
import TailReplay0448

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.lens (1437/2048) (92881287004113/250000000000000) (31881317139531/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(1437/2048),(92881287004113/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1437/2048),(31881317139531/100000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (187/1024) (4784457731427/50000000000000) (97314275419/1250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0000 ⟨(187/1024),(4784457731427/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0321 ⟨(187/1024),(97314275419/1250000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.lens (739/2048) (94743062346013/500000000000000) (77927111819887/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0084 ⟨(739/2048),(94743062346013/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(739/2048),(77927111819887/500000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (31/128) (126974951784179/1000000000000000) (809361098647/7812500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0000 ⟨(31/128),(126974951784179/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0449 ⟨(31/128),(809361098647/7812500000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.lens (1403/1024) (375517259189989/500000000000000) (778836471926337/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2064 ⟨(1403/1024),(375517259189989/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(1403/1024),(778836471926337/1000000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (49/256) (100301865623059/1000000000000000) (81634244788277/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0000 ⟨(49/256),(100301865623059/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0385 ⟨(49/256),(81634244788277/1000000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.lens (1507/2048) (195035041470633/500000000000000) (336725662910303/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(1507/2048),(195035041470633/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1507/2048),(336725662910303/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (7/32) (57329693886463/500000000000000) (46718399828157/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0000 ⟨(7/32),(57329693886463/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0385 ⟨(7/32),(46718399828157/500000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.lens (2927/2048) (786949754551523/1000000000000000) (837594663229837/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2184 ⟨(2927/2048),(786949754551523/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2927/2048),(837594663229837/1000000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (411/2048) (3286623969567/31250000000000) (10704096678261/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0000 ⟨(411/2048),(3286623969567/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0385 ⟨(411/2048),(10704096678261/125000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.lens (789/1024) (204474078190603/500000000000000) (355282528218199/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(789/1024),(204474078190603/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(789/1024),(355282528218199/1000000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (469/2048) (240092701527/2000000000000) (12234626038043/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0000 ⟨(469/2048),(240092701527/2000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0449 ⟨(469/2048),(12234626038043/125000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.lens (1025/2048) (263535077936507/1000000000000000) (219770738389743/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(1025/2048),(263535077936507/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1025/2048),(219770738389743/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (521/2048) (133392969282273/1000000000000000) (108908726574213/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0012 ⟨(521/2048),(133392969282273/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0513 ⟨(521/2048),(108908726574213/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.lens (97/256) (199033108179417/1000000000000000) (163955560461923/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(97/256),(199033108179417/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(97/256),(163955560461923/1000000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (39/128) (159864912779991/1000000000000000) (130935516887251/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0024 ⟨(39/128),(159864912779991/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(39/128),(130935516887251/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.lens (1073/2048) (276027117614241/1000000000000000) (57707651259987/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0348 ⟨(1073/2048),(276027117614241/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1073/2048),(57707651259987/250000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (273/1024) (34953416555223/250000000000000) (57116253888661/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0012 ⟨(273/1024),(34953416555223/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0513 ⟨(273/1024),(57116253888661/500000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.lens (813/2048) (41717793452807/200000000000000) (172101881674117/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(813/2048),(41717793452807/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(813/2048),(172101881674117/1000000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (653/2048) (8366382829237/50000000000000) (137184483978819/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0036 ⟨(653/2048),(8366382829237/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(653/2048),(137184483978819/1000000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.lens (3047/2048) (823102364430711/1000000000000000) (450375373402147/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2304 ⟨(3047/2048),(823102364430711/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3047/2048),(450375373402147/500000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (215/1024) (110043283604903/1000000000000000) (44818640267257/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0000 ⟨(215/1024),(110043283604903/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0385 ⟨(215/1024),(44818640267257/500000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.lens (103/128) (42763147295961/100000000000000) (74797884601071/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(103/128),(42763147295961/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(103/128),(74797884601071/200000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (491/2048) (125691658234357/1000000000000000) (102537653089859/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0000 ⟨(491/2048),(125691658234357/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0449 ⟨(491/2048),(102537653089859/1000000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.lens (791/512) (107363388534033/125000000000000) (241927675288197/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2412 ⟨(791/512),(107363388534033/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(791/512),(241927675288197/250000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (449/2048) (57457936231267/500000000000000) (46824026944293/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0000 ⟨(449/2048),(57457936231267/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0449 ⟨(449/2048),(46824026944293/500000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.lens (1717/2048) (223060435371051/500000000000000) (392858027576627/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(1717/2048),(223060435371051/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1717/2048),(392858027576627/1000000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (1/4) (65541090595229/500000000000000) (106995450424703/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0012 ⟨(1/4),(65541090595229/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0449 ⟨(1/4),(106995450424703/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.lens (561/1024) (11552050855001/40000000000000) (121117995630881/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0396 ⟨(561/1024),(11552050855001/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(561/1024),(121117995630881/500000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (571/2048) (36559293650323/250000000000000) (119570243685141/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0012 ⟨(571/2048),(36559293650323/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0513 ⟨(571/2048),(119570243685141/1000000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.lens (849/2048) (3404617272761/15625000000000) (45018388284207/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(849/2048),(3404617272761/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(849/2048),(45018388284207/250000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (683/2048) (35010505639881/200000000000000) (71836463997211/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0048 ⟨(683/2048),(35010505639881/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(683/2048),(71836463997211/500000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.lens (585/1024) (75334305309293/250000000000000) (31690989044643/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0444 ⟨(585/1024),(75334305309293/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(585/1024),(31690989044643/125000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (149/512) (4770738341069/31250000000000) (12492261988377/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0024 ⟨(149/512),(4770738341069/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(149/512),(12492261988377/100000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.lens (443/1024) (227470194603167/1000000000000000) (188315900685349/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0180 ⟨(443/1024),(227470194603167/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(443/1024),(188315900685349/1000000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (713/2048) (182782503415627/1000000000000000) (30037399646037/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0060 ⟨(713/2048),(182782503415627/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(713/2048),(30037399646037/200000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (759/848) (1040249922185173/1000000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(759/848),(1040249922185173/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (117/512) (119789790829107/1000000000000000) (1953307656713/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0000 ⟨(117/512),(119789790829107/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0449 ⟨(117/512),(1953307656713/20000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.lens (1787/2048) (18598251886853/40000000000000) (206233325040543/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(1787/2048),(18598251886853/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1787/2048),(206233325040543/500000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (533/2048) (34118640325687/250000000000000) (111462443107313/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0012 ⟨(533/2048),(34118640325687/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0513 ⟨(533/2048),(111462443107313/1000000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (1579/1696) (1117836316221403/1000000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(1579/1696),(1117836316221403/1000000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (243/1024) (31102116387299/250000000000000) (5073879211921/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0000 ⟨(243/1024),(31102116387299/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0449 ⟨(243/1024),(5073879211921/50000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.lens (29/32) (483603669712051/1000000000000000) (432287897199461/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(29/32),(483603669712051/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(29/32),(432287897199461/1000000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (555/2048) (142125798451271/1000000000000000) (29038112363183/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0012 ⟨(555/2048),(142125798451271/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0513 ⟨(555/2048),(29038112363183/250000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.lens (609/1024) (313896512818031/1000000000000000) (264944589921901/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0480 ⟨(609/1024),(313896512818031/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(609/1024),(264944589921901/1000000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (621/2048) (9943322260249/62500000000000) (26058065683473/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0024 ⟨(621/2048),(9943322260249/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(621/2048),(26058065683473/200000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.lens (923/2048) (29631887942253/125000000000000) (39322140380589/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(923/2048),(29631887942253/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(923/2048),(39322140380589/200000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (371/1024) (19025988441307/100000000000000) (156509470902463/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0084 ⟨(371/1024),(19025988441307/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(371/1024),(156509470902463/1000000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.lens (1267/2048) (163371332019017/500000000000000) (276734934006291/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0528 ⟨(1267/2048),(163371332019017/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1267/2048),(276734934006291/1000000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (323/1024) (165525895892939/1000000000000000) (135674068114717/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0036 ⟨(323/1024),(165525895892939/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(323/1024),(135674068114717/1000000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.lens (15/32) (246650692167543/1000000000000000) (51240142784009/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(15/32),(246650692167543/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(15/32),(51240142784009/250000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (193/512) (198000581913563/1000000000000000) (16307761500899/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(193/512),(198000581913563/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(193/512),(16307761500899/100000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitT (.splitM (.splitT (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w0, w1))) (.splitT (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w2, w3)))) (.splitM (.splitT (.splitM (.leaf (w4, w5)) (.leaf (w6, w7))) (.splitM (.leaf (w8, w9)) (.leaf (w10, w11)))) (.splitT (.splitM (.leaf (w12, w13)) (.leaf (w14, w15))) (.splitM (.leaf (w16, w17)) (.leaf (w18, w19)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w20, w21)) (.leaf (w22, w23))) (.splitM (.leaf (w24, w25)) (.leaf (w26, w27)))) (.splitT (.splitM (.leaf (w28, w29)) (.leaf (w30, w31))) (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))))) (.splitM (.splitT (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))) (.splitM (.leaf (w40, w41)) (.leaf (w42, w43)))) (.splitT (.splitM (.leaf (w44, w45)) (.leaf (w46, w47))) (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))))))

private theorem verified_witnesses : tree_Lemma22Part0000.checkWitness ⟨(9/100),(41/320),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0000 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0000.AllLeaves (TimeAreaData Y) ⟨(9/100),(41/320),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0000 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0000
