import WitnessEndpoint
import Lemma22Part0008
import DenseClockReplay0120
import DenseClockReplay0132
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
import DenseClockReplay2232
import DenseClockReplay2244
import DenseClockReplay2256
import DenseClockReplay2280
import DenseClockReplay2292
import DenseClockReplay2304
import DenseClockReplay2316
import DenseClockReplay2340
import LensAreaReplay0769
import LensAreaReplay0833
import LensAreaReplay0897
import LensAreaReplay0961
import LensAreaReplay1025
import LensAreaReplay2945
import LensAreaReplay3009
import LensAreaReplay3073
import TailReplay0256
import TailReplay0320
import TailReplay0384
import TailReplay0448
import TailReplay0512
import TailReplay0576
import TailReplay1216
import TailReplay1280
import TailReplay1344
import TailReplay1408
import TailReplay1920
import TailReplay1984
import TailReplay2304
import TailReplay2368
import TailReplay2688
import TailReplay2752
import TailReplay3136
import TailReplay3200
import TailReplay3392
import TailReplay3456

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (327/65) (813598664740543617/200000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(327/65),(813598664740543617/200000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (201/512) (206263728105139/1000000000000000) (42529017938127/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(201/512),(206263728105139/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(201/512),(42529017938127/250000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (109/38) (26925171138941849/500000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(109/38),(26925171138941849/500000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (415/1024) (212982596072711/1000000000000000) (87930272073329/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(415/1024),(212982596072711/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(415/1024),(87930272073329/500000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (2105/416) (4313733123497183463/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(2105/416),(4313733123497183463/1000000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (809/2048) (103777729958223/500000000000000) (171218955045091/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(809/2048),(103777729958223/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(809/2048),(171218955045091/1000000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (10525/3648) (27840855429086239/500000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(10525/3648),(27840855429086239/500000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (417/1024) (214016681869691/1000000000000000) (22093302140361/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(417/1024),(214016681869691/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(417/1024),(22093302140361/125000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (327/212) (379723175158307/100000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(327/212),(379723175158307/100000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (857/2048) (27495608198221/125000000000000) (90925683791713/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0156 ⟨(857/2048),(27495608198221/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(857/2048),(90925683791713/500000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (10525/6784) (386613695397403/100000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(10525/6784),(386613695397403/100000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (431/1024) (221258449494417/1000000000000000) (18296369737159/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0156 ⟨(431/1024),(221258449494417/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(431/1024),(18296369737159/100000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (5293/1040) (4574317600850717477/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(5293/1040),(4574317600850717477/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (813/2048) (41717793452807/200000000000000) (172101881674117/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(813/2048),(41717793452807/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(813/2048),(172101881674117/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (5293/1824) (28787680755063009/500000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(5293/1824),(28787680755063009/500000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (839/2048) (53827361658027/250000000000000) (5557955057029/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(839/2048),(53827361658027/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(839/2048),(5557955057029/31250000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (819/160) (4850643494720857781/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(819/160),(4850643494720857781/1000000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (409/1024) (20988100475463/100000000000000) (34641264021107/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(409/1024),(20988100475463/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(409/1024),(34641264021107/200000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (3549/1216) (7441676544083577/125000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(3549/1216),(7441676544083577/125000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (211/512) (216602387455047/1000000000000000) (89481802542891/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(211/512),(216602387455047/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(211/512),(89481802542891/500000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (5293/2608) (5029238362441661/500000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(5293/2608),(5029238362441661/500000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (867/2048) (27819026827237/125000000000000) (184076954521607/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(867/2048),(27819026827237/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(867/2048),(184076954521607/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (5293/3392) (984073130422721/250000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(5293/3392),(984073130422721/250000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (7/16) (230059683607821/1000000000000000) (95276229054619/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(7/16),(230059683607821/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(7/16),(95276229054619/500000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (10647/5216) (80441508659841/7812500000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(10647/5216),(80441508659841/7812500000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (109/256) (223846162080329/1000000000000000) (185191145342471/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(109/256),(223846162080329/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(109/256),(185191145342471/1000000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (10647/6784) (4007721144071941/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(10647/6784),(4007721144071941/1000000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (901/2048) (46270942174359/200000000000000) (191672189526599/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(901/2048),(46270942174359/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(901/2048),(191672189526599/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (109/87) (265981702332869/125000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(109/87),(265981702332869/125000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (917/2048) (117750040316381/500000000000000) (39052385508569/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(917/2048),(117750040316381/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(917/2048),(39052385508569/200000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (327/310) (1431959912108751/1000000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(327/310),(1431959912108751/1000000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (475/1024) (244056210376111/1000000000000000) (202698268548979/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(475/1024),(244056210376111/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(475/1024),(202698268548979/1000000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (10525/8352) (1079581946931743/500000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(10525/8352),(1079581946931743/500000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (461/1024) (14799744600307/62500000000000) (98192902963151/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(461/1024),(14799744600307/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(461/1024),(98192902963151/500000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (2105/1984) (1449679446924207/1000000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(2105/1984),(1449679446924207/1000000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (239/512) (12280640114389/50000000000000) (204055147014747/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(239/512),(12280640114389/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(239/512),(204055147014747/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (327/359) (8388139040437/7812500000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(327/359),(8388139040437/7812500000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (493/1024) (25340017730853/100000000000000) (210862428107177/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(493/1024),(25340017730853/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(493/1024),(210862428107177/1000000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.lens (2975/2048) (801344483360859/1000000000000000) (862235060397559/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2232 ⟨(2975/2048),(801344483360859/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2975/2048),(862235060397559/1000000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (1/2) (65818761232807/250000000000000) (109770732868093/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(1/2),(65818761232807/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1/2),(109770732868093/500000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (10525/11488) (1085144818233201/1000000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(10525/11488),(1085144818233201/1000000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (31/64) (254958549364917/1000000000000000) (212228543195099/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0276 ⟨(31/64),(254958549364917/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(31/64),(212228543195099/1000000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.lens (1495/1024) (402930366167153/500000000000000) (870101493922601/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2244 ⟨(1495/1024),(402930366167153/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(1495/1024),(870101493922601/1000000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (515/1024) (2648353743017/10000000000000) (220917788350691/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(515/1024),(2648353743017/10000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(515/1024),(220917788350691/1000000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (5293/4176) (109546744185653/50000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(5293/4176),(109546744185653/50000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (927/2048) (47618388274007/200000000000000) (49377672136761/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0216 ⟨(927/2048),(47618388274007/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(927/2048),(49377672136761/250000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (5293/4960) (1467618248991087/1000000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(5293/4960),(1467618248991087/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (961/2048) (49382036992827/200000000000000) (102593516231819/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(961/2048),(49382036992827/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(961/2048),(102593516231819/500000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (1183/928) (2223173367391559/1000000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(1183/928),(2223173367391559/1000000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (933/2048) (239647433420801/1000000000000000) (39772376494681/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0216 ⟨(933/2048),(239647433420801/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(933/2048),(39772376494681/200000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (10647/9920) (742889515796617/500000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(10647/9920),(742889515796617/500000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (967/2048) (248467313196619/1000000000000000) (25818336129073/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(967/2048),(248467313196619/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(967/2048),(25818336129073/125000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (5293/5744) (548365111355899/500000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(5293/5744),(548365111355899/500000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (997/2048) (128128712320979/500000000000000) (53342044756901/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0276 ⟨(997/2048),(128128712320979/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(997/2048),(53342044756901/250000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.lens (1503/1024) (405343814294799/500000000000000) (878582355167673/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2256 ⟨(1503/1024),(405343814294799/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(1503/1024),(878582355167673/1000000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (259/512) (16649751257689/62500000000000) (222295766366499/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(259/512),(16649751257689/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(259/512),(222295766366499/1000000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (10647/11488) (69277457326379/62500000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(10647/11488),(69277457326379/62500000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (1003/2048) (257816354987699/1000000000000000) (214737200113827/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0288 ⟨(1003/2048),(257816354987699/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1003/2048),(214737200113827/1000000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.lens (3021/2048) (815221905123731/1000000000000000) (55413691563631/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2280 ⟨(3021/2048),(815221905123731/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3021/2048),(55413691563631/62500000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (521/1024) (267956984422963/1000000000000000) (44735082364611/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0324 ⟨(521/1024),(267956984422963/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(521/1024),(44735082364611/200000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (2677/520) (2571830857186329523/500000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(2677/520),(2571830857186329523/500000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (823/2048) (211173213623009/1000000000000000) (174311631102759/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(823/2048),(211173213623009/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(823/2048),(174311631102759/1000000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (2677/912) (30779026769372177/500000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(2677/912),(30779026769372177/500000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (849/2048) (3404617272761/15625000000000) (45018388284207/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(849/2048),(3404617272761/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(849/2048),(45018388284207/250000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (10769/2080) (5454380611706041393/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(10769/2080),(5454380611706041393/1000000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (827/2048) (212207104857579/1000000000000000) (3503930245777/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(827/2048),(212207104857579/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(827/2048),(3503930245777/20000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (10769/3648) (3182577485253993/50000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(10769/3648),(3182577485253993/50000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (427/1024) (219188801756551/1000000000000000) (45296103056521/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0156 ⟨(427/1024),(219188801756551/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(427/1024),(45296103056521/250000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (2677/1304) (10540182682970881/1000000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(2677/1304),(10540182682970881/1000000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (877/2048) (225140293007153/1000000000000000) (93153138080209/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(877/2048),(225140293007153/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(877/2048),(93153138080209/500000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (2677/1696) (4080445922180019/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(2677/1696),(4080445922180019/1000000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (453/1024) (58162482038513/250000000000000) (192792897980067/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(453/1024),(58162482038513/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(453/1024),(192792897980067/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (10769/5216) (674351172456161/62500000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(10769/5216),(674351172456161/62500000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (441/1024) (226434608525127/1000000000000000) (93711176659529/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0180 ⟨(441/1024),(226434608525127/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(441/1024),(93711176659529/500000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (10769/6784) (4154490376273703/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(10769/6784),(4154490376273703/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (911/2048) (233945336589199/1000000000000000) (193914589916679/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(911/2048),(233945336589199/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(911/2048),(193914589916679/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (1083/208) (5783869451256001161/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(1083/208),(5783869451256001161/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (13/32) (42699925002287/200000000000000) (176303409445857/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(13/32),(42699925002287/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(13/32),(176303409445857/1000000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (95/32) (16454060626317139/250000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(95/32),(16454060626317139/250000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (429/1024) (110111783962113/500000000000000) (91036879827183/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0156 ⟨(429/1024),(110111783962113/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(429/1024),(91036879827183/500000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (10891/2080) (766657761226254909/125000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(10891/2080),(766657761226254909/125000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (837/2048) (26849039957807/125000000000000) (35482239293091/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(837/2048),(26849039957807/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(837/2048),(35482239293091/200000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (10891/3648) (8506819153624159/125000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(10891/3648),(8506819153624159/125000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (863/2048) (221517187985973/1000000000000000) (36637254882201/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0156 ⟨(863/2048),(221517187985973/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(863/2048),(36637254882201/200000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (5415/2608) (5522478901579801/500000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(5415/2608),(5522478901579801/500000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (887/2048) (227729109762343/1000000000000000) (18853938317951/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0180 ⟨(887/2048),(227729109762343/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(887/2048),(18853938317951/100000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (5415/3392) (2114939226707073/500000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(5415/3392),(2114939226707073/500000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.tail (10891/5216) (226126790195333/20000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(10891/5216),(226126790195333/20000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.lens (223/512) (22902379784823/100000000000000) (94828686060267/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(223/512),(22902379784823/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(223/512),(94828686060267/500000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.tail (10891/6784) (134582329225307/31250000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(10891/6784),(134582329225307/31250000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (2677/2088) (2255886223831027/1000000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(2677/2088),(2255886223831027/1000000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (469/1024) (48188778749391/200000000000000) (24998624676261/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(469/1024),(48188778749391/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(469/1024),(24998624676261/125000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (2677/2480) (300832908317909/200000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(2677/2480),(300832908317909/200000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (243/512) (124882572796359/500000000000000) (41536181140121/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(243/512),(124882572796359/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(243/512),(41536181140121/200000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (10769/8352) (1144540216591733/500000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(10769/8352),(1144540216591733/500000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (943/2048) (48448110504127/200000000000000) (100558568765047/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(943/2048),(48448110504127/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(943/2048),(100558568765047/500000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (10769/9920) (304555511965887/200000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(10769/9920),(304555511965887/200000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (489/1024) (62830704209171/250000000000000) (26130422394739/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(489/1024),(62830704209171/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(489/1024),(26130422394739/125000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (2677/2872) (1120273422324189/1000000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(2677/2872),(1120273422324189/1000000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (1009/2048) (129687796350281/500000000000000) (54026955745293/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0288 ⟨(1009/2048),(129687796350281/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1009/2048),(54026955745293/250000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.lens (3037/2048) (820068237003263/1000000000000000) (895284888075669/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2292 ⟨(3037/2048),(820068237003263/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3037/2048),(895284888075669/1000000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (131/256) (134759134616331/500000000000000) (2813209210071/12500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0324 ⟨(131/256),(134759134616331/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(131/256),(2813209210071/12500000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (10769/11488) (1132233872677147/1000000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(10769/11488),(1132233872677147/1000000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (507/1024) (260675193707681/1000000000000000) (217251240825821/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(507/1024),(260675193707681/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(507/1024),(217251240825821/1000000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.lens (763/512) (824620930169303/1000000000000000) (903498194573167/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2304 ⟨(763/512),(824620930169303/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(763/512),(903498194573167/1000000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (527/1024) (10843195063467/40000000000000) (226439753445969/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(527/1024),(10843195063467/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(527/1024),(226439753445969/1000000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.tail (1805/1392) (290345384788779/125000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(1805/1392),(290345384788779/125000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (949/2048) (243796806612139/1000000000000000) (40494453638029/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(949/2048),(243796806612139/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(949/2048),(40494453638029/200000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.tail (1083/992) (1541620901573449/1000000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(1083/992),(1541620901573449/1000000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (983/2048) (252621104536053/1000000000000000) (52544989868157/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(983/2048),(252621104536053/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(983/2048),(52544989868157/250000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.tail (10891/8352) (2356941346293361/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(10891/8352),(2356941346293361/1000000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (477/1024) (245093906003049/1000000000000000) (101801343461217/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(477/1024),(245093906003049/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(477/1024),(101801343461217/500000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.tail (10891/9920) (390174354229769/250000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(10891/9920),(390174354229769/250000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (247/512) (50783920208319/200000000000000) (211317624950293/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0276 ⟨(247/512),(50783920208319/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(247/512),(211317624950293/1000000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.tail (5415/5744) (572161008594611/500000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(5415/5744),(572161008594611/500000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (255/512) (131117500078549/500000000000000) (43724966213821/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(255/512),(131117500078549/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(255/512),(43724966213821/200000000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.lens (767/512) (829487117900713/1000000000000000) (912355873254397/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2316 ⟨(767/512),(829487117900713/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(767/512),(912355873254397/1000000000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (265/512) (68160452130747/250000000000000) (113912236961091/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(265/512),(68160452130747/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(265/512),(113912236961091/500000000000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.tail (10891/11488) (57826960958507/50000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(10891/11488),(57826960958507/50000000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.lens (513/1024) (65948779921303/250000000000000) (110000028374421/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(513/1024),(65948779921303/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(513/1024),(110000028374421/500000000000000)⟩ (by decide +kernel))
private def w120 := EndpointWitness.lens (3083/2048) (834058626644909/1000000000000000) (184150477176563/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2340 ⟨(3083/2048),(834058626644909/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3083/2048),(184150477176563/200000000000000)⟩ (by decide +kernel))
private def w121 := EndpointWitness.lens (533/1024) (137102033541523/500000000000000) (45842182091929/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(533/1024),(137102033541523/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(533/1024),(45842182091929/200000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitM (.leaf (w4, w5)) (.leaf (w6, w7)))) (.splitT (.leaf (w8, w9)) (.leaf (w10, w11)))) (.splitM (.splitT (.splitM (.leaf (w12, w13)) (.leaf (w14, w15))) (.splitM (.leaf (w16, w17)) (.leaf (w18, w19)))) (.splitT (.splitM (.leaf (w20, w21)) (.leaf (w22, w23))) (.splitM (.leaf (w24, w25)) (.leaf (w26, w27)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w28, w29)) (.leaf (w30, w31))) (.splitM (.leaf (w32, w33)) (.leaf (w34, w35)))) (.splitT (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))) (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))))) (.splitM (.splitT (.splitM (.leaf (w44, w45)) (.leaf (w46, w47))) (.splitM (.leaf (w48, w49)) (.leaf (w50, w51)))) (.splitT (.splitM (.leaf (w52, w53)) (.leaf (w54, w55))) (.splitM (.leaf (w56, w57)) (.leaf (w58, w59))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w60, w61)) (.leaf (w62, w63))) (.splitM (.leaf (w64, w65)) (.leaf (w66, w67)))) (.splitT (.splitM (.leaf (w68, w69)) (.leaf (w70, w71))) (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))))) (.splitM (.splitT (.splitM (.leaf (w76, w77)) (.leaf (w78, w79))) (.splitM (.leaf (w80, w81)) (.leaf (w82, w83)))) (.splitT (.splitM (.leaf (w84, w85)) (.leaf (w86, w29))) (.splitM (.leaf (w87, w88)) (.leaf (w89, w33)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w90, w91)) (.leaf (w92, w93))) (.splitM (.leaf (w94, w95)) (.leaf (w96, w97)))) (.splitT (.splitM (.leaf (w98, w99)) (.leaf (w100, w101))) (.splitM (.leaf (w102, w103)) (.leaf (w104, w105))))) (.splitM (.splitT (.splitM (.leaf (w106, w107)) (.leaf (w108, w109))) (.splitM (.leaf (w110, w111)) (.leaf (w112, w113)))) (.splitT (.splitM (.leaf (w114, w115)) (.leaf (w116, w117))) (.splitM (.leaf (w118, w119)) (.leaf (w120, w121)))))))

private theorem verified_witnesses : tree_Lemma22Part0008.checkWitness ⟨(327/1600),(1369/6400),(1/100),(51/200)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0008 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0008.AllLeaves (TimeAreaData Y) ⟨(327/1600),(1369/6400),(1/100),(51/200)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0008 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0008
