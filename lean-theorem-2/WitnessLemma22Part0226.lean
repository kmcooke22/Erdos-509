import WitnessEndpoint
import Lemma22Part0226
import DenseClockReplay0960
import DenseClockReplay0972
import DenseClockReplay1020
import DenseClockReplay1032
import DenseClockReplay1044
import DenseClockReplay1068
import DenseClockReplay1080
import DenseClockReplay1104
import DenseClockReplay1116
import DenseClockReplay1128
import DenseClockReplay1140
import DenseClockReplay1152
import DenseClockReplay1164
import DenseClockReplay1188
import DenseClockReplay1200
import DenseClockReplay1212
import DenseClockReplay1224
import DenseClockReplay1236
import DenseClockReplay1248
import DenseClockReplay2448
import DenseClockReplay2460
import LensAreaReplay1665
import LensAreaReplay1729
import LensAreaReplay1793
import LensAreaReplay1857
import LensAreaReplay1921
import LensAreaReplay1985
import LensAreaReplay3137
import LensAreaReplay3201
import TailReplay0000
import TailReplay0256
import TailReplay0320
import TailReplay0576
import TailReplay0640
import TailReplay0832
import TailReplay0896
import TailReplay1088
import TailReplay1152
import TailReplay1344
import TailReplay1408
import TailReplay1600
import TailReplay1664

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (2101/1828) (86494147232617/50000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(2101/1828),(86494147232617/50000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (53/64) (55060719888923/125000000000000) (387068528967181/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(53/64),(55060719888923/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(53/64),(387068528967181/1000000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (33677/29248) (1737113746468481/1000000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(33677/29248),(1737113746468481/1000000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (1699/2048) (110322586546511/250000000000000) (193946522999563/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(1699/2048),(110322586546511/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1699/2048),(193946522999563/500000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (2101/1926) (384733679040401/250000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(2101/1926),(384733679040401/250000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (883/1024) (91859433601789/200000000000000) (81306553021281/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1020 ⟨(883/1024),(91859433601789/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(883/1024),(81306553021281/200000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (191/184) (1384658599885569/1000000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(191/184),(1384658599885569/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (451/512) (18781717983153/40000000000000) (52162926937077/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(451/512),(18781717983153/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(451/512),(52162926937077/125000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (33677/30816) (1545039407745413/1000000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(33677/30816),(1545039407745413/1000000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (1769/2048) (230052581575897/500000000000000) (203688862186849/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(1769/2048),(230052581575897/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1769/2048),(203688862186849/500000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (33677/32384) (347471213014863/250000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(33677/32384),(347471213014863/250000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (1807/2048) (47035287037419/100000000000000) (418160082759567/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(1807/2048),(47035287037419/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1807/2048),(418160082759567/1000000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (16869/14624) (1744374772581053/1000000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(16869/14624),(1744374772581053/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (851/1024) (442095075679227/1000000000000000) (194359205092083/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(851/1024),(442095075679227/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(851/1024),(194359205092083/500000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (33799/29248) (1751666149325707/1000000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(33799/29248),(1751666149325707/1000000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (1705/2048) (442899947913901/1000000000000000) (194772312031483/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(1705/2048),(442899947913901/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1705/2048),(194772312031483/500000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (5623/5136) (15511683155997/10000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(5623/5136),(15511683155997/10000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1773/2048) (115295680877281/250000000000000) (408505750152739/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(1773/2048),(115295680877281/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1773/2048),(408505750152739/1000000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (16869/16192) (139513083018729/100000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(16869/16192),(139513083018729/100000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (905/1024) (58895368187319/125000000000000) (419017693295233/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(905/1024),(58895368187319/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(905/1024),(419017693295233/1000000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (33799/30816) (1557321535786279/1000000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(33799/30816),(1557321535786279/1000000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (111/128) (5774888366683/12500000000000) (409352833072461/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(111/128),(5774888366683/12500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(111/128),(409352833072461/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (33799/32384) (700198304361339/500000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(33799/32384),(700198304361339/500000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (1813/2048) (235986587645697/500000000000000) (209938124958563/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(1813/2048),(235986587645697/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1813/2048),(209938124958563/500000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (2101/2122) (629031984036069/500000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(2101/2122),(629031984036069/500000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (1843/2048) (6001050687769/12500000000000) (85702895145943/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(1843/2048),(6001050687769/12500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1843/2048),(85702895145943/200000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (2101/2220) (1152760438362681/1000000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(2101/2220),(1152760438362681/1000000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (1883/2048) (12273081684687/25000000000000) (220092348555731/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(1883/2048),(12273081684687/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1883/2048),(220092348555731/500000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (33677/33952) (631296355678407/500000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(33677/33952),(631296355678407/500000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (923/1024) (96179201742679/200000000000000) (214691813675061/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(923/1024),(96179201742679/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(923/1024),(214691813675061/500000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (33677/35520) (1156726614368327/1000000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(33677/35520),(1156726614368327/1000000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (943/1024) (491737366752403/1000000000000000) (220533582484943/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(943/1024),(491737366752403/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(943/1024),(220533582484943/500000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (2101/2318) (1064107355062551/1000000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(2101/2318),(1064107355062551/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (963/1024) (125651945299899/250000000000000) (45293209106363/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(963/1024),(125651945299899/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(963/1024),(45293209106363/100000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.lens (1599/1024) (869421474848781/1000000000000000) (494139352610139/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2448 ⟨(1599/1024),(869421474848781/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(1599/1024),(494139352610139/500000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (985/1024) (128649951264547/250000000000000) (466201785228289/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(985/1024),(128649951264547/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(985/1024),(466201785228289/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (33677/37088) (1067613471681847/1000000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(33677/37088),(1067613471681847/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (1929/2048) (503424257043059/1000000000000000) (453829475554277/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(1929/2048),(503424257043059/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1929/2048),(453829475554277/1000000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.lens (3203/2048) (217743005123939/250000000000000) (198269657124129/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2448 ⟨(3203/2048),(217743005123939/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3201 ⟨(3203/2048),(198269657124129/200000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (1973/2048) (103083757840751/200000000000000) (29194694160177/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(1973/2048),(103083757840751/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1973/2048),(29194694160177/62500000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (16869/16976) (633568878542089/500000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(16869/16976),(633568878542089/500000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (1849/2048) (24085406059291/50000000000000) (6722714991643/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(1849/2048),(24085406059291/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1849/2048),(6722714991643/15625000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (5623/5920) (116070643635937/100000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(5623/5920),(116070643635937/100000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (945/1024) (123205771716207/250000000000000) (110561344061989/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(945/1024),(123205771716207/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(945/1024),(110561344061989/250000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (33799/33952) (635849581969653/500000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(33799/33952),(635849581969653/500000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (463/512) (482520392784699/1000000000000000) (21556243749853/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(463/512),(482520392784699/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(463/512),(21556243749853/50000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (33799/35520) (23293999025721/20000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(33799/35520),(23293999025721/20000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (1893/2048) (98727513625187/200000000000000) (443130229249291/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(1893/2048),(98727513625187/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1893/2048),(443130229249291/1000000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (16869/18544) (13389139257119/12500000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(16869/18544),(13389139257119/12500000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (483/512) (63030112678517/125000000000000) (227363962339001/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(483/512),(63030112678517/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(483/512),(227363962339001/500000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.lens (401/256) (218130921028721/250000000000000) (497214790911531/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2460 ⟨(401/256),(218130921028721/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3201 ⟨(401/256),(497214790911531/500000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (1977/2048) (258255519307041/500000000000000) (234167299476731/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(1977/2048),(258255519307041/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1977/2048),(234167299476731/500000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (33799/37088) (1074660399789023/1000000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(33799/37088),(1074660399789023/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (121/128) (505330023407149/1000000000000000) (227963759213001/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(121/128),(505330023407149/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(121/128),(227963759213001/500000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.lens (3213/2048) (874076469665859/1000000000000000) (997522666647991/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2460 ⟨(3213/2048),(874076469665859/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3201 ⟨(3213/2048),(997522666647991/1000000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (495/512) (4041643977047/7812500000000) (234625260255009/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(495/512),(4041643977047/7812500000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(495/512),(234625260255009/500000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (8465/7312) (1758988003566177/1000000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(8465/7312),(1758988003566177/1000000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (427/512) (110926240803367/250000000000000) (24398230636453/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(427/512),(110926240803367/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(427/512),(24398230636453/62500000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (33921/29248) (441585115674119/250000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(33921/29248),(441585115674119/250000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (1711/2048) (444510121901767/1000000000000000) (391199611099817/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(1711/2048),(444510121901767/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1711/2048),(391199611099817/1000000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (8465/7704) (1563499164748027/1000000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(8465/7704),(1563499164748027/1000000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (1779/2048) (115699891502299/250000000000000) (410200830662001/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(1779/2048),(115699891502299/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1779/2048),(410200830662001/1000000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (8465/8096) (702841131200113/500000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(8465/8096),(702841131200113/500000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (227/256) (236391780046343/500000000000000) (105183938861729/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(227/256),(236391780046343/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(227/256),(105183938861729/250000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (3769/3424) (1569701299310393/1000000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(3769/3424),(1569701299310393/1000000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (891/1024) (463608213867351/1000000000000000) (411049745652443/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(891/1024),(463608213867351/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(891/1024),(411049745652443/1000000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (33921/32384) (1410987866236627/1000000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(33921/32384),(1410987866236627/1000000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (1819/2048) (94718820048577/200000000000000) (52699526589309/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(1819/2048),(94718820048577/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1819/2048),(52699526589309/125000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (16991/14624) (886861827321559/500000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(16991/14624),(886861827321559/500000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (857/1024) (445315424303073/1000000000000000) (392028389374591/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(857/1024),(445315424303073/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(857/1024),(392028389374591/1000000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (34043/29248) (1781137707867341/1000000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(34043/29248),(1781137707867341/1000000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (1717/2048) (223060435371051/500000000000000) (392858027576627/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(1717/2048),(223060435371051/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1717/2048),(392858027576627/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (16991/15408) (315185607336583/200000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(16991/15408),(315185607336583/200000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (1785/2048) (464417013244131/1000000000000000) (51487447597837/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(1785/2048),(464417013244131/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1785/2048),(51487447597837/125000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (16991/16192) (1416313495531711/1000000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(16991/16192),(1416313495531711/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (1823/2048) (474675062686359/1000000000000000) (422744974458723/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(1823/2048),(474675062686359/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1823/2048),(422744974458723/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (34043/30816) (316435894892149/200000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(34043/30816),(316435894892149/200000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (447/512) (116306491118759/250000000000000) (51593792349941/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(447/512),(116306491118759/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(447/512),(51593792349941/125000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (34043/32384) (355414806467381/250000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(34043/32384),(355414806467381/250000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (913/1024) (237742983322039/500000000000000) (21180383174953/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(913/1024),(237742983322039/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(913/1024),(21180383174953/50000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (8465/8488) (51051079632741/40000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(8465/8488),(51051079632741/40000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (29/32) (483603669712051/1000000000000000) (432287897199461/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(29/32),(483603669712051/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(29/32),(432287897199461/1000000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (1693/1776) (73044200391259/62500000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(1693/1776),(73044200391259/62500000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (237/256) (98890442729109/200000000000000) (55502013691851/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(237/256),(98890442729109/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(237/256),(55502013691851/125000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (33921/33952) (40027228025943/31250000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(33921/33952),(40027228025943/31250000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (1859/2048) (15138009811063/31250000000000) (433161318783499/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(1859/2048),(15138009811063/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1859/2048),(433161318783499/1000000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (11307/11840) (586364124277761/500000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(11307/11840),(586364124277761/500000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (475/512) (19821546551873/40000000000000) (445198886538781/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(475/512),(19821546551873/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(475/512),(445198886538781/1000000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (8465/9272) (43128051501169/40000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(8465/9272),(43128051501169/40000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (1939/2048) (253073531229329/500000000000000) (22841423202659/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(1939/2048),(253073531229329/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1939/2048),(22841423202659/50000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (8465/9664) (125153749132189/125000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(8465/9664),(125153749132189/125000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (31/32) (259211610774267/500000000000000) (11761837298513/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(31/32),(259211610774267/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(31/32),(11761837298513/25000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (33921/37088) (54087692105241/50000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(33921/37088),(54087692105241/50000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (971/1024) (506964271255391/1000000000000000) (228865242465331/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(971/1024),(506964271255391/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(971/1024),(228865242465331/500000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (33921/38656) (502197454847219/500000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(33921/38656),(502197454847219/500000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (1987/2048) (519243020310127/1000000000000000) (18855681274639/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(1987/2048),(519243020310127/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1987/2048),(18855681274639/40000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (16991/16976) (80342633830961/62500000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(16991/16976),(80342633830961/62500000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (931/1024) (485229118479107/1000000000000000) (434035733587631/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(931/1024),(485229118479107/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(931/1024),(434035733587631/1000000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (16991/17760) (1176763125608703/1000000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(16991/17760),(1176763125608703/1000000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (1903/2048) (496353693963807/1000000000000000) (111521793935343/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(1903/2048),(496353693963807/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1903/2048),(111521793935343/250000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (34043/33952) (645054791874393/500000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(34043/33952),(645054791874393/500000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (1865/2048) (243021041817713/500000000000000) (86982228914333/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(1865/2048),(243021041817713/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1865/2048),(86982228914333/200000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (34043/35520) (147601485627427/125000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(34043/35520),(147601485627427/125000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (953/1024) (49716888957131/100000000000000) (446976502468001/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(953/1024),(49716888957131/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(953/1024),(446976502468001/1000000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.tail (16991/18544) (271329525489187/250000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(16991/18544),(271329525489187/250000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (973/1024) (508054147658727/1000000000000000) (22946742879427/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(973/1024),(508054147658727/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(973/1024),(22946742879427/50000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.tail (16991/19328) (1007569830723349/1000000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(16991/19328),(1007569830723349/1000000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (995/1024) (130015748670201/250000000000000) (472311699537187/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(995/1024),(130015748670201/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(995/1024),(472311699537187/1000000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.tail (34043/37088) (217778821130521/200000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(34043/37088),(217778821130521/200000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (1949/2048) (101774350787491/200000000000000) (28739962491803/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(1949/2048),(101774350787491/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1949/2048),(28739962491803/62500000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.tail (34043/38656) (202150957553683/200000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(34043/38656),(202150957553683/200000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (997/1024) (521156567653309/1000000000000000) (473539683192031/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(997/1024),(521156567653309/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(997/1024),(473539683192031/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitM (.splitT (.splitM (.splitT (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitT (.splitM (.leaf (w4, w5)) (.leaf (w6, w7))) (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))))) (.splitM (.splitT (.leaf (w12, w13)) (.leaf (w14, w15))) (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w24, w25)) (.leaf (w26, w27))) (.splitM (.leaf (w28, w29)) (.leaf (w30, w31)))) (.splitT (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))) (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))))) (.splitM (.splitT (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitM (.leaf (w44, w45)) (.leaf (w46, w47)))) (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitM (.leaf (w52, w53)) (.leaf (w54, w55))))))) (.splitM (.splitT (.splitM (.splitT (.leaf (w56, w57)) (.leaf (w58, w59))) (.splitT (.splitM (.leaf (w60, w61)) (.leaf (w62, w63))) (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))))) (.splitM (.splitT (.leaf (w68, w69)) (.leaf (w70, w71))) (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87)))) (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95))))) (.splitM (.splitT (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))) (.splitM (.leaf (w100, w101)) (.leaf (w102, w103)))) (.splitT (.splitM (.leaf (w104, w105)) (.leaf (w106, w107))) (.splitM (.leaf (w108, w109)) (.leaf (w110, w111)))))))

private theorem verified_witnesses : tree_Lemma22Part0226.checkWitness ⟨(2101/6400),(4263/12800),(51/200),(151/400)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0226 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0226.AllLeaves (TimeAreaData Y) ⟨(2101/6400),(4263/12800),(51/200),(151/400)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0226 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0226
