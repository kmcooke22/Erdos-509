import WitnessEndpoint
import Lemma22Part0244
import DenseClockReplay0696
import DenseClockReplay0708
import DenseClockReplay0720
import DenseClockReplay0780
import DenseClockReplay0792
import DenseClockReplay0804
import DenseClockReplay0816
import DenseClockReplay0828
import DenseClockReplay0840
import DenseClockReplay0852
import DenseClockReplay0864
import DenseClockReplay0888
import DenseClockReplay0900
import DenseClockReplay0912
import DenseClockReplay0924
import DenseClockReplay0948
import DenseClockReplay0960
import DenseClockReplay0972
import DenseClockReplay0984
import DenseClockReplay1008
import DenseClockReplay1020
import DenseClockReplay1032
import DenseClockReplay1044
import DenseClockReplay1068
import DenseClockReplay1080
import DenseClockReplay1092
import DenseClockReplay1104
import DenseClockReplay1116
import LensAreaReplay1409
import LensAreaReplay1473
import LensAreaReplay1537
import LensAreaReplay1601
import LensAreaReplay1665
import LensAreaReplay1729
import LensAreaReplay1793
import TailReplay2176
import TailReplay2368
import TailReplay2432
import TailReplay2624
import TailReplay2880
import TailReplay3136
import TailReplay3328
import TailReplay3456

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (2345/456) (5087055087063992339/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(2345/456),(5087055087063992339/1000000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (1431/2048) (92484641734439/250000000000000) (158647319047819/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(1431/2048),(92484641734439/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1431/2048),(158647319047819/500000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (2345/652) (231046314985289933/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(2345/652),(231046314985289933/1000000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (1523/2048) (39431816145761/100000000000000) (170436169543129/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0780 ⟨(1523/2048),(39431816145761/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1523/2048),(170436169543129/500000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (2345/848) (43817226178620189/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(2345/848),(43817226178620189/1000000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (787/1024) (81576541799323/200000000000000) (354226178787733/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0828 ⟨(787/1024),(81576541799323/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(787/1024),(354226178787733/1000000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (18821/5216) (236514084187528931/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(18821/5216),(236514084187528931/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (191/256) (79129281657667/200000000000000) (10692884335927/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(191/256),(79129281657667/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(191/256),(10692884335927/31250000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (18821/6784) (11153085223148249/250000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(18821/6784),(11153085223148249/250000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (1579/2048) (409214554237753/1000000000000000) (355546823765317/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(1579/2048),(409214554237753/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1579/2048),(355546823765317/1000000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (3147/608) (1359736183979291123/250000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(3147/608),(1359736183979291123/250000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (45/64) (372318612031611/1000000000000000) (12782936451459/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(45/64),(372318612031611/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(45/64),(12782936451459/40000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (9441/2608) (242111249524261469/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(9441/2608),(242111249524261469/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (1533/2048) (396975001471659/1000000000000000) (3434742393257/10000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(1533/2048),(396975001471659/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1533/2048),(3434742393257/10000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (9441/3392) (22710941945567919/500000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(9441/3392),(22710941945567919/500000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (99/128) (410546760150287/1000000000000000) (356869554854563/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(99/128),(410546760150287/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(99/128),(356869554854563/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (18943/5216) (247840873187585547/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(18943/5216),(247840873187585547/1000000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (769/1024) (199151971199107/500000000000000) (86194542731123/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(769/1024),(199151971199107/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(769/1024),(86194542731123/250000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (18943/6784) (23123058496156693/500000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(18943/6784),(23123058496156693/500000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (1589/2048) (205939664077169/500000000000000) (35819438262253/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(1589/2048),(205939664077169/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1589/2048),(35819438262253/100000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (2345/1044) (15513394611108927/1000000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(2345/1044),(15513394611108927/1000000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (407/512) (422285945686493/1000000000000000) (368601196122707/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(407/512),(422285945686493/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(407/512),(368601196122707/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (469/248) (1525293432854169/200000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(469/248),(1525293432854169/200000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (843/1024) (437804826636131/1000000000000000) (3843262247103/10000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0948 ⟨(843/1024),(437804826636131/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(843/1024),(3843262247103/10000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (649/288) (7870833130102771/500000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(649/288),(7870833130102771/500000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (1633/2048) (211810880899037/500000000000000) (46243117203389/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(1633/2048),(211810880899037/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1633/2048),(46243117203389/125000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (18821/9920) (1930209883530271/250000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(18821/9920),(1930209883530271/250000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (1691/2048) (219572548131701/500000000000000) (77139241919611/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0948 ⟨(1691/2048),(219572548131701/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1691/2048),(77139241919611/200000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (2345/1436) (2275582780809127/500000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(2345/1436),(2275582780809127/500000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (437/512) (454452330010937/1000000000000000) (401481933425387/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1008 ⟨(437/512),(454452330010937/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(437/512),(401481933425387/1000000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (2345/1632) (384312068742753/125000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(2345/1632),(384312068742753/125000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (907/1024) (472243286318527/1000000000000000) (420162646186601/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(907/1024),(472243286318527/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(907/1024),(420162646186601/1000000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (18821/11488) (4599755476065111/1000000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(18821/11488),(4599755476065111/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (1753/2048) (455797581753937/1000000000000000) (402881705339609/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1008 ⟨(1753/2048),(455797581753937/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1753/2048),(402881705339609/1000000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (18821/13056) (775840102029579/250000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(18821/13056),(775840102029579/250000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (455/512) (118466078718461/250000000000000) (105470810947809/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(455/512),(118466078718461/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(455/512),(105470810947809/250000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (1049/464) (15973296809599961/1000000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(1049/464),(15973296809599961/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (819/1024) (212478977039107/500000000000000) (371290881876713/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0900 ⟨(819/1024),(212478977039107/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(819/1024),(371290881876713/1000000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (9441/4960) (3908189849090273/500000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(9441/4960),(3908189849090273/500000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (53/64) (55060719888923/125000000000000) (387068528967181/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(53/64),(55060719888923/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(53/64),(387068528967181/1000000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (18943/8352) (3241667136757689/200000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(18943/8352),(3241667136757689/200000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (1643/2048) (213147261989993/500000000000000) (186319519978741/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0900 ⟨(1643/2048),(213147261989993/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1643/2048),(186319519978741/500000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (18943/9920) (7913102107112169/1000000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(18943/9920),(7913102107112169/1000000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (851/1024) (442095075679227/1000000000000000) (194359205092083/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(851/1024),(442095075679227/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(851/1024),(194359205092083/500000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (9441/5744) (4648864154277871/1000000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(9441/5744),(4648864154277871/1000000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (1759/2048) (91482485549141/200000000000000) (404564710686041/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1020 ⟨(1759/2048),(91482485549141/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1759/2048),(404564710686041/1000000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (3147/2176) (97890476398261/31250000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(3147/2176),(97890476398261/31250000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (1825/2048) (95043129590853/200000000000000) (423319993823529/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(1825/2048),(95043129590853/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1825/2048),(423319993823529/1000000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (18943/11488) (2349248567384471/500000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(18943/11488),(2349248567384471/500000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (441/512) (229379293894131/500000000000000) (202984981109199/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1020 ⟨(441/512),(229379293894131/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(441/512),(202984981109199/500000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (18943/13056) (3161903603808507/1000000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(18943/13056),(3161903603808507/1000000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (1831/2048) (59604727644871/125000000000000) (212523808024211/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(1831/2048),(59604727644871/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1831/2048),(212523808024211/500000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (4751/912) (5815175840259095891/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(4751/912),(5815175840259095891/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (1449/2048) (374699701457757/1000000000000000) (321858048202311/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0708 ⟨(1449/2048),(374699701457757/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1449/2048),(321858048202311/1000000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (4751/1304) (63426522459286113/250000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(4751/1304),(63426522459286113/250000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (1543/2048) (199816616230727/500000000000000) (173042051849799/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0804 ⟨(1543/2048),(199816616230727/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1543/2048),(173042051849799/500000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (4751/1696) (588566334564813/12500000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(4751/1696),(588566334564813/12500000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (797/1024) (82642451934601/200000000000000) (359521317682769/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(797/1024),(82642451934601/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(797/1024),(359521317682769/1000000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (19065/5216) (259710108315082533/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(19065/5216),(259710108315082533/1000000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (1547/2048) (400696916828673/1000000000000000) (86782574404433/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0804 ⟨(1547/2048),(400696916828673/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1547/2048),(86782574404433/250000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (19065/6784) (47939724616016301/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(19065/6784),(47939724616016301/1000000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (1599/2048) (207272778066187/500000000000000) (90212592673909/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(1599/2048),(207272778066187/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1599/2048),(90212592673909/250000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (9563/1824) (248697287397094889/40000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(9563/1824),(248697287397094889/40000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (729/1024) (75416368611231/200000000000000) (324148603702411/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0720 ⟨(729/1024),(75416368611231/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(729/1024),(324148603702411/1000000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (9563/2608) (265856213401609477/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(9563/2608),(265856213401609477/1000000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (97/128) (201013419429261/500000000000000) (174219929118473/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(97/128),(201013419429261/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(97/128),(174219929118473/500000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (9563/3392) (381325366219191/7812500000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(9563/3392),(381325366219191/7812500000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (401/512) (415879218961541/1000000000000000) (181090776184301/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(401/512),(415879218961541/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(401/512),(181090776184301/500000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (19187/5216) (1360738838060427/5000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(19187/5216),(1360738838060427/5000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (1557/2048) (201678556970937/500000000000000) (349751448696011/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(1557/2048),(201678556970937/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1557/2048),(349751448696011/1000000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (19187/6784) (49695354890908101/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(19187/6784),(49695354890908101/1000000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (1609/2048) (417213249592619/1000000000000000) (45439359182071/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(1609/2048),(417213249592619/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1609/2048),(45439359182071/125000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (4751/2088) (8223416517261501/500000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(4751/2088),(8223416517261501/500000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (103/128) (42763147295961/100000000000000) (74797884601071/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(103/128),(42763147295961/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(103/128),(74797884601071/200000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (4751/2480) (8011021390396281/1000000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(4751/2480),(8011021390396281/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (1707/2048) (443436608864199/1000000000000000) (48761988328179/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(1707/2048),(443436608864199/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1707/2048),(48761988328179/125000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (6355/2784) (8344419875756541/500000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(6355/2784),(8344419875756541/500000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (827/1024) (429236314172951/1000000000000000) (375612835373167/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(827/1024),(429236314172951/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(827/1024),(375612835373167/1000000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (123/64) (126721130602233/15625000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(123/64),(126721130602233/15625000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (107/128) (444778540051397/1000000000000000) (391475775135999/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(107/128),(444778540051397/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(107/128),(391475775135999/1000000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (4751/2872) (4748660015181959/1000000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(4751/2872),(4748660015181959/1000000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (1769/2048) (230052581575897/500000000000000) (203688862186849/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(1769/2048),(230052581575897/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1769/2048),(203688862186849/500000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (4751/3264) (797897013295639/250000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(4751/3264),(797897013295639/250000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (1837/2048) (478460622598307/1000000000000000) (426779102326557/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(1837/2048),(478460622598307/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1837/2048),(426779102326557/1000000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (19065/11488) (4799358452923007/1000000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(19065/11488),(4799358452923007/1000000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (1775/2048) (230860801990819/500000000000000) (102267592650971/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(1775/2048),(230860801990819/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1775/2048),(102267592650971/250000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (6355/4352) (3221551184845827/1000000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(6355/4352),(3221551184845827/1000000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (921/1024) (119953359753937/250000000000000) (428224975906759/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(921/1024),(119953359753937/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(921/1024),(428224975906759/1000000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (9563/4176) (2116800934160523/125000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(9563/4176),(2116800934160523/125000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (1659/2048) (215287051132667/500000000000000) (376968152795557/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(1659/2048),(215287051132667/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1659/2048),(376968152795557/1000000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (9563/4960) (4105255002666117/500000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(9563/4960),(4105255002666117/500000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (1717/2048) (223060435371051/500000000000000) (392858027576627/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(1717/2048),(223060435371051/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1717/2048),(392858027576627/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (19187/8352) (17183588598196227/1000000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(19187/8352),(17183588598196227/1000000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (13/16) (26994517132299/62500000000000) (378325731159749/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0924 ⟨(13/16),(26994517132299/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(13/16),(378325731159749/1000000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (19187/9920) (4156054755041101/500000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(19187/9920),(4156054755041101/500000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (1723/2048) (447732197034391/1000000000000000) (394519894074601/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(1723/2048),(447732197034391/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1723/2048),(394519894074601/1000000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (9563/5744) (4850598165798773/1000000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(9563/5744),(4850598165798773/1000000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (445/512) (92613819696107/200000000000000) (82096740051391/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(445/512),(92613819696107/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(445/512),(82096740051391/200000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (9563/6528) (325179561511159/100000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(9563/6528),(325179561511159/100000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (231/256) (6017967492059/12500000000000) (13436362696961/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(231/256),(6017967492059/12500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(231/256),(13436362696961/31250000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (19187/11488) (1225596233165321/250000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(19187/11488),(1225596233165321/250000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (893/1024) (464686646765171/1000000000000000) (103045766027371/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(893/1024),(464686646765171/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(893/1024),(103045766027371/250000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (19187/13056) (656464796971091/200000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(19187/13056),(656464796971091/200000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (927/1024) (483061995758583/1000000000000000) (215853083237347/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(927/1024),(483061995758583/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(927/1024),(215853083237347/500000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.splitT (.splitM (.leaf (w2, w3)) (.leaf (w4, w5))) (.splitM (.leaf (w6, w7)) (.leaf (w8, w9))))) (.splitM (.leaf (w10, w11)) (.splitT (.splitM (.leaf (w12, w13)) (.leaf (w14, w15))) (.splitM (.leaf (w16, w17)) (.leaf (w18, w19)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w20, w21)) (.leaf (w22, w23))) (.splitM (.leaf (w24, w25)) (.leaf (w26, w27)))) (.splitT (.splitM (.leaf (w28, w29)) (.leaf (w30, w31))) (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))))) (.splitM (.splitT (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))) (.splitM (.leaf (w40, w41)) (.leaf (w42, w43)))) (.splitT (.splitM (.leaf (w44, w45)) (.leaf (w46, w47))) (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))))))) (.splitM (.splitT (.splitM (.leaf (w52, w53)) (.splitT (.splitM (.leaf (w54, w55)) (.leaf (w56, w57))) (.splitM (.leaf (w58, w59)) (.leaf (w60, w61))))) (.splitM (.leaf (w62, w63)) (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79)))) (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87))))) (.splitM (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95)))) (.splitT (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))) (.splitM (.leaf (w100, w101)) (.leaf (w102, w103)))))))

private theorem verified_witnesses : tree_Lemma22Part0244.checkWitness ⟨(469/1280),(1203/3200),(1/100),(51/200)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0244 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0244.AllLeaves (TimeAreaData Y) ⟨(469/1280),(1203/3200),(1/100),(51/200)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0244 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0244
