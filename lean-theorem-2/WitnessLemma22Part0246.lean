import WitnessEndpoint
import Lemma22Part0246
import DenseClockReplay1164
import DenseClockReplay1176
import DenseClockReplay1188
import DenseClockReplay1248
import DenseClockReplay1260
import DenseClockReplay1332
import DenseClockReplay1344
import DenseClockReplay1356
import DenseClockReplay1428
import DenseClockReplay1440
import DenseClockReplay1524
import DenseClockReplay1536
import DenseClockReplay1548
import DenseClockReplay1572
import DenseClockReplay1584
import DenseClockReplay1632
import DenseClockReplay1644
import DenseClockReplay1656
import DenseClockReplay1692
import DenseClockReplay1704
import DenseClockReplay1716
import DenseClockReplay1752
import DenseClockReplay1764
import DenseClockReplay1776
import DenseClockReplay1824
import DenseClockReplay1836
import DenseClockReplay1848
import DenseClockReplay1884
import DenseClockReplay1896
import DenseClockReplay1908
import DenseClockReplay1920
import DenseClockReplay1956
import DenseClockReplay1968
import DenseClockReplay1980
import DenseClockReplay1992
import DenseClockReplay2028
import DenseClockReplay2040
import DenseClockReplay2052
import DenseClockReplay2064
import DenseClockReplay2112
import DenseClockReplay2124
import DenseClockReplay2136
import DenseClockReplay2196
import DenseClockReplay2208
import DenseClockReplay2220
import DenseClockReplay2280
import DenseClockReplay2292
import DenseClockReplay2304
import DenseClockReplay2316
import DenseClockReplay2376
import DenseClockReplay2388
import DenseClockReplay2400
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
import LensAreaReplay3137
import TailReplay0000
import TailReplay0064
import TailReplay0256
import TailReplay0320
import TailReplay0384
import TailReplay0576
import TailReplay0768
import TailReplay0832
import TailReplay1280
import TailReplay1344
import TailReplay1664
import TailReplay1728
import TailReplay1984

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (4751/3656) (583966074542013/250000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(4751/3656),(583966074542013/250000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (1909/2048) (31124015685943/62500000000000) (223933434905319/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(1909/2048),(31124015685943/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1909/2048),(223933434905319/500000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (4751/4048) (1816113303929709/1000000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(4751/4048),(1816113303929709/1000000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (497/512) (259758162784953/500000000000000) (58962307785651/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(497/512),(259758162784953/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(497/512),(58962307785651/125000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (19065/14624) (1177716320775677/500000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(19065/14624),(1177716320775677/500000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (1915/2048) (19984618903887/40000000000000) (224825369379187/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(1915/2048),(19984618903887/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1915/2048),(224825369379187/500000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (19065/16192) (114365540250997/62500000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(19065/16192),(114365540250997/62500000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (997/1024) (521156567653309/1000000000000000) (473539683192031/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(997/1024),(521156567653309/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(997/1024),(473539683192031/1000000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (4751/4440) (738089316958577/500000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(4751/4440),(738089316958577/500000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (2073/2048) (542820062704611/1000000000000000) (498216537461767/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(2073/2048),(542820062704611/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2073/2048),(498216537461767/1000000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (4751/4832) (1240904022495103/1000000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(4751/4832),(1240904022495103/1000000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (2165/2048) (284105979358453/500000000000000) (528033279849399/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1428 ⟨(2165/2048),(284105979358453/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2165/2048),(528033279849399/1000000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (1271/1184) (92897122451861/62500000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(1271/1184),(92897122451861/62500000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (2079/2048) (272235293522473/500000000000000) (31257794421691/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(2079/2048),(272235293522473/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2079/2048),(31257794421691/62500000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (19065/19328) (1248761487928673/1000000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(19065/19328),(1248761487928673/1000000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (2171/2048) (569874317170457/1000000000000000) (265010310410957/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1428 ⟨(2171/2048),(569874317170457/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2171/2048),(265010310410957/500000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (9563/7312) (2375164915717393/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(9563/7312),(2375164915717393/1000000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1921/2048) (125311840421709/250000000000000) (5642985093839/12500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(1921/2048),(125311840421709/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1921/2048),(5642985093839/12500000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (9563/8096) (921843932523887/500000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(9563/8096),(921843932523887/500000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (125/128) (10455950312863/20000000000000) (475385446588389/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(125/128),(10455950312863/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(125/128),(475385446588389/1000000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (19187/14624) (1197531246985527/500000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(19187/14624),(1197531246985527/500000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (1927/2048) (100575984221893/200000000000000) (453231101130139/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(1927/2048),(100575984221893/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1927/2048),(453231101130139/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (19187/16192) (1857631752681059/1000000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(19187/16192),(1857631752681059/1000000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (1003/1024) (524439172523423/1000000000000000) (477235779652989/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(1003/1024),(524439172523423/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1003/1024),(477235779652989/1000000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (9563/8880) (1496599423238921/1000000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(9563/8880),(1496599423238921/1000000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (2085/2048) (273060930231861/500000000000000) (100407565583291/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1344 ⟨(2085/2048),(273060930231861/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2085/2048),(100407565583291/200000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (9563/9664) (78541794201291/62500000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(9563/9664),(78541794201291/62500000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (1089/1024) (22872589773081/40000000000000) (21293841583827/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1440 ⟨(1089/1024),(22872589773081/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(1089/1024),(21293841583827/40000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (19187/17760) (753457754705929/500000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(19187/17760),(753457754705929/500000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (523/512) (68506162129673/125000000000000) (504276086125339/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1356 ⟨(523/512),(68506162129673/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(523/512),(504276086125339/1000000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (19187/19328) (158078249426867/125000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(19187/19328),(158078249426867/125000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (2185/2048) (114751252605937/200000000000000) (534678889625149/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1440 ⟨(2185/2048),(114751252605937/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2185/2048),(534678889625149/1000000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (4751/5028) (71833449343029/62500000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(4751/5028),(71833449343029/62500000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (2265/2048) (596024254269983/1000000000000000) (35117803769983/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1524 ⟨(2265/2048),(596024254269983/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2265/2048),(35117803769983/62500000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (4751/5224) (133833046609711/125000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(4751/5224),(133833046609711/125000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (2319/2048) (611140178882247/1000000000000000) (290421526913319/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1572 ⟨(2319/2048),(611140178882247/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2319/2048),(290421526913319/500000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (38069/40224) (230565286462107/200000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(38069/40224),(230565286462107/200000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (2269/2048) (597141557401847/1000000000000000) (281636140065953/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1524 ⟨(2269/2048),(597141557401847/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2269/2048),(281636140065953/500000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (38069/41792) (1073794443103529/1000000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(38069/41792),(1073794443103529/1000000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (2323/2048) (306131344635053/500000000000000) (568620430653/976562500000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1584 ⟨(2323/2048),(306131344635053/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2323/2048),(568620430653/976562500000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (4751/5420) (1002506321405011/1000000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(4751/5420),(1002506321405011/1000000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (2375/2048) (78361438583499/125000000000000) (75130357181127/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1632 ⟨(2375/2048),(78361438583499/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2375/2048),(75130357181127/125000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.lens (3121/2048) (845681405795599/1000000000000000) (188487024112969/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2376 ⟨(3121/2048),(845681405795599/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3121/2048),(188487024112969/200000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (1217/1024) (643573106511333/1000000000000000) (311477195970127/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1692 ⟨(1217/1024),(643573106511333/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1217/1024),(311477195970127/500000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (38069/43360) (100533099842781/100000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(38069/43360),(100533099842781/100000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (2379/2048) (628019623686101/1000000000000000) (75313443691499/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1632 ⟨(2379/2048),(628019623686101/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2379/2048),(75313443691499/125000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.lens (1563/1024) (423607611230049/500000000000000) (189066616169777/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2376 ⟨(1563/1024),(423607611230049/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1563/1024),(189066616169777/200000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (1219/1024) (80588419951861/125000000000000) (624464277444621/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1692 ⟨(1219/1024),(80588419951861/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1219/1024),(624464277444621/1000000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (6355/6704) (1156328280199391/1000000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(6355/6704),(1156328280199391/1000000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (71/64) (23919191342389/40000000000000) (17634830947779/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1536 ⟨(71/64),(23919191342389/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(71/64),(17634830947779/31250000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (19065/20896) (1076933664039777/1000000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(19065/20896),(1076933664039777/1000000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (1163/1024) (613104830134789/1000000000000000) (116667473103523/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1584 ⟨(1163/1024),(613104830134789/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(1163/1024),(116667473103523/200000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (38191/40224) (1159840765369189/1000000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(38191/40224),(1159840765369189/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (569/512) (18721804719013/31250000000000) (282853336533601/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1536 ⟨(569/512),(18721804719013/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(569/512),(282853336533601/500000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (38191/41792) (1080082062438387/1000000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(38191/41792),(1080082062438387/1000000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (1165/1024) (61422802957289/100000000000000) (292383279839629/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1584 ⟨(1165/1024),(61422802957289/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(1165/1024),(292383279839629/500000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (3813/4336) (20163272686069/20000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(3813/4336),(20163272686069/20000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (1191/1024) (314432988979069/500000000000000) (120721604391349/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1644 ⟨(1191/1024),(314432988979069/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1191/1024),(120721604391349/200000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.lens (1565/1024) (424221519078617/500000000000000) (2369147805291/2500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2388 ⟨(1565/1024),(424221519078617/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1565/1024),(2369147805291/2500000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (2441/2048) (64555832829959/100000000000000) (78199846005787/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1704 ⟨(2441/2048),(64555832829959/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2441/2048),(78199846005787/125000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (38191/43360) (505502125728457/500000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(38191/43360),(505502125728457/500000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (1193/1024) (314997404274433/500000000000000) (302538966438493/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1644 ⟨(1193/1024),(314997404274433/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1193/1024),(302538966438493/500000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.lens (3135/2048) (849978763848947/1000000000000000) (475288159709853/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2388 ⟨(3135/2048),(849978763848947/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3135/2048),(475288159709853/500000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (2445/2048) (646693325938813/1000000000000000) (627114201400171/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1704 ⟨(2445/2048),(646693325938813/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2445/2048),(627114201400171/1000000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.lens (757/512) (8173409280603/10000000000000) (890398405210237/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2280 ⟨(757/512),(8173409280603/10000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(757/512),(890398405210237/1000000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (39/32) (66120237420121/100000000000000) (161680023194897/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1752 ⟨(39/32),(66120237420121/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(39/32),(161680023194897/250000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.lens (2939/2048) (24704385951111/31250000000000) (843680222472909/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2196 ⟨(2939/2048),(24704385951111/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2939/2048),(843680222472909/1000000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (2561/2048) (135959751764191/200000000000000) (672504616396729/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1824 ⟨(2561/2048),(135959751764191/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2561/2048),(672504616396729/1000000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.lens (379/256) (818552668410073/1000000000000000) (446283181463199/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2280 ⟨(379/256),(818552668410073/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(379/256),(446283181463199/500000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (625/512) (165585836280511/250000000000000) (324140278291067/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1764 ⟨(625/512),(165585836280511/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(625/512),(324140278291067/500000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.lens (23/16) (396019005937411/500000000000000) (84623036361711/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2196 ⟨(23/16),(396019005937411/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(23/16),(84623036361711/100000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (2565/2048) (680947079154073/1000000000000000) (337060883725049/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1824 ⟨(2565/2048),(680947079154073/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2565/2048),(337060883725049/500000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.lens (2855/2048) (765516345447787/1000000000000000) (20051953331149/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2112 ⟨(2855/2048),(765516345447787/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2855/2048),(20051953331149/25000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (2629/2048) (699384001087941/1000000000000000) (14009977042351/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1884 ⟨(2629/2048),(699384001087941/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2629/2048),(14009977042351/20000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.lens (347/256) (742208576637203/1000000000000000) (191239448823513/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2028 ⟨(347/256),(742208576637203/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(347/256),(191239448823513/250000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (2701/2048) (720273662869617/1000000000000000) (731362541839239/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1956 ⟨(2701/2048),(720273662869617/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2701/2048),(731362541839239/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.lens (715/512) (766998783004043/1000000000000000) (804490981869403/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2112 ⟨(715/512),(766998783004043/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(715/512),(804490981869403/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (2633/2048) (700540360690223/1000000000000000) (43886228362429/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1896 ⟨(2633/2048),(700540360690223/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2633/2048),(43886228362429/62500000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.lens (695/512) (371691811128293/500000000000000) (766793313053791/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2040 ⟨(695/512),(371691811128293/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(695/512),(766793313053791/1000000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (2705/2048) (360719472060341/500000000000000) (366558009793959/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1968 ⟨(2705/2048),(360719472060341/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2705/2048),(366558009793959/500000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.lens (3037/2048) (820068237003263/1000000000000000) (895284888075669/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2292 ⟨(3037/2048),(820068237003263/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3037/2048),(895284888075669/1000000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (2503/2048) (663199364019043/1000000000000000) (649453120012913/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1764 ⟨(2503/2048),(663199364019043/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2503/2048),(649453120012913/1000000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.lens (737/512) (793236813333817/1000000000000000) (848276663819773/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2208 ⟨(737/512),(793236813333817/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(737/512),(848276663819773/1000000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (321/256) (42613038941307/62500000000000) (168834250982769/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1824 ⟨(321/256),(42613038941307/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(321/256),(168834250982769/250000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.lens (3041/2048) (821281408543669/1000000000000000) (7011457858129/7812500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2292 ⟨(3041/2048),(821281408543669/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3041/2048),(7011457858129/7812500000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (2507/2048) (664341111111311/1000000000000000) (651019503438227/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1764 ⟨(2507/2048),(664341111111311/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2507/2048),(651019503438227/1000000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.lens (369/256) (397218107086429/500000000000000) (106291061429721/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2208 ⟨(369/256),(397218107086429/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(369/256),(106291061429721/125000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (643/512) (136591550828517/200000000000000) (338480247930069/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1836 ⟨(643/512),(136591550828517/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(643/512),(338480247930069/500000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.lens (179/128) (768185367975577/1000000000000000) (50401680099383/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2124 ⟨(179/128),(768185367975577/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(179/128),(50401680099383/62500000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (2637/2048) (701697204706657/1000000000000000) (351932173084081/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1896 ⟨(2637/2048),(701697204706657/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2637/2048),(351932173084081/500000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.lens (87/64) (9306990032949/12500000000000) (48039587510441/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2040 ⟨(87/64),(9306990032949/12500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(87/64),(48039587510441/62500000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (677/512) (722313238631513/1000000000000000) (734433887650189/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1968 ⟨(677/512),(722313238631513/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(677/512),(734433887650189/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.lens (717/512) (384686259494247/500000000000000) (101045975270787/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2124 ⟨(717/512),(384686259494247/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(717/512),(101045975270787/125000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (2641/2048) (702854534439183/1000000000000000) (22048529563583/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1896 ⟨(2641/2048),(702854534439183/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2641/2048),(22048529563583/31250000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.lens (697/512) (745735319221001/1000000000000000) (770478076996003/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2040 ⟨(697/512),(745735319221001/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(697/512),(770478076996003/1000000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (339/256) (180869852626841/250000000000000) (92024342439791/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1968 ⟨(339/256),(180869852626841/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(339/256),(92024342439791/125000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (9563/10448) (43329586605181/40000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(9563/10448),(43329586605181/40000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (2279/2048) (299968238294037/500000000000000) (113350498585477/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1536 ⟨(2279/2048),(299968238294037/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2279/2048),(113350498585477/200000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (38313/41792) (1086406499021793/1000000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(38313/41792),(1086406499021793/1000000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (1141/1024) (15019385423309/25000000000000) (141949956149387/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1536 ⟨(1141/1024),(15019385423309/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1141/1024),(141949956149387/250000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (9563/10840) (1013852872376371/1000000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(9563/10840),(1013852872376371/1000000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (1195/1024) (631124049555003/1000000000000000) (121310168592161/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1644 ⟨(1195/1024),(631124049555003/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1195/1024),(121310168592161/200000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.lens (3139/2048) (851208111580111/1000000000000000) (952917834534799/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2388 ⟨(3139/2048),(851208111580111/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3139/2048),(952917834534799/1000000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (2449/2048) (323914375300671/500000000000000) (157158205789413/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1704 ⟨(2449/2048),(323914375300671/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2449/2048),(157158205789413/250000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.tail (38313/43360) (254177379903339/250000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(38313/43360),(254177379903339/250000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (2393/2048) (631971250310277/1000000000000000) (607657501191177/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1656 ⟨(2393/2048),(631971250310277/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2393/2048),(607657501191177/1000000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.lens (393/256) (106593219794169/125000000000000) (191170896034689/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2400 ⟨(393/256),(106593219794169/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(393/256),(191170896034689/200000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (613/512) (648680600023159/1000000000000000) (157443472468841/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1716 ⟨(613/512),(648680600023159/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(613/512),(157443472468841/250000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.tail (19187/20896) (54479129555123/50000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(19187/20896),(54479129555123/50000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (1143/1024) (300947169446043/500000000000000) (113839725304619/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1548 ⟨(1143/1024),(300947169446043/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1143/1024),(113839725304619/200000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.tail (38435/41792) (273191992109423/250000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(38435/41792),(273191992109423/250000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (2289/2048) (18835430689227/31250000000000) (570249503759197/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1548 ⟨(2289/2048),(18835430689227/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2289/2048),(570249503759197/1000000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.tail (19187/21680) (50978710789147/50000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(19187/21680),(50978710789147/50000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (2397/2048) (39568825762981/62500000000000) (12182713794421/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1656 ⟨(2397/2048),(39568825762981/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2397/2048),(12182713794421/20000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.lens (787/512) (426988323899309/500000000000000) (119776454916061/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2400 ⟨(787/512),(426988323899309/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(787/512),(119776454916061/125000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (307/256) (649816774742193/1000000000000000) (15782453085659/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1716 ⟨(307/256),(649816774742193/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(307/256),(15782453085659/25000000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.tail (7687/8672) (12780587294549/12500000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(7687/8672),(12780587294549/12500000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (75/64) (316974477453177/500000000000000) (610246321131487/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1656 ⟨(75/64),(316974477453177/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(75/64),(610246321131487/1000000000000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.lens (197/128) (6841665804613/8000000000000) (30017993956937/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2400 ⟨(197/128),(6841665804613/8000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(197/128),(30017993956937/31250000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.lens (615/512) (325476689825217/500000000000000) (126565116432537/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1716 ⟨(615/512),(325476689825217/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(615/512),(126565116432537/200000000000000)⟩ (by decide +kernel))
private def w120 := EndpointWitness.lens (3045/2048) (102811902378767/125000000000000) (899654486365273/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2304 ⟨(3045/2048),(102811902378767/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3045/2048),(899654486365273/1000000000000000)⟩ (by decide +kernel))
private def w121 := EndpointWitness.lens (2511/2048) (332741651684489/500000000000000) (40786830570581/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1764 ⟨(2511/2048),(332741651684489/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2511/2048),(40786830570581/62500000000000)⟩ (by decide +kernel))
private def w122 := EndpointWitness.lens (739/512) (159127243206861/200000000000000) (852385872104787/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2208 ⟨(739/512),(159127243206861/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(739/512),(852385872104787/1000000000000000)⟩ (by decide +kernel))
private def w123 := EndpointWitness.lens (161/128) (684107350220407/1000000000000000) (339293816206381/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1836 ⟨(161/128),(684107350220407/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(161/128),(339293816206381/500000000000000)⟩ (by decide +kernel))
private def w124 := EndpointWitness.lens (3049/2048) (205927417557901/250000000000000) (3522845933299/3906250000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2304 ⟨(3049/2048),(205927417557901/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3049/2048),(3522845933299/3906250000000)⟩ (by decide +kernel))
private def w125 := EndpointWitness.lens (2515/2048) (666625941987869/1000000000000000) (81770311430733/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1776 ⟨(2515/2048),(666625941987869/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2515/2048),(81770311430733/125000000000000)⟩ (by decide +kernel))
private def w126 := EndpointWitness.lens (185/128) (398418410282839/500000000000000) (854448831599289/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2220 ⟨(185/128),(398418410282839/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(185/128),(854448831599289/1000000000000000)⟩ (by decide +kernel))
private def w127 := EndpointWitness.lens (645/512) (137051482508627/200000000000000) (340109214576027/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1836 ⟨(645/512),(137051482508627/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(645/512),(340109214576027/500000000000000)⟩ (by decide +kernel))
private def w128 := EndpointWitness.lens (359/256) (6164481900657/8000000000000) (405156883204783/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2124 ⟨(359/256),(6164481900657/8000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(359/256),(405156883204783/500000000000000)⟩ (by decide +kernel))
private def w129 := EndpointWitness.lens (661/512) (351861425637499/500000000000000) (70682197038983/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1908 ⟨(661/512),(351861425637499/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(661/512),(70682197038983/100000000000000)⟩ (by decide +kernel))
private def w130 := EndpointWitness.lens (349/256) (373455986730941/500000000000000) (772327364011843/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2052 ⟨(349/256),(373455986730941/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(349/256),(772327364011843/1000000000000000)⟩ (by decide +kernel))
private def w131 := EndpointWitness.lens (679/512) (724646093197367/1000000000000000) (368979915298011/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1980 ⟨(679/512),(724646093197367/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(679/512),(368979915298011/500000000000000)⟩ (by decide +kernel))
private def w132 := EndpointWitness.lens (719/512) (771748525300481/1000000000000000) (406132398628521/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2136 ⟨(719/512),(771748525300481/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(719/512),(406132398628521/500000000000000)⟩ (by decide +kernel))
private def w133 := EndpointWitness.lens (331/256) (704881034154353/1000000000000000) (708517449082517/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1908 ⟨(331/256),(704881034154353/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(331/256),(708517449082517/1000000000000000)⟩ (by decide +kernel))
private def w134 := EndpointWitness.lens (699/512) (149617833362577/200000000000000) (193545320448893/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2052 ⟨(699/512),(149617833362577/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(699/512),(193545320448893/250000000000000)⟩ (by decide +kernel))
private def w135 := EndpointWitness.lens (85/64) (362906644038923/500000000000000) (369864589748347/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1980 ⟨(85/64),(362906644038923/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(85/64),(369864589748347/500000000000000)⟩ (by decide +kernel))
private def w136 := EndpointWitness.lens (1527/1024) (103153579742889/125000000000000) (113074987755747/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2304 ⟨(1527/1024),(103153579742889/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(1527/1024),(113074987755747/125000000000000)⟩ (by decide +kernel))
private def w137 := EndpointWitness.lens (1259/1024) (667483214597729/1000000000000000) (81918080502733/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1776 ⟨(1259/1024),(667483214597729/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1259/1024),(81918080502733/125000000000000)⟩ (by decide +kernel))
private def w138 := EndpointWitness.lens (2965/2048) (798338426252771/1000000000000000) (428517707850739/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2220 ⟨(2965/2048),(798338426252771/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2965/2048),(428517707850739/500000000000000)⟩ (by decide +kernel))
private def w139 := EndpointWitness.lens (323/256) (171601985590727/250000000000000) (340926450859611/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1848 ⟨(323/256),(171601985590727/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(323/256),(340926450859611/500000000000000)⟩ (by decide +kernel))
private def w140 := EndpointWitness.lens (1529/1024) (33057781490037/40000000000000) (453404007301167/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2316 ⟨(1529/1024),(33057781490037/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(1529/1024),(453404007301167/500000000000000)⟩ (by decide +kernel))
private def w141 := EndpointWitness.lens (1261/1024) (668626637235697/1000000000000000) (656923860198811/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1776 ⟨(1261/1024),(668626637235697/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1261/1024),(656923860198811/1000000000000000)⟩ (by decide +kernel))
private def w142 := EndpointWitness.lens (2969/2048) (399770196421067/500000000000000) (429555511283507/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2220 ⟨(2969/2048),(399770196421067/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2969/2048),(429555511283507/500000000000000)⟩ (by decide +kernel))
private def w143 := EndpointWitness.lens (2587/2048) (343635573638913/500000000000000) (683081177860117/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1848 ⟨(2587/2048),(343635573638913/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2587/2048),(683081177860117/1000000000000000)⟩ (by decide +kernel))
private def w144 := EndpointWitness.lens (45/32) (386468691846139/500000000000000) (203555229443033/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2136 ⟨(45/32),(386468691846139/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(45/32),(203555229443033/250000000000000)⟩ (by decide +kernel))
private def w145 := EndpointWitness.lens (663/512) (706039706348811/1000000000000000) (710216881942737/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1908 ⟨(663/512),(706039706348811/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(663/512),(710216881942737/1000000000000000)⟩ (by decide +kernel))
private def w146 := EndpointWitness.lens (175/128) (749266900732629/1000000000000000) (776039851038693/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2052 ⟨(175/128),(749266900732629/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(175/128),(776039851038693/1000000000000000)⟩ (by decide +kernel))
private def w147 := EndpointWitness.lens (681/512) (726980996529063/1000000000000000) (370751402465681/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1980 ⟨(681/512),(726980996529063/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(681/512),(370751402465681/500000000000000)⟩ (by decide +kernel))
private def w148 := EndpointWitness.lens (721/512) (774126814310959/1000000000000000) (816182151145393/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2136 ⟨(721/512),(774126814310959/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(721/512),(816182151145393/1000000000000000)⟩ (by decide +kernel))
private def w149 := EndpointWitness.lens (83/64) (707198869173941/1000000000000000) (711920286104977/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1920 ⟨(83/64),(707198869173941/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(83/64),(711920286104977/1000000000000000)⟩ (by decide +kernel))
private def w150 := EndpointWitness.lens (701/512) (187611294171011/250000000000000) (15558061850879/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2064 ⟨(701/512),(187611294171011/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(701/512),(15558061850879/20000000000000)⟩ (by decide +kernel))
private def w151 := EndpointWitness.lens (341/256) (145629843987049/200000000000000) (743280725709271/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1992 ⟨(341/256),(145629843987049/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(341/256),(743280725709271/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitM (.leaf (w4, w5)) (.leaf (w6, w7)))) (.splitT (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))) (.splitM (.leaf (w12, w13)) (.leaf (w14, w15))))) (.splitM (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23)))) (.splitT (.splitM (.leaf (w24, w25)) (.leaf (w26, w27))) (.splitM (.leaf (w28, w29)) (.leaf (w30, w31)))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))) (.splitM (.leaf (w36, w37)) (.leaf (w38, w39)))) (.splitT (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitM (.leaf (w44, w45)) (.leaf (w46, w47))))) (.splitM (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitM (.leaf (w52, w53)) (.leaf (w54, w55)))) (.splitT (.splitM (.leaf (w56, w57)) (.leaf (w58, w59))) (.splitM (.leaf (w60, w61)) (.leaf (w62, w63)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71)))) (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79))))) (.splitM (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87)))) (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95))))))) (.splitM (.splitT (.splitM (.splitT (.leaf (w96, w97)) (.leaf (w98, w99))) (.splitT (.splitM (.leaf (w100, w101)) (.leaf (w102, w103))) (.splitM (.leaf (w104, w105)) (.leaf (w106, w107))))) (.splitM (.splitT (.leaf (w108, w109)) (.leaf (w110, w111))) (.splitT (.splitM (.leaf (w112, w113)) (.leaf (w114, w115))) (.splitM (.leaf (w116, w117)) (.leaf (w118, w119)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w120, w121)) (.leaf (w122, w123))) (.splitM (.leaf (w124, w125)) (.leaf (w126, w127)))) (.splitT (.splitM (.leaf (w128, w129)) (.leaf (w130, w131))) (.splitM (.leaf (w132, w133)) (.leaf (w134, w135))))) (.splitM (.splitT (.splitM (.leaf (w136, w137)) (.leaf (w138, w139))) (.splitM (.leaf (w140, w141)) (.leaf (w142, w143)))) (.splitT (.splitM (.leaf (w144, w145)) (.leaf (w146, w147))) (.splitM (.leaf (w148, w149)) (.leaf (w150, w151))))))))

private theorem verified_witnesses : tree_Lemma22Part0246.checkWitness ⟨(4751/12800),(1203/3200),(51/200),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0246 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0246.AllLeaves (TimeAreaData Y) ⟨(4751/12800),(1203/3200),(51/200),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0246 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0246
