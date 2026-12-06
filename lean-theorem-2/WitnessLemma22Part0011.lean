import WitnessEndpoint
import Lemma22Part0011
import DenseClockReplay0144
import DenseClockReplay0156
import DenseClockReplay0168
import DenseClockReplay0180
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
import DenseClockReplay2352
import DenseClockReplay2364
import DenseClockReplay2388
import DenseClockReplay2400
import DenseClockReplay2412
import DenseClockReplay2424
import DenseClockReplay2436
import DenseClockReplay2460
import LensAreaReplay0833
import LensAreaReplay0897
import LensAreaReplay0961
import LensAreaReplay1025
import LensAreaReplay1089
import LensAreaReplay3073
import LensAreaReplay3137
import LensAreaReplay3201
import TailReplay0640
import TailReplay0704
import TailReplay0768
import TailReplay0832
import TailReplay1408
import TailReplay1472
import TailReplay1536
import TailReplay1600
import TailReplay1984
import TailReplay2048
import TailReplay2368
import TailReplay2432
import TailReplay2752
import TailReplay2816
import TailReplay3200
import TailReplay3456

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (1369/260) (6503760878304892293/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(1369/260),(6503760878304892293/1000000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (841/2048) (21582660177143/100000000000000) (89149035476813/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(841/2048),(21582660177143/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(841/2048),(89149035476813/500000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (1369/456) (17592246377583651/250000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(1369/456),(17592246377583651/250000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (217/512) (222810989487271/1000000000000000) (92149858894961/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(217/512),(222810989487271/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(217/512),(92149858894961/500000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (11013/2080) (1724160199857029271/250000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(11013/2080),(1724160199857029271/250000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (423/1024) (217119613331601/1000000000000000) (179407475381863/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(423/1024),(217119613331601/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(423/1024),(179407475381863/1000000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (3671/1216) (909526601602181/12500000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(3671/1216),(909526601602181/12500000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (873/2048) (44820994710501/200000000000000) (185414096103549/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(873/2048),(44820994710501/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(873/2048),(185414096103549/1000000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (1369/652) (5786953440127259/500000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(1369/652),(5786953440127259/500000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (7/16) (230059683607821/1000000000000000) (95276229054619/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(7/16),(230059683607821/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(7/16),(95276229054619/500000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (1369/848) (2192391722851007/500000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(1369/848),(2192391722851007/500000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (927/2048) (47618388274007/200000000000000) (49377672136761/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0216 ⟨(927/2048),(47618388274007/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(927/2048),(49377672136761/250000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (11013/5216) (1480975787489513/125000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(11013/5216),(1480975787489513/125000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (901/2048) (46270942174359/200000000000000) (191672189526599/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(901/2048),(46270942174359/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(901/2048),(191672189526599/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (11013/6784) (111608761484829/25000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(11013/6784),(111608761484829/25000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (233/512) (23938816506861/100000000000000) (198636581929877/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0216 ⟨(233/512),(23938816506861/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(233/512),(198636581929877/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (5537/1040) (7313253855165132863/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(5537/1040),(7313253855165132863/1000000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (851/2048) (218412802518127/1000000000000000) (36103557419499/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(851/2048),(218412802518127/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(851/2048),(36103557419499/200000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (5537/1824) (37618328950921889/500000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(5537/1824),(37618328950921889/500000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (439/1024) (14087446331711/62500000000000) (46632353920397/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0180 ⟨(439/1024),(14087446331711/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(439/1024),(46632353920397/250000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (2227/416) (62040269755123187/8000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(2227/416),(62040269755123187/8000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (855/2048) (109723741255453/500000000000000) (45351673479881/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0156 ⟨(855/2048),(109723741255453/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(855/2048),(45351673479881/250000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (11135/3648) (77795342685245547/1000000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(11135/3648),(77795342685245547/1000000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (441/1024) (226434608525127/1000000000000000) (93711176659529/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0180 ⟨(441/1024),(226434608525127/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(441/1024),(93711176659529/500000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (5537/2608) (12128187618288907/1000000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(5537/2608),(12128187618288907/1000000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (453/1024) (58162482038513/250000000000000) (192792897980067/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(453/1024),(58162482038513/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(453/1024),(192792897980067/1000000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (5537/3392) (4545361309421057/1000000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(5537/3392),(4545361309421057/1000000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (937/2048) (240684585842539/1000000000000000) (199763492618489/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(937/2048),(240684585842539/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(937/2048),(199763492618489/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (11135/5216) (12415204231137453/1000000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(11135/5216),(12415204231137453/1000000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (911/2048) (233945336589199/1000000000000000) (193914589916679/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(911/2048),(233945336589199/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(911/2048),(193914589916679/1000000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (11135/6784) (925568439176269/200000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(11135/6784),(925568439176269/200000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (471/1024) (48396240967031/200000000000000) (20089142717559/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(471/1024),(48396240967031/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(471/1024),(20089142717559/100000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (1369/1044) (2391622529969113/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(1369/1044),(2391622529969113/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (959/2048) (7699725234713/31250000000000) (20473415198061/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(959/2048),(7699725234713/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(959/2048),(20473415198061/100000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (1369/1240) (790004995615917/500000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(1369/1240),(790004995615917/500000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (497/1024) (127739037051817/500000000000000) (106342132732539/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0276 ⟨(497/1024),(127739037051817/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(497/1024),(106342132732539/500000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (3671/2784) (606703507371023/250000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(3671/2784),(606703507371023/250000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (965/2048) (24794823773333/100000000000000) (206093300562499/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(965/2048),(24794823773333/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(965/2048),(206093300562499/1000000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (11013/9920) (319912309116337/200000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(11013/9920),(319912309116337/200000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (999/2048) (8024282314461/31250000000000) (213824342142921/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0288 ⟨(999/2048),(8024282314461/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(999/2048),(213824342142921/1000000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (1369/1436) (1168886856484819/1000000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(1369/1436),(1168886856484819/1000000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (1031/2048) (132547729954057/500000000000000) (221147336070327/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(1031/2048),(132547729954057/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1031/2048),(221147336070327/1000000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.lens (1549/1024) (419319692977539/500000000000000) (929240009598461/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2352 ⟨(1549/1024),(419319692977539/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1549/1024),(929240009598461/1000000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (67/128) (275766654311773/1000000000000000) (4611981506623/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0348 ⟨(67/128),(275766654311773/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(67/128),(4611981506623/20000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (11013/11488) (118136632170877/100000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(11013/11488),(118136632170877/100000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (1037/2048) (266656158668299/1000000000000000) (11126279557781/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(1037/2048),(266656158668299/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1037/2048),(11126279557781/50000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.lens (3113/2048) (843229492824741/1000000000000000) (937820399198307/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2364 ⟨(3113/2048),(843229492824741/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3113/2048),(937820399198307/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (1077/2048) (69267265719949/250000000000000) (231757208533211/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0348 ⟨(1077/2048),(69267265719949/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1077/2048),(231757208533211/1000000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (5537/4176) (2462523353874277/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(5537/4176),(2462523353874277/1000000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (485/1024) (249245987947367/1000000000000000) (51806772741699/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(485/1024),(249245987947367/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(485/1024),(51806772741699/250000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (5537/4960) (323871007436971/200000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(5537/4960),(323871007436971/200000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (1005/2048) (16146004165047/62500000000000) (840601155639/3906250000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0288 ⟨(1005/2048),(16146004165047/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1005/2048),(840601155639/3906250000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (11135/8352) (156172382666703/62500000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(11135/8352),(156172382666703/62500000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (975/2048) (125271971981337/500000000000000) (208361949040761/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(975/2048),(125271971981337/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(975/2048),(208361949040761/1000000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (2227/1984) (1639393459851119/1000000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(2227/1984),(1639393459851119/1000000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (505/1024) (259635495676907/1000000000000000) (216336416685009/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0288 ⟨(505/1024),(259635495676907/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(505/1024),(216336416685009/1000000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (5537/5744) (1193979022285153/1000000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(5537/5744),(1193979022285153/1000000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (1043/2048) (268217176245387/1000000000000000) (55976378923171/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0324 ⟨(1043/2048),(268217176245387/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1043/2048),(55976378923171/250000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.lens (3129/2048) (424068010292017/500000000000000) (236769242577761/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2388 ⟨(3129/2048),(424068010292017/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3129/2048),(236769242577761/250000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (1083/2048) (278632257990537/1000000000000000) (116574287025723/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0360 ⟨(1083/2048),(278632257990537/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1083/2048),(116574287025723/500000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (11135/11488) (241345276136701/200000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(11135/11488),(241345276136701/200000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (131/256) (134759134616331/500000000000000) (2813209210071/12500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0324 ⟨(131/256),(134759134616331/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(131/256),(2813209210071/12500000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.lens (393/256) (106593219794169/125000000000000) (191170896034689/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2400 ⟨(393/256),(106593219794169/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(393/256),(191170896034689/200000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (1089/2048) (280195787583039/1000000000000000) (234541702937951/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0360 ⟨(1089/2048),(280195787583039/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1089/2048),(234541702937951/1000000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (2799/520) (8223500671511067699/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(2799/520),(8223500671511067699/1000000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (215/512) (44148198849617/200000000000000) (18251865452563/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0156 ⟨(215/512),(44148198849617/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(215/512),(18251865452563/100000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (933/304) (80441044462801497/1000000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(933/304),(80441044462801497/1000000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (887/2048) (227729109762343/1000000000000000) (18853938317951/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0180 ⟨(887/2048),(227729109762343/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(887/2048),(18853938317951/100000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (11257/2080) (4360133414072302109/500000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(11257/2080),(4360133414072302109/500000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (865/2048) (22203468675081/100000000000000) (183631539974787/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(865/2048),(22203468675081/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(865/2048),(183631539974787/1000000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (11257/3648) (83176722550688833/1000000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(11257/3648),(83176722550688833/1000000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (223/512) (22902379784823/100000000000000) (94828686060267/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(223/512),(22902379784823/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(223/512),(94828686060267/500000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (2799/1304) (79431332277349/6250000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(2799/1304),(79431332277349/6250000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (229/512) (117620468656613/500000000000000) (97518635900883/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(229/512),(117620468656613/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(229/512),(97518635900883/500000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (2799/1696) (29448873714381/6250000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(2799/1696),(29448873714381/6250000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (947/2048) (243278023191233/1000000000000000) (202020392183049/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(947/2048),(243278023191233/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(947/2048),(202020392183049/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (11257/5216) (13009775159975831/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(11257/5216),(13009775159975831/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (921/2048) (118268365731757/500000000000000) (196160950119091/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(921/2048),(118268365731757/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(921/2048),(196160950119091/1000000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (11257/6784) (239866063213271/50000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(11257/6784),(239866063213271/50000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (119/256) (244575042056999/1000000000000000) (50787598560511/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(119/256),(244575042056999/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(119/256),(50787598560511/250000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (5659/1040) (9247041690831169071/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(5659/1040),(9247041690831169071/1000000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (869/2048) (139418607287/625000000000) (18452251845557/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(869/2048),(139418607287/625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(869/2048),(18452251845557/100000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (5659/1824) (10750679613368147/125000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(5659/1824),(10750679613368147/125000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (897/2048) (7197458559799/31250000000000) (47694081634667/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(897/2048),(7197458559799/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(897/2048),(47694081634667/250000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (11379/2080) (245140950721805431/25000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(11379/2080),(245140950721805431/25000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (437/1024) (224363792372263/1000000000000000) (46409271128787/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(437/1024),(224363792372263/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(437/1024),(46409271128787/250000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (3793/1216) (88930351554146507/1000000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(3793/1216),(88930351554146507/1000000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (451/1024) (3618964673289/15625000000000) (191896252848361/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(451/1024),(3618964673289/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(451/1024),(191896252848361/1000000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (5659/2608) (13317654763908353/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(5659/2608),(13317654763908353/1000000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (463/1024) (4756654403577/20000000000000) (197285631370993/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0216 ⟨(463/1024),(4756654403577/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(463/1024),(197285631370993/1000000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (5659/3392) (2442187129101309/500000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(5659/3392),(2442187129101309/500000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (957/2048) (30734032822517/125000000000000) (204281439973197/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(957/2048),(30734032822517/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(957/2048),(204281439973197/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (11379/5216) (13632820416166187/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(11379/5216),(13632820416166187/1000000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (931/2048) (59782226149857/250000000000000) (198411322078519/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0216 ⟨(931/2048),(59782226149857/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(931/2048),(198411322078519/1000000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (11379/6784) (4973006930326031/1000000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(11379/6784),(4973006930326031/1000000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (963/2048) (15464324688359/62500000000000) (51410020462161/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(963/2048),(15464324688359/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(963/2048),(51410020462161/250000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (311/232) (63388151687701/25000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(311/232),(63388151687701/25000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (245/512) (25184210693377/100000000000000) (104748940748173/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(245/512),(25184210693377/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(245/512),(104748940748173/500000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (2799/2480) (1659679844436623/1000000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(2799/2480),(1659679844436623/1000000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (127/256) (261195094528987/1000000000000000) (217708923261747/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(127/256),(261195094528987/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(127/256),(217708923261747/1000000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (11257/8352) (643208758452219/250000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(11257/8352),(643208758452219/250000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (493/1024) (25340017730853/100000000000000) (210862428107177/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(493/1024),(25340017730853/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(493/1024),(210862428107177/1000000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (11257/9920) (1680217259302307/1000000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(11257/9920),(1680217259302307/1000000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (1021/2048) (4101484348161/15625000000000) (43770784290909/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(1021/2048),(4101484348161/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1021/2048),(43770784290909/200000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.tail (2799/2872) (304902458640043/250000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(2799/2872),(304902458640043/250000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (527/1024) (10843195063467/40000000000000) (226439753445969/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(527/1024),(10843195063467/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(527/1024),(226439753445969/1000000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.lens (3159/2048) (85736514880729/100000000000000) (482365032969323/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2412 ⟨(3159/2048),(85736514880729/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3159/2048),(482365032969323/500000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (1095/2048) (281759653715809/1000000000000000) (5898415191281/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0372 ⟨(1095/2048),(281759653715809/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1095/2048),(5898415191281/25000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.tail (11257/11488) (1232630836920447/1000000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(11257/11488),(1232630836920447/1000000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (265/512) (68160452130747/250000000000000) (113912236961091/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(265/512),(68160452130747/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(265/512),(113912236961091/500000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.lens (1587/1024) (215498573506501/250000000000000) (121713192433647/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2424 ⟨(1587/1024),(215498573506501/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(1587/1024),(121713192433647/125000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (1101/2048) (283323858450963/1000000000000000) (237333300699267/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0372 ⟨(1101/2048),(283323858450963/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1101/2048),(237333300699267/1000000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.tail (5659/4176) (261069298242319/100000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(5659/4176),(261069298242319/100000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (991/2048) (50939759930749/200000000000000) (212000747928467/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0276 ⟨(991/2048),(50939759930749/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(991/2048),(212000747928467/1000000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.tail (5659/4960) (1701008810778001/1000000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(5659/4960),(1701008810778001/1000000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (1027/2048) (264055170186711/1000000000000000) (220229420868959/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(1027/2048),(264055170186711/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1027/2048),(220229420868959/1000000000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.tail (3793/2784) (264910799134431/100000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(3793/2784),(264910799134431/100000000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (249/512) (25599763265943/100000000000000) (5328504093663/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0276 ⟨(249/512),(25599763265943/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(249/512),(5328504093663/25000000000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.tail (11379/9920) (861028821816131/500000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(11379/9920),(861028821816131/500000000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.lens (129/256) (132677777157101/500000000000000) (221376929828881/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(129/256),(132677777157101/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(129/256),(221376929828881/1000000000000000)⟩ (by decide +kernel))
private def w120 := EndpointWitness.tail (5659/5744) (1245790856282439/1000000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(5659/5744),(1245790856282439/1000000000000000)⟩ (by decide +kernel))
private def w121 := EndpointWitness.lens (1065/2048) (10957746715497/40000000000000) (45795943602447/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(1065/2048),(10957746715497/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1065/2048),(45795943602447/200000000000000)⟩ (by decide +kernel))
private def w122 := EndpointWitness.lens (3189/2048) (433316648700057/500000000000000) (98278275399613/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2436 ⟨(3189/2048),(433316648700057/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3189/2048),(98278275399613/100000000000000)⟩ (by decide +kernel))
private def w123 := EndpointWitness.lens (1107/2048) (56977680770849/200000000000000) (59682948659963/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0384 ⟨(1107/2048),(56977680770849/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1107/2048),(59682948659963/250000000000000)⟩ (by decide +kernel))
private def w124 := EndpointWitness.tail (11379/11488) (1259091376842699/1000000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(11379/11488),(1259091376842699/1000000000000000)⟩ (by decide +kernel))
private def w125 := EndpointWitness.lens (1071/2048) (68876550048971/250000000000000) (230367593973763/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0348 ⟨(1071/2048),(68876550048971/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1071/2048),(230367593973763/1000000000000000)⟩ (by decide +kernel))
private def w126 := EndpointWitness.lens (801/512) (435641131827673/500000000000000) (495981802637359/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2460 ⟨(801/512),(435641131827673/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3201 ⟨(801/512),(495981802637359/500000000000000)⟩ (by decide +kernel))
private def w127 := EndpointWitness.lens (1113/2048) (286453291995057/1000000000000000) (240132102081089/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0384 ⟨(1113/2048),(286453291995057/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1113/2048),(240132102081089/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitM (.leaf (w4, w5)) (.leaf (w6, w7)))) (.splitT (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))) (.splitM (.leaf (w12, w13)) (.leaf (w14, w15))))) (.splitM (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23)))) (.splitT (.splitM (.leaf (w24, w25)) (.leaf (w26, w27))) (.splitM (.leaf (w28, w29)) (.leaf (w30, w31)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))) (.splitM (.leaf (w36, w37)) (.leaf (w38, w39)))) (.splitT (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitM (.leaf (w44, w45)) (.leaf (w46, w47))))) (.splitM (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitM (.leaf (w52, w53)) (.leaf (w54, w55)))) (.splitT (.splitM (.leaf (w56, w57)) (.leaf (w58, w59))) (.splitM (.leaf (w60, w61)) (.leaf (w62, w63))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71)))) (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79))))) (.splitM (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87)))) (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))) (.splitM (.leaf (w100, w101)) (.leaf (w102, w103)))) (.splitT (.splitM (.leaf (w104, w105)) (.leaf (w106, w107))) (.splitM (.leaf (w108, w109)) (.leaf (w110, w111))))) (.splitM (.splitT (.splitM (.leaf (w112, w113)) (.leaf (w114, w115))) (.splitM (.leaf (w116, w117)) (.leaf (w118, w119)))) (.splitT (.splitM (.leaf (w120, w121)) (.leaf (w122, w123))) (.splitM (.leaf (w124, w125)) (.leaf (w126, w127)))))))

private theorem verified_witnesses : tree_Lemma22Part0011.checkWitness ⟨(1369/6400),(143/640),(1/100),(51/200)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0011 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0011.AllLeaves (TimeAreaData Y) ⟨(1369/6400),(143/640),(1/100),(51/200)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0011 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0011
