import WitnessEndpoint
import Lemma22Part0218
import DenseClockReplay0552
import DenseClockReplay0564
import DenseClockReplay0576
import DenseClockReplay0588
import DenseClockReplay0600
import DenseClockReplay0612
import DenseClockReplay0624
import DenseClockReplay0636
import DenseClockReplay0648
import DenseClockReplay0660
import DenseClockReplay0672
import DenseClockReplay0684
import DenseClockReplay0696
import DenseClockReplay0708
import DenseClockReplay0720
import DenseClockReplay0732
import DenseClockReplay0744
import DenseClockReplay0756
import DenseClockReplay0768
import DenseClockReplay0780
import DenseClockReplay0792
import DenseClockReplay0804
import DenseClockReplay0816
import DenseClockReplay0828
import DenseClockReplay0840
import DenseClockReplay0852
import DenseClockReplay0864
import DenseClockReplay0876
import DenseClockReplay0888
import LensAreaReplay1281
import LensAreaReplay1345
import LensAreaReplay1409
import LensAreaReplay1473
import LensAreaReplay1537
import LensAreaReplay1601
import TailReplay1856
import TailReplay1920
import TailReplay2112
import TailReplay2176
import TailReplay2368
import TailReplay2432
import TailReplay2688
import TailReplay2944
import TailReplay3008
import TailReplay3200
import TailReplay3264
import TailReplay3392

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (85/19) (66753237765417007/50000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(85/19),(66753237765417007/50000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (1287/2048) (165996789301431/500000000000000) (281588475722269/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0552 ⟨(1287/2048),(165996789301431/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1287/2048),(281588475722269/1000000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (16381/3648) (8627926784848377/6250000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(16381/3648),(8627926784848377/6250000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (323/512) (166653505034203/500000000000000) (70701422495297/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0552 ⟨(323/512),(166653505034203/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(323/512),(70701422495297/250000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (510/163) (22663166942483621/250000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(510/163),(22663166942483621/250000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (1329/2048) (21439706494109/62500000000000) (3648271856353/12500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0588 ⟨(1329/2048),(21439706494109/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1329/2048),(3648271856353/12500000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (255/106) (21342222960545831/1000000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(255/106),(21342222960545831/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (687/1024) (22180543625601/62500000000000) (302995097727237/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0636 ⟨(687/1024),(22180543625601/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(687/1024),(302995097727237/1000000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (16381/5216) (46398992985729579/500000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(16381/5216),(46398992985729579/500000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (667/1024) (344351157889473/1000000000000000) (146546114480351/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0600 ⟨(667/1024),(344351157889473/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(667/1024),(146546114480351/500000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (16381/6784) (21729502507535929/1000000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(16381/6784),(21729502507535929/1000000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (1379/2048) (356207248554009/1000000000000000) (76060116424063/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0636 ⟨(1379/2048),(356207248554009/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1379/2048),(76060116424063/250000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (8221/1824) (1427415921140300363/1000000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(8221/1824),(1427415921140300363/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (1297/2048) (334620725201817/1000000000000000) (284024452376023/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0564 ⟨(1297/2048),(334620725201817/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1297/2048),(284024452376023/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (5501/1216) (1475960174684529793/1000000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(5501/1216),(1475960174684529793/1000000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (651/1024) (335934725275977/1000000000000000) (285244771263623/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0564 ⟨(651/1024),(335934725275977/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(651/1024),(285244771263623/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (8221/2608) (11874259208529227/125000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(8221/2608),(11874259208529227/125000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1339/2048) (172833653151223/500000000000000) (294324328746093/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0600 ⟨(1339/2048),(172833653151223/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1339/2048),(294324328746093/1000000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (8221/3392) (11061904846975981/500000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(8221/3392),(11061904846975981/500000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (173/256) (357526105237199/1000000000000000) (305487531893257/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0648 ⟨(173/256),(357526105237199/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(173/256),(305487531893257/1000000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (16503/5216) (97242132333143851/1000000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(16503/5216),(97242132333143851/1000000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (21/32) (346983750436401/1000000000000000) (295558056494261/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0612 ⟨(21/32),(346983750436401/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(21/32),(295558056494261/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (16503/6784) (11262636022257239/500000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(16503/6784),(11262636022257239/500000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (1389/2048) (179422634686047/500000000000000) (153368152629083/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0648 ⟨(1389/2048),(179422634686047/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1389/2048),(153368152629083/500000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (170/87) (8648731229075281/1000000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(170/87),(8648731229075281/1000000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (1421/2048) (367295287721251/1000000000000000) (7869236971783/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(1421/2048),(367295287721251/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1421/2048),(7869236971783/25000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (32701/16704) (1742425937005143/200000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(32701/16704),(1742425937005143/200000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (89/128) (92022034439677/250000000000000) (315526278006297/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(89/128),(92022034439677/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(89/128),(315526278006297/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (51/31) (1165785226318541/250000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(51/31),(1165785226318541/250000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (23/32) (380789506550221/1000000000000000) (327723584464997/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0732 ⟨(23/32),(380789506550221/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(23/32),(327723584464997/1000000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (16381/8352) (8775992875526267/1000000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(16381/8352),(8775992875526267/1000000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (713/1024) (92154192010283/250000000000000) (316031166637087/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(713/1024),(92154192010283/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(713/1024),(316031166637087/1000000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (3647/1856) (353612968290249/40000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(3647/1856),(353612968290249/40000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (1429/2048) (184704904532221/500000000000000) (39598629359467/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(1429/2048),(184704904532221/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1429/2048),(39598629359467/125000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (16381/9920) (4720844118137651/1000000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(16381/9920),(4720844118137651/1000000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (1477/2048) (191057149686299/500000000000000) (41125488304743/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0732 ⟨(1477/2048),(191057149686299/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1477/2048),(41125488304743/125000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (510/359) (372004525118999/125000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(510/359),(372004525118999/125000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (763/1024) (197557534035757/500000000000000) (683304155479/2000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0780 ⟨(763/1024),(197557534035757/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(763/1024),(683304155479/2000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (5/4) (2115659648584773/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(5/4),(2115659648584773/1000000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (1585/2048) (410813244738279/1000000000000000) (22320897020931/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(1585/2048),(410813244738279/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1585/2048),(22320897020931/62500000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (16381/11488) (1503904728026373/500000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(16381/11488),(1503904728026373/500000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (383/512) (396709255060077/1000000000000000) (17160684612641/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(383/512),(396709255060077/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(383/512),(17160684612641/50000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (16381/13056) (21355217948107/10000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(16381/13056),(21355217948107/10000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (1591/2048) (412412457060257/1000000000000000) (573959845081/1600000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(1591/2048),(412412457060257/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1591/2048),(573959845081/1600000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (8221/4176) (1781025422373379/200000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(8221/4176),(1781025422373379/200000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (1431/2048) (92484641734439/250000000000000) (158647319047819/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(1431/2048),(92484641734439/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1431/2048),(158647319047819/500000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (32945/16704) (4485202523082587/500000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(32945/16704),(4485202523082587/500000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (717/1024) (370731799748291/1000000000000000) (39756697625499/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(717/1024),(370731799748291/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(717/1024),(39756697625499/125000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (8221/4960) (4779261369208943/1000000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(8221/4960),(4779261369208943/1000000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (1483/2048) (383704489549729/1000000000000000) (330542775526977/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(1483/2048),(383704489549729/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1483/2048),(330542775526977/1000000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (5501/2784) (72289291938379/8000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(5501/2784),(72289291938379/8000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (1437/2048) (92881287004113/250000000000000) (31881317139531/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(1437/2048),(92881287004113/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1437/2048),(31881317139531/100000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (16503/9920) (4838401494227637/1000000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(16503/9920),(4838401494227637/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (93/128) (385030015288399/1000000000000000) (331827246735447/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(93/128),(385030015288399/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(93/128),(331827246735447/1000000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (8221/5744) (3039921934090147/1000000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(8221/5744),(3039921934090147/1000000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (769/1024) (199151971199107/500000000000000) (86194542731123/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(769/1024),(199151971199107/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(769/1024),(86194542731123/250000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (8221/6528) (215557040999583/100000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(8221/6528),(215557040999583/100000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (1597/2048) (103503048416087/250000000000000) (72063698930391/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(1597/2048),(103503048416087/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1597/2048),(72063698930391/200000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (16503/11488) (1536188628366417/500000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(16503/11488),(1536188628366417/500000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (1543/2048) (199816616230727/500000000000000) (173042051849799/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0804 ⟨(1543/2048),(199816616230727/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1543/2048),(173042051849799/500000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (5501/4352) (108790362237007/50000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(5501/4352),(108790362237007/50000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (801/1024) (415345709773911/1000000000000000) (90412205893239/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(801/1024),(415345709773911/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(801/1024),(90412205893239/250000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (4141/912) (61046213790708247/40000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(4141/912),(61046213790708247/40000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (653/1024) (21061633209339/62500000000000) (286222152684529/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0564 ⟨(653/1024),(21061633209339/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(653/1024),(286222152684529/1000000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (875/192) (1578057576560865291/1000000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(875/192),(1578057576560865291/1000000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (1311/2048) (338300647531623/1000000000000000) (143722647209843/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0576 ⟨(1311/2048),(338300647531623/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1311/2048),(143722647209843/500000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (4141/1304) (24885847968057823/250000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(4141/1304),(24885847968057823/250000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (1349/2048) (2786403932683/8000000000000) (296793420868591/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0612 ⟨(1349/2048),(2786403932683/8000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1349/2048),(296793420868591/1000000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (4141/1696) (11467009699014241/500000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(4141/1696),(11467009699014241/500000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (697/1024) (180082371137007/500000000000000) (38498349345813/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0660 ⟨(697/1024),(180082371137007/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(697/1024),(38498349345813/125000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (16625/5216) (101899111297576237/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(16625/5216),(101899111297576237/1000000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (1353/2048) (349354099226441/1000000000000000) (74445724145559/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0612 ⟨(1353/2048),(349354099226441/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1353/2048),(74445724145559/250000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (16625/6784) (23350183949375819/1000000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(16625/6784),(23350183949375819/1000000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (1399/2048) (361484525260709/1000000000000000) (61847801885931/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0660 ⟨(1399/2048),(361484525260709/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1399/2048),(61847801885931/200000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (2781/608) (407931231161828579/250000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(2781/608),(407931231161828579/250000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (329/512) (16980772611519/50000000000000) (288670016216107/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0576 ⟨(329/512),(16980772611519/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(329/512),(288670016216107/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (16747/3648) (843608708979365931/500000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(16747/3648),(843608708979365931/500000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (1321/2048) (340930546727003/1000000000000000) (144948163276117/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0588 ⟨(1321/2048),(340930546727003/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1321/2048),(144948163276117/500000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (8343/2608) (104310579416093677/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(8343/2608),(104310579416093677/1000000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (679/1024) (14026855130833/40000000000000) (299021228823303/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0624 ⟨(679/1024),(14026855130833/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(679/1024),(299021228823303/1000000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (8343/3392) (4754780058453769/200000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(8343/3392),(4754780058453769/200000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (351/512) (362804619652373/1000000000000000) (155246479147549/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0660 ⟨(351/512),(362804619652373/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(351/512),(155246479147549/500000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (16747/5216) (53389557767321223/500000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(16747/5216),(53389557767321223/500000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (1363/2048) (35198895796589/100000000000000) (300261222128349/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0624 ⟨(1363/2048),(35198895796589/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1363/2048),(300261222128349/1000000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (16747/6784) (12102652731389873/500000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(16747/6784),(12102652731389873/500000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (1409/2048) (364125026771649/1000000000000000) (6234973008933/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0672 ⟨(1409/2048),(364125026771649/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1409/2048),(6234973008933/20000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (4141/2088) (916912397646399/100000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(4141/2088),(916912397646399/100000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (721/1024) (372847652488653/1000000000000000) (320080599712067/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0708 ⟨(721/1024),(372847652488653/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(721/1024),(320080599712067/1000000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (4141/2480) (2449136719134803/500000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(4141/2480),(2449136719134803/500000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (1493/2048) (96588969088629/250000000000000) (333113619505141/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0756 ⟨(1493/2048),(96588969088629/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1493/2048),(333113619505141/1000000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (16625/8352) (9304042935424733/1000000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(16625/8352),(9304042935424733/1000000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (1447/2048) (74834095964431/200000000000000) (321349841565147/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0708 ⟨(1447/2048),(74834095964431/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1447/2048),(321349841565147/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (3325/1984) (495888625710001/100000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(3325/1984),(495888625710001/100000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (1499/2048) (6061677409269/15625000000000) (334659790652639/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0756 ⟨(1499/2048),(6061677409269/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1499/2048),(334659790652639/1000000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (4141/2872) (621035816863133/200000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(4141/2872),(621035816863133/200000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (1549/2048) (401228843363949/1000000000000000) (347653878943341/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0804 ⟨(1549/2048),(401228843363949/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1549/2048),(347653878943341/1000000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (4141/3264) (54905851651963/25000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(4141/3264),(54905851651963/25000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (201/256) (416946413973407/1000000000000000) (181624018783969/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(201/256),(416946413973407/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(201/256),(181624018783969/500000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (16625/11488) (784582779063153/250000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(16625/11488),(784582779063153/250000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (777/1024) (80511781289373/200000000000000) (348964250262799/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(777/1024),(80511781289373/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(777/1024),(348964250262799/1000000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (16625/13056) (138553291102191/62500000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(16625/13056),(138553291102191/62500000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (807/1024) (418547649460761/1000000000000000) (364850344762187/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(807/1024),(418547649460761/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(807/1024),(364850344762187/1000000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (927/464) (295029598678229/31250000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(927/464),(295029598678229/31250000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (363/512) (46936703920157/125000000000000) (20163806647567/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0708 ⟨(363/512),(46936703920157/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(363/512),(20163806647567/62500000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.tail (8343/4960) (1255062279635737/250000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(8343/4960),(1255062279635737/250000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (47/64) (194636978900439/500000000000000) (167975190657709/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(47/64),(194636978900439/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(47/64),(167975190657709/500000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.tail (16747/8352) (598741615964487/62500000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(16747/8352),(598741615964487/62500000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (1457/2048) (188408554226417/500000000000000) (161946901772553/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0720 ⟨(1457/2048),(188408554226417/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1457/2048),(161946901772553/500000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.tail (16747/9920) (101647426077363/20000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(16747/9920),(101647426077363/20000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (1509/2048) (390600901124947/1000000000000000) (10538840779933/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(1509/2048),(390600901124947/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1509/2048),(10538840779933/31250000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.tail (8343/5744) (19823981821587/6250000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(8343/5744),(19823981821587/6250000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (195/256) (404155449041643/1000000000000000) (175269690793187/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(195/256),(404155449041643/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(195/256),(175269690793187/500000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.tail (2781/2176) (111883240988939/50000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(2781/2176),(111883240988939/50000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (405/512) (420149418720663/1000000000000000) (183227881948723/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(405/512),(420149418720663/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(405/512),(183227881948723/500000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.tail (16747/11488) (400712598593479/125000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(16747/11488),(400712598593479/125000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (1565/2048) (25342893245799/62500000000000) (175927120638063/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0828 ⟨(1565/2048),(25342893245799/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1565/2048),(175927120638063/500000000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.tail (16747/13056) (2258672369780873/1000000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(16747/13056),(2258672369780873/1000000000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (1625/2048) (52685579497143/125000000000000) (367796003944589/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(1625/2048),(52685579497143/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1625/2048),(367796003944589/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w0, w1))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w2, w3)))) (.splitT (.splitM (.leaf (w4, w5)) (.leaf (w6, w7))) (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w12, w13))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w14, w15)))) (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23)))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.leaf (w24, w25)) (.leaf (w26, w27))) (.leaf (w28, w29))) (.splitM (.splitT (.leaf (w30, w31)) (.leaf (w32, w33))) (.leaf (w34, w35)))) (.splitT (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))) (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))))) (.splitM (.splitT (.splitM (.splitT (.leaf (w44, w45)) (.leaf (w46, w47))) (.leaf (w48, w49))) (.splitM (.leaf (w50, w51)) (.leaf (w52, w53)))) (.splitT (.splitM (.leaf (w54, w55)) (.leaf (w56, w57))) (.splitM (.leaf (w58, w59)) (.leaf (w60, w61))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w62, w63))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w64, w65)))) (.splitT (.splitM (.leaf (w66, w67)) (.leaf (w68, w69))) (.splitM (.leaf (w70, w71)) (.leaf (w72, w73))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w74, w75))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w76, w77)))) (.splitT (.splitM (.leaf (w78, w79)) (.leaf (w80, w81))) (.splitM (.leaf (w82, w83)) (.leaf (w84, w85)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w86, w87)) (.leaf (w88, w89))) (.splitM (.leaf (w90, w91)) (.leaf (w92, w93)))) (.splitT (.splitM (.leaf (w94, w95)) (.leaf (w96, w97))) (.splitM (.leaf (w98, w99)) (.leaf (w100, w101))))) (.splitM (.splitT (.splitM (.leaf (w102, w103)) (.leaf (w104, w105))) (.splitM (.leaf (w106, w107)) (.leaf (w108, w109)))) (.splitT (.splitM (.leaf (w110, w111)) (.leaf (w112, w113))) (.splitM (.leaf (w114, w115)) (.leaf (w116, w117)))))))

private theorem verified_witnesses : tree_Lemma22Part0218.checkWitness ⟨(51/160),(2101/6400),(1/100),(51/200)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0218 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0218.AllLeaves (TimeAreaData Y) ⟨(51/160),(2101/6400),(1/100),(51/200)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0218 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0218
