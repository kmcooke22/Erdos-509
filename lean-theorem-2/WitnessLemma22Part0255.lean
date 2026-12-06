import WitnessEndpoint
import Lemma22Part0255
import DenseClockReplay1128
import DenseClockReplay1140
import DenseClockReplay1152
import DenseClockReplay1164
import DenseClockReplay1176
import DenseClockReplay1188
import DenseClockReplay1248
import DenseClockReplay1260
import DenseClockReplay1272
import DenseClockReplay1284
import DenseClockReplay1296
import DenseClockReplay1308
import DenseClockReplay1320
import DenseClockReplay1392
import DenseClockReplay1404
import DenseClockReplay1416
import DenseClockReplay1428
import DenseClockReplay1440
import DenseClockReplay1452
import DenseClockReplay1464
import DenseClockReplay1476
import DenseClockReplay1560
import DenseClockReplay1572
import DenseClockReplay1584
import DenseClockReplay1596
import DenseClockReplay1608
import DenseClockReplay1620
import DenseClockReplay1632
import DenseClockReplay1644
import DenseClockReplay1752
import DenseClockReplay1764
import DenseClockReplay1776
import DenseClockReplay1788
import DenseClockReplay1800
import DenseClockReplay1812
import DenseClockReplay1824
import DenseClockReplay1836
import DenseClockReplay1980
import DenseClockReplay1992
import DenseClockReplay2004
import DenseClockReplay2016
import DenseClockReplay2028
import DenseClockReplay2040
import DenseClockReplay2052
import DenseClockReplay2076
import DenseClockReplay2244
import DenseClockReplay2256
import DenseClockReplay2268
import DenseClockReplay2280
import DenseClockReplay2304
import DenseClockReplay2316
import DenseClockReplay2328
import DenseClockReplay2340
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
import LensAreaReplay2689
import LensAreaReplay2753
import LensAreaReplay2945
import LensAreaReplay3009
import LensAreaReplay3073
import TailReplay0256
import TailReplay0320
import TailReplay0384
import TailReplay0448
import TailReplay0512
import TailReplay1088
import TailReplay1152
import TailReplay1216
import TailReplay1280
import TailReplay1728
import TailReplay1792
import TailReplay1856
import TailReplay2176
import TailReplay2240
import TailReplay2496
import TailReplay2560
import TailReplay2880
import TailReplay2944
import TailReplay3264
import TailReplay3328

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (1447/424) (999664593594977/6250000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(1447/424),(999664593594977/6250000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (467/512) (243427604885793/500000000000000) (43578755470417/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(467/512),(243427604885793/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(467/512),(43578755470417/100000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (11637/3392) (82901914265866533/500000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(11637/3392),(82901914265866533/500000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (1877/2048) (489295557552959/1000000000000000) (6850356403287/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(1877/2048),(489295557552959/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1877/2048),(6850356403287/15625000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (1447/620) (1848775442490009/100000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(1447/620),(1848775442490009/100000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (997/1024) (521156567653309/1000000000000000) (473539683192031/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(997/1024),(521156567653309/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(997/1024),(473539683192031/1000000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (1447/816) (6025107261189343/1000000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(1447/816),(6025107261189343/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (1069/1024) (280370567397343/500000000000000) (51915646532737/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1392 ⟨(1069/1024),(280370567397343/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(1069/1024),(51915646532737/100000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (11637/4960) (9474066119941901/500000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(11637/4960),(9474066119941901/500000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (501/512) (104778374922629/200000000000000) (95323698507843/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(501/512),(104778374922629/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(501/512),(95323698507843/200000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (3879/2176) (6138767612247321/1000000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(3879/2176),(6138767612247321/1000000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (2149/2048) (563782879865959/1000000000000000) (522759961003501/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1404 ⟨(2149/2048),(563782879865959/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2149/2048),(522759961003501/1000000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (5849/1696) (42968958244719417/250000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(5849/1696),(42968958244719417/250000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (943/1024) (491737366752403/1000000000000000) (220533582484943/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(943/1024),(491737366752403/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(943/1024),(220533582484943/500000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (11759/3392) (89085102026245207/500000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(11759/3392),(89085102026245207/500000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (237/256) (98890442729109/200000000000000) (55502013691851/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(237/256),(98890442729109/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(237/256),(55502013691851/125000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (5849/2480) (3883994855498159/200000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(5849/2480),(3883994855498159/200000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1007/1024) (526629156257371/1000000000000000) (59963755758969/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(1007/1024),(526629156257371/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1007/1024),(59963755758969/125000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (5849/3264) (6254572103623913/1000000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(5849/3264),(6254572103623913/1000000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (2159/2048) (283275197551923/500000000000000) (526051327625421/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1416 ⟨(2159/2048),(283275197551923/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2159/2048),(526051327625421/1000000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (11759/4960) (3980713203431963/200000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(11759/4960),(3980713203431963/200000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (253/256) (529368426488141/1000000000000000) (120703617798681/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(253/256),(529368426488141/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(253/256),(120703617798681/250000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (11759/6528) (25490244733411/4000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(11759/6528),(25490244733411/4000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (1085/1024) (569597202092067/1000000000000000) (5296890217263/10000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1428 ⟨(1085/1024),(569597202092067/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(1085/1024),(5296890217263/10000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (1447/1012) (3031478483674841/1000000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(1447/1012),(3031478483674841/1000000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (9/8) (151733562512989/250000000000000) (575526892993109/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1560 ⟨(9/8),(151733562512989/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(9/8),(575526892993109/1000000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (1447/1208) (953052619880697/500000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(1447/1208),(953052619880697/500000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (39/32) (66120237420121/100000000000000) (161680023194897/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1752 ⟨(39/32),(66120237420121/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(39/32),(161680023194897/250000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (11637/8096) (3077506277505383/1000000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(11637/8096),(3077506277505383/1000000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (2315/2048) (610018060776513/1000000000000000) (579421586287493/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1572 ⟨(2315/2048),(610018060776513/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2315/2048),(579421586287493/1000000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (11637/9664) (1930320769418671/1000000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(11637/9664),(1930320769418671/1000000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (627/512) (664626617394813/1000000000000000) (130282326067771/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1764 ⟨(627/512),(664626617394813/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(627/512),(130282326067771/200000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (1447/1404) (1364270994091361/1000000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(1447/1404),(1364270994091361/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (1361/1024) (726397078020691/1000000000000000) (740615456474011/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1980 ⟨(1361/1024),(726397078020691/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(1361/1024),(740615456474011/1000000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (1447/1600) (1059838623395547/1000000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(1447/1600),(1059838623395547/1000000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (2989/2048) (402779690083967/500000000000000) (869574541545533/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2244 ⟨(2989/2048),(402779690083967/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2989/2048),(869574541545533/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (431/416) (344792558655797/250000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(431/416),(344792558655797/250000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (2735/2048) (730194854184147/1000000000000000) (746402479668439/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1992 ⟨(2735/2048),(730194854184147/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2735/2048),(746402479668439/1000000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (11637/12800) (534994251980439/500000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(11637/12800),(534994251980439/500000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (3003/2048) (202445457174597/250000000000000) (438492519815947/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2256 ⟨(3003/2048),(202445457174597/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(3003/2048),(438492519815947/500000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (5849/4048) (1562116462163373/500000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(5849/4048),(1562116462163373/500000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (1163/1024) (613104830134789/1000000000000000) (116667473103523/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1584 ⟨(1163/1024),(613104830134789/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(1163/1024),(116667473103523/200000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (5849/4832) (1954843937848639/1000000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(5849/4832),(1954843937848639/1000000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (315/256) (668054869783817/1000000000000000) (328066910480839/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1776 ⟨(315/256),(668054869783817/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(315/256),(328066910480839/500000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (1069/736) (3171669035021217/1000000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(1069/736),(3171669035021217/1000000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (1169/1024) (77059451892873/125000000000000) (36727090850461/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1596 ⟨(1169/1024),(77059451892873/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(1169/1024),(36727090850461/62500000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (11759/9664) (1979678653353771/1000000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(11759/9664),(1979678653353771/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (2533/2048) (134354674342989/200000000000000) (661284571196739/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1788 ⟨(2533/2048),(134354674342989/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2533/2048),(661284571196739/1000000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (5849/5616) (1394232190164999/1000000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(5849/5616),(1394232190164999/1000000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (687/512) (733998110017869/1000000000000000) (94029428128483/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2004 ⟨(687/512),(733998110017869/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(687/512),(94029428128483/125000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (5849/6400) (1080235588075141/1000000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(5849/6400),(1080235588075141/1000000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (3017/2048) (407005950989709/500000000000000) (884467727811869/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2268 ⟨(3017/2048),(407005950989709/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3017/2048),(884467727811869/1000000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (11759/11232) (1409458637731833/1000000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(11759/11232),(1409458637731833/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (2761/2048) (368903446855917/500000000000000) (379057477510641/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2016 ⟨(2761/2048),(368903446855917/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2761/2048),(379057477510641/500000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (11759/12800) (54529040331947/50000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(11759/12800),(54529040331947/50000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (3031/2048) (818249673861081/1000000000000000) (223005950745249/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2280 ⟨(3031/2048),(818249673861081/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3031/2048),(223005950745249/250000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (2955/848) (36939017035637591/200000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(2955/848),(36939017035637591/200000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (1905/2048) (496897139297913/1000000000000000) (27917496547167/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(1905/2048),(496897139297913/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1905/2048),(27917496547167/62500000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (11881/3392) (38291783601402241/200000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(11881/3392),(38291783601402241/200000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (1915/2048) (19984618903887/40000000000000) (224825369379187/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(1915/2048),(19984618903887/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1915/2048),(224825369379187/500000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (591/248) (5099800011818377/250000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(591/248),(5099800011818377/250000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (1017/1024) (26605484964059/50000000000000) (242965948323539/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1296 ⟨(1017/1024),(26605484964059/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1017/1024),(242965948323539/500000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (985/544) (3246388031248779/500000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(985/544),(3246388031248779/500000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (2181/2048) (114529337961431/200000000000000) (266672459729883/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1440 ⟨(2181/2048),(114529337961431/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2181/2048),(266672459729883/500000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (11881/4960) (20907176242183019/1000000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(11881/4960),(20907176242183019/1000000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (511/512) (534852988686529/1000000000000000) (489062452520377/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨(511/512),(534852988686529/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(511/512),(489062452520377/1000000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (11881/6528) (6615258729546151/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(11881/6528),(6615258729546151/1000000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (2191/2048) (575421294672033/1000000000000000) (67085553734439/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1452 ⟨(2191/2048),(575421294672033/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2191/2048),(67085553734439/125000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (5971/1696) (198470453336916193/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(5971/1696),(198470453336916193/1000000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (481/512) (15689486169597/31250000000000) (56541803079543/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(481/512),(15689486169597/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(481/512),(56541803079543/125000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (12003/3392) (25717345304280067/125000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(12003/3392),(25717345304280067/125000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (967/1024) (504785424830391/1000000000000000) (227663741895133/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(967/1024),(504785424830391/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(967/1024),(227663741895133/500000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (5971/2480) (5356950485910397/250000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(5971/2480),(5356950485910397/250000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (1027/1024) (537598308829303/1000000000000000) (492206270277843/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨(1027/1024),(537598308829303/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1027/1024),(492206270277843/1000000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (5971/3264) (6740051965076241/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(5971/3264),(6740051965076241/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (1101/1024) (28923797826787/50000000000000) (270187822410951/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1464 ⟨(1101/1024),(28923797826787/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(1101/1024),(270187822410951/500000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (12003/4960) (21961392146756327/1000000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(12003/4960),(21961392146756327/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (129/128) (540345673910453/1000000000000000) (61920435346713/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(129/128),(540345673910453/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(129/128),(61920435346713/125000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (4001/2176) (6867199356697671/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(4001/2176),(6867199356697671/1000000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (2213/2048) (116306671690487/200000000000000) (544085659842489/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1476 ⟨(2213/2048),(116306671690487/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2213/2048),(544085659842489/1000000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (2955/2024) (40247817269739/12500000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(2955/2024),(40247817269739/12500000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (2349/2048) (619568642245313/1000000000000000) (14789852409353/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1608 ⟨(2349/2048),(619568642245313/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2349/2048),(14789852409353/25000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (2955/2416) (1002414436944189/500000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(2955/2416),(1002414436944189/500000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (2545/2048) (337605040468351/500000000000000) (41629492628401/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1800 ⟨(2545/2048),(337605040468351/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2545/2048),(41629492628401/62500000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (11881/8096) (1634356449772477/500000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(11881/8096),(1634356449772477/500000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (2361/2048) (311473153543217/500000000000000) (595939707154991/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1620 ⟨(2361/2048),(311473153543217/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2361/2048),(595939707154991/1000000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (11881/9664) (1015149303844687/500000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(11881/9664),(1015149303844687/500000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (2557/2048) (135730180013443/200000000000000) (335445533783569/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1812 ⟨(2557/2048),(135730180013443/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2557/2048),(335445533783569/500000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (985/936) (356212843436389/250000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(985/936),(356212843436389/250000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (1387/1024) (741621253911841/1000000000000000) (191010435897057/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2028 ⟨(1387/1024),(741621253911841/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(1387/1024),(191010435897057/250000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (591/640) (55051254973397/50000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(591/640),(55051254973397/50000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (3045/2048) (102811902378767/125000000000000) (899654486365273/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2304 ⟨(3045/2048),(102811902378767/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3045/2048),(899654486365273/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (11881/11232) (180051526780851/125000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(11881/11232),(180051526780851/125000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (2787/2048) (149088247945243/200000000000000) (96252059548159/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2040 ⟨(2787/2048),(149088247945243/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2787/2048),(96252059548159/125000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (11881/12800) (4446277661513/4000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(11881/12800),(4446277661513/4000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (3059/2048) (826748613024167/1000000000000000) (907361024128449/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2316 ⟨(3059/2048),(826748613024167/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3059/2048),(907361024128449/1000000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (5971/4048) (829585672625163/250000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(5971/4048),(829585672625163/250000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (593/512) (125209137962371/200000000000000) (119989257009407/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1632 ⟨(593/512),(125209137962371/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(593/512),(119989257009407/200000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (5971/4832) (20560919139151/10000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(5971/4832),(20560919139151/10000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (2569/2048) (341047931153053/500000000000000) (675742536078067/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1824 ⟨(2569/2048),(341047931153053/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2569/2048),(675742536078067/1000000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (12003/8096) (1684363012293323/500000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(12003/8096),(1684363012293323/500000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (2383/2048) (314574073594893/500000000000000) (301987609595993/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1644 ⟨(2383/2048),(314574073594893/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2383/2048),(301987609595993/500000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (12003/9664) (2082212903292227/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(12003/9664),(2082212903292227/1000000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (2581/2048) (137109000224249/200000000000000) (27225068082891/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1836 ⟨(2581/2048),(137109000224249/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2581/2048),(27225068082891/40000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.tail (5971/5616) (291228599021851/200000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(5971/5616),(291228599021851/200000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (175/128) (749266900732629/1000000000000000) (776039851038693/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2052 ⟨(175/128),(749266900732629/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(175/128),(776039851038693/1000000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.tail (5971/6400) (561107356136309/500000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(5971/6400),(561107356136309/500000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (3073/2048) (831009932246003/1000000000000000) (915144687997019/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2328 ⟨(3073/2048),(831009932246003/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3073/2048),(915144687997019/1000000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.tail (4001/3744) (1472045572256193/1000000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(4001/3744),(1472045572256193/1000000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (2813/2048) (94137285873129/125000000000000) (782112577403479/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2076 ⟨(2813/2048),(94137285873129/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2813/2048),(782112577403479/1000000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.tail (12003/12800) (22659239144549/20000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(12003/12800),(22659239144549/20000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (3087/2048) (835279253978427/1000000000000000) (923006775903527/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2340 ⟨(3087/2048),(835279253978427/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3087/2048),(923006775903527/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w0, w1))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w2, w3)))) (.splitT (.splitM (.leaf (w4, w5)) (.leaf (w6, w7))) (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w12, w13))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w14, w15)))) (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w24, w25)) (.leaf (w26, w27))) (.splitM (.leaf (w28, w29)) (.leaf (w30, w31)))) (.splitT (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))) (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))))) (.splitM (.splitT (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitM (.leaf (w44, w45)) (.leaf (w46, w47)))) (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitM (.leaf (w52, w53)) (.leaf (w54, w55))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w56, w57))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w58, w59)))) (.splitT (.splitM (.leaf (w60, w61)) (.leaf (w62, w63))) (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w68, w69))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w70, w71)))) (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87)))) (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95))))) (.splitM (.splitT (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))) (.splitM (.leaf (w100, w101)) (.leaf (w102, w103)))) (.splitT (.splitM (.leaf (w104, w105)) (.leaf (w106, w107))) (.splitM (.leaf (w108, w109)) (.leaf (w110, w111)))))))

private theorem verified_witnesses : tree_Lemma22Part0255.checkWitness ⟨(1447/3200),(377/800),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0255 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0255.AllLeaves (TimeAreaData Y) ⟨(1447/3200),(377/800),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0255 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0255
