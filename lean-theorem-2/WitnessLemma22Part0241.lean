import WitnessEndpoint
import Lemma22Part0241
import DenseClockReplay0660
import DenseClockReplay0672
import DenseClockReplay0684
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
import DenseClockReplay0900
import DenseClockReplay0912
import DenseClockReplay0924
import DenseClockReplay0936
import DenseClockReplay0960
import DenseClockReplay0972
import DenseClockReplay0984
import DenseClockReplay0996
import DenseClockReplay1032
import DenseClockReplay1044
import DenseClockReplay1056
import DenseClockReplay1068
import LensAreaReplay1345
import LensAreaReplay1409
import LensAreaReplay1473
import LensAreaReplay1537
import LensAreaReplay1601
import LensAreaReplay1665
import LensAreaReplay1729
import LensAreaReplay1793
import TailReplay2112
import TailReplay2176
import TailReplay2304
import TailReplay2368
import TailReplay2560
import TailReplay2624
import TailReplay2816
import TailReplay2880
import TailReplay3072
import TailReplay3136
import TailReplay3328
import TailReplay3392
import TailReplay3456

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (571/114) (1946451662178709293/500000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(571/114),(1946451662178709293/500000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (1395/2048) (9010716850559/25000000000000) (308237099397751/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0660 ⟨(1395/2048),(9010716850559/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1395/2048),(308237099397751/1000000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (571/163) (191617581685919587/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(571/163),(191617581685919587/1000000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (1485/2048) (19211732984669/50000000000000) (13242253457871/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(1485/2048),(19211732984669/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1485/2048),(13242253457871/40000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (571/212) (37945810681903367/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(571/212),(37945810681903367/1000000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (767/1024) (198620380896481/500000000000000) (42966858254919/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(767/1024),(198620380896481/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(767/1024),(42966858254919/125000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (18333/5216) (39230451997954433/200000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(18333/5216),(39230451997954433/200000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (1489/2048) (48161895078959/125000000000000) (83021092213087/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(1489/2048),(48161895078959/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1489/2048),(83021092213087/250000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (18333/6784) (19317190854185943/500000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(18333/6784),(19317190854185943/500000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (1539/2048) (398569772435287/1000000000000000) (172519598529863/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(1539/2048),(398569772435287/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1539/2048),(172519598529863/500000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (9197/1824) (260136828689091517/62500000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(9197/1824),(260136828689091517/62500000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (351/512) (362804619652373/1000000000000000) (155246479147549/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0660 ⟨(351/512),(362804619652373/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(351/512),(155246479147549/500000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (9197/2608) (200794252597140799/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(9197/2608),(200794252597140799/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (747/1024) (19331054446371/50000000000000) (333371123105713/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0756 ⟨(747/1024),(19331054446371/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(747/1024),(333371123105713/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (9197/3392) (39335447659839081/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(9197/3392),(39335447659839081/1000000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (193/256) (24993695780833/62500000000000) (173172765646183/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0804 ⟨(193/256),(24993695780833/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(193/256),(173172765646183/500000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (18455/5216) (102773049564013291/500000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(18455/5216),(102773049564013291/500000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1499/2048) (6061677409269/15625000000000) (334659790652639/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0756 ⟨(1499/2048),(6061677409269/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1499/2048),(334659790652639/1000000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (18455/6784) (2002461763565187/50000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(18455/6784),(2002461763565187/50000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (1549/2048) (401228843363949/1000000000000000) (347653878943341/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0804 ⟨(1549/2048),(401228843363949/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1549/2048),(347653878943341/1000000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (571/261) (13802442671177179/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(571/261),(13802442671177179/1000000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (1587/2048) (102836564352681/250000000000000) (178832099617837/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(1587/2048),(102836564352681/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1587/2048),(178832099617837/500000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (571/310) (863981502558041/125000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(571/310),(863981502558041/125000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (1643/2048) (213147261989993/500000000000000) (186319519978741/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0900 ⟨(1643/2048),(213147261989993/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1643/2048),(186319519978741/500000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (2037/928) (1400553853956011/100000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(2037/928),(1400553853956011/100000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (199/256) (206339521676291/500000000000000) (35899029010239/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(199/256),(206339521676291/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(199/256),(35899029010239/100000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (18333/9920) (6997381511534749/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(18333/9920),(6997381511534749/1000000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (103/128) (42763147295961/100000000000000) (74797884601071/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(103/128),(42763147295961/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(103/128),(74797884601071/200000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (571/359) (4180476144747353/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(571/359),(4180476144747353/1000000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (213/256) (44263164128889/100000000000000) (9731728121729/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(213/256),(44263164128889/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(213/256),(9731728121729/25000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (571/408) (142652166879383/50000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(571/408),(142652166879383/50000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (1769/2048) (230052581575897/500000000000000) (203688862186849/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(1769/2048),(230052581575897/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1769/2048),(203688862186849/500000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (18333/11488) (1056277110721277/250000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(18333/11488),(1056277110721277/250000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (1709/2048) (88794666698963/200000000000000) (97661892179593/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(1709/2048),(88794666698963/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1709/2048),(97661892179593/250000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (6111/4352) (575965631620711/200000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(6111/4352),(575965631620711/200000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (887/1024) (461452155377257/1000000000000000) (51098501208033/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(887/1024),(461452155377257/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(887/1024),(51098501208033/125000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (9197/4176) (14211622859533683/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(9197/4176),(14211622859533683/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (1597/2048) (103503048416087/250000000000000) (72063698930391/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(1597/2048),(103503048416087/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1597/2048),(72063698930391/200000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (9197/4960) (3541984686087001/500000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(9197/4960),(3541984686087001/500000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (827/1024) (429236314172951/1000000000000000) (375612835373167/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(827/1024),(429236314172951/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(827/1024),(375612835373167/1000000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (18455/8352) (14420739604630881/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(18455/8352),(14420739604630881/1000000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (801/1024) (415345709773911/1000000000000000) (90412205893239/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(801/1024),(415345709773911/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(801/1024),(90412205893239/250000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (3691/1984) (179290717474731/25000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(3691/1984),(179290717474731/25000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (1659/2048) (215287051132667/500000000000000) (376968152795557/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(1659/2048),(215287051132667/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1659/2048),(376968152795557/1000000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (9197/5744) (2135108625912023/500000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(9197/5744),(2135108625912023/500000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (1715/2048) (445583890429177/1000000000000000) (392304839767389/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(1715/2048),(445583890429177/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1715/2048),(392304839767389/1000000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (541/384) (2906864438735959/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(541/384),(2906864438735959/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (445/512) (92613819696107/200000000000000) (82096740051391/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(445/512),(92613819696107/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(445/512),(82096740051391/200000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (18455/11488) (1078951914742107/250000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(18455/11488),(1078951914742107/250000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (215/256) (446926461544009/1000000000000000) (196844264141077/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(215/256),(446926461544009/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(215/256),(196844264141077/500000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (18455/13056) (1467077270116039/500000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(18455/13056),(1467077270116039/500000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (893/1024) (464686646765171/1000000000000000) (103045766027371/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(893/1024),(464686646765171/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(893/1024),(103045766027371/250000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (1543/304) (2225051328600102883/500000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(1543/304),(2225051328600102883/500000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (1413/2048) (73036315704269/200000000000000) (312754465461561/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0672 ⟨(1413/2048),(73036315704269/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1413/2048),(312754465461561/1000000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (4629/1304) (105205199651591661/500000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(4629/1304),(105205199651591661/500000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (47/64) (194636978900439/500000000000000) (167975190657709/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(47/64),(194636978900439/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(47/64),(167975190657709/500000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (4629/1696) (40775975392135853/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(4629/1696),(40775975392135853/1000000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (777/1024) (80511781289373/200000000000000) (348964250262799/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(777/1024),(80511781289373/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(777/1024),(348964250262799/1000000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (18577/5216) (215389814366406781/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(18577/5216),(215389814366406781/1000000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (1509/2048) (390600901124947/1000000000000000) (10538840779933/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(1509/2048),(390600901124947/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1509/2048),(10538840779933/31250000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (18577/6784) (41515903060736211/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(18577/6784),(41515903060736211/1000000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (1559/2048) (201944661572333/500000000000000) (350276655545261/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(1559/2048),(201944661572333/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1559/2048),(350276655545261/1000000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (9319/1824) (951586409324292411/200000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(9319/1824),(951586409324292411/200000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (711/1024) (367559558363137/1000000000000000) (78755418543357/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(711/1024),(367559558363137/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(711/1024),(78755418543357/250000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (9319/2608) (220487068540501237/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(9319/2608),(220487068540501237/1000000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (757/1024) (195964092771353/500000000000000) (338537371485553/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(757/1024),(195964092771353/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(757/1024),(338537371485553/1000000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (9319/3392) (8453851516110417/200000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(9319/3392),(8453851516110417/200000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (391/512) (50652511857853/125000000000000) (1098722203531/3125000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0828 ⟨(391/512),(50652511857853/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(391/512),(1098722203531/3125000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (18699/5216) (22570495051768737/100000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(18699/5216),(22570495051768737/100000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (759/1024) (19649512979583/50000000000000) (339574350268511/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0780 ⟨(759/1024),(19649512979583/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(759/1024),(339574350268511/1000000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (18699/6784) (2151814129873563/50000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(18699/6784),(2151814129873563/50000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (1569/2048) (406551223009711/1000000000000000) (176453804700467/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0828 ⟨(1569/2048),(406551223009711/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1569/2048),(176453804700467/500000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (1543/696) (114319792151821/7812500000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(1543/696),(114319792151821/7812500000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (1607/2048) (416679593112177/1000000000000000) (72596257520257/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(1607/2048),(416679593112177/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1607/2048),(72596257520257/200000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (4629/2480) (7260372750649279/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(4629/2480),(7260372750649279/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (13/16) (26994517132299/62500000000000) (378325731159749/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0924 ⟨(13/16),(26994517132299/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(13/16),(378325731159749/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (18577/8352) (3712062377272597/250000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(18577/8352),(3712062377272597/250000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (403/512) (10450346127827/25000000000000) (45539487190057/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(403/512),(10450346127827/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(403/512),(45539487190057/125000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (18577/9920) (7350214949889943/1000000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(18577/9920),(7350214949889943/1000000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (835/1024) (86703717793983/200000000000000) (189978912811837/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0924 ⟨(835/1024),(86703717793983/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(835/1024),(189978912811837/500000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (4629/2872) (2180942403018751/500000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(4629/2872),(2180942403018751/500000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (863/1024) (224269038769643/500000000000000) (395352127544623/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(863/1024),(224269038769643/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(863/1024),(395352127544623/1000000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (1543/1088) (1480850422751091/500000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(1543/1088),(1480850422751091/500000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (1791/2048) (466035067896039/1000000000000000) (82720404491519/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(1791/2048),(466035067896039/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1791/2048),(82720404491519/200000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (18577/11488) (4408453889645403/1000000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(18577/11488),(4408453889645403/1000000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (1731/2048) (224940767427767/500000000000000) (198370559279869/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(1731/2048),(224940767427767/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1731/2048),(198370559279869/500000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (18577/13056) (1494752879913843/500000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(18577/13056),(1494752879913843/500000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (1797/2048) (467653732654597/1000000000000000) (415308177755713/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(1797/2048),(467653732654597/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1797/2048),(415308177755713/1000000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (9319/4176) (3766683472245733/250000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(9319/4176),(3766683472245733/250000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (809/1024) (419615436172331/1000000000000000) (365920277253451/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(809/1024),(419615436172331/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(809/1024),(365920277253451/1000000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (9319/4960) (232536527673261/31250000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(9319/4960),(232536527673261/31250000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (1675/2048) (8697152205377/20000000000000) (381320418082891/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0936 ⟨(1675/2048),(8697152205377/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1675/2048),(381320418082891/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (6233/2784) (3057686630904871/200000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(6233/2784),(3057686630904871/200000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (1623/2048) (420950504293523/1000000000000000) (91814911581791/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(1623/2048),(420950504293523/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1623/2048),(91814911581791/250000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (18699/9920) (7533248314598289/1000000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(18699/9920),(7533248314598289/1000000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (105/128) (218098510020479/500000000000000) (382685307984867/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0936 ⟨(105/128),(218098510020479/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(105/128),(382685307984867/1000000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (9319/5744) (4455520161887241/1000000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(9319/5744),(4455520161887241/1000000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (1737/2048) (18059768747383/40000000000000) (199205557896949/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0996 ⟨(1737/2048),(18059768747383/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1737/2048),(199205557896949/500000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (9319/6528) (377196463883893/125000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(9319/6528),(377196463883893/125000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (1803/2048) (58659126277137/125000000000000) (3257953663073/7812500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(1803/2048),(58659126277137/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1803/2048),(3257953663073/7812500000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (18699/11488) (2251544465465703/500000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(18699/11488),(2251544465465703/500000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (871/1024) (113209642382811/250000000000000) (199902733870221/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0996 ⟨(871/1024),(113209642382811/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(871/1024),(199902733870221/500000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (6233/4352) (1522950574944151/500000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(6233/4352),(1522950574944151/500000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (113/128) (470622878251223/1000000000000000) (52305730998909/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(113/128),(470622878251223/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(113/128),(52305730998909/125000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.splitT (.splitM (.leaf (w2, w3)) (.leaf (w4, w5))) (.splitM (.leaf (w6, w7)) (.leaf (w8, w9))))) (.splitM (.leaf (w10, w11)) (.splitT (.splitM (.leaf (w12, w13)) (.leaf (w14, w15))) (.splitM (.leaf (w16, w17)) (.leaf (w18, w19)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w20, w21)) (.leaf (w22, w23))) (.splitM (.leaf (w24, w25)) (.leaf (w26, w27)))) (.splitT (.splitM (.leaf (w28, w29)) (.leaf (w30, w31))) (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))))) (.splitM (.splitT (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))) (.splitM (.leaf (w40, w41)) (.leaf (w42, w43)))) (.splitT (.splitM (.leaf (w44, w45)) (.leaf (w46, w47))) (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))))))) (.splitM (.splitT (.splitM (.leaf (w52, w53)) (.splitT (.splitM (.leaf (w54, w55)) (.leaf (w56, w57))) (.splitM (.leaf (w58, w59)) (.leaf (w60, w61))))) (.splitM (.leaf (w62, w63)) (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79)))) (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87))))) (.splitM (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95)))) (.splitT (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))) (.splitM (.leaf (w100, w101)) (.leaf (w102, w103)))))))

private theorem verified_witnesses : tree_Lemma22Part0241.checkWitness ⟨(571/1600),(469/1280),(1/100),(51/200)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0241 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0241.AllLeaves (TimeAreaData Y) ⟨(571/1600),(469/1280),(1/100),(51/200)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0241 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0241
