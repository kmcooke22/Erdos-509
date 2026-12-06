import WitnessEndpoint
import Lemma22Part0003
import DenseClockReplay0060
import DenseClockReplay0072
import DenseClockReplay0084
import DenseClockReplay0096
import DenseClockReplay0108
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
import DenseClockReplay0348
import DenseClockReplay0360
import DenseClockReplay0372
import DenseClockReplay0384
import DenseClockReplay0396
import DenseClockReplay0408
import DenseClockReplay0420
import DenseClockReplay0432
import DenseClockReplay0444
import DenseClockReplay0456
import DenseClockReplay0468
import DenseClockReplay0480
import DenseClockReplay0492
import DenseClockReplay0504
import DenseClockReplay0516
import DenseClockReplay0528
import DenseClockReplay0540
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
import DenseClockReplay0708
import DenseClockReplay0720
import DenseClockReplay0732
import DenseClockReplay0744
import DenseClockReplay0756
import DenseClockReplay0768
import DenseClockReplay0804
import DenseClockReplay0816
import DenseClockReplay0828
import DenseClockReplay0840
import DenseClockReplay0852
import DenseClockReplay0864
import DenseClockReplay0876
import DenseClockReplay0912
import DenseClockReplay0924
import DenseClockReplay0936
import DenseClockReplay0948
import DenseClockReplay0960
import DenseClockReplay0972
import DenseClockReplay0984
import DenseClockReplay0996
import DenseClockReplay1044
import DenseClockReplay1056
import DenseClockReplay1068
import DenseClockReplay1080
import DenseClockReplay1092
import DenseClockReplay1104
import DenseClockReplay1116
import DenseClockReplay1128
import DenseClockReplay1200
import DenseClockReplay1212
import DenseClockReplay1224
import DenseClockReplay1236
import DenseClockReplay1248
import DenseClockReplay1260
import DenseClockReplay1272
import DenseClockReplay1284
import DenseClockReplay1380
import DenseClockReplay1392
import DenseClockReplay1404
import DenseClockReplay1416
import DenseClockReplay1428
import DenseClockReplay1452
import DenseClockReplay1464
import DenseClockReplay1476
import DenseClockReplay1596
import DenseClockReplay1608
import DenseClockReplay1620
import DenseClockReplay1632
import DenseClockReplay1656
import DenseClockReplay1668
import DenseClockReplay1680
import DenseClockReplay1692
import DenseClockReplay1848
import DenseClockReplay1872
import DenseClockReplay1884
import DenseClockReplay1896
import DenseClockReplay1920
import DenseClockReplay1932
import DenseClockReplay1944
import DenseClockReplay1968
import DenseClockReplay2208
import DenseClockReplay2220
import DenseClockReplay2244
import DenseClockReplay2256
import DenseClockReplay2280
import DenseClockReplay2292
import LensAreaReplay0641
import LensAreaReplay0705
import LensAreaReplay0769
import LensAreaReplay0833
import LensAreaReplay0897
import LensAreaReplay0961
import LensAreaReplay1025
import LensAreaReplay1089
import LensAreaReplay1153
import LensAreaReplay1217
import LensAreaReplay1281
import LensAreaReplay1345
import LensAreaReplay1409
import LensAreaReplay1473
import LensAreaReplay1537
import LensAreaReplay1601
import LensAreaReplay1665
import LensAreaReplay1729
import LensAreaReplay1793
import LensAreaReplay1857
import LensAreaReplay1921
import LensAreaReplay1985
import LensAreaReplay2113
import LensAreaReplay2177
import LensAreaReplay2305
import LensAreaReplay2369
import LensAreaReplay2433
import LensAreaReplay2561
import LensAreaReplay2625
import LensAreaReplay2689
import LensAreaReplay2945
import LensAreaReplay3009
import TailReplay0256
import TailReplay0384
import TailReplay0448
import TailReplay0512
import TailReplay0576
import TailReplay1984
import TailReplay2048
import TailReplay2112
import TailReplay3008
import TailReplay3072

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (375/152) (24132927173873971/1000000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(375/152),(24132927173873971/1000000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (173/512) (2771421472571/15625000000000) (36406100391397/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0060 ⟨(173/512),(2771421472571/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(173/512),(36406100391397/250000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (1125/848) (616543857214993/250000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(1125/848),(616543857214993/250000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (369/1024) (94614108556351/500000000000000) (155635870127023/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0084 ⟨(369/1024),(94614108556351/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(369/1024),(155635870127023/1000000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (4561/1824) (12901143684132063/500000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(4561/1824),(12901143684132063/500000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (351/1024) (179947571792941/1000000000000000) (9237215712009/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0060 ⟨(351/1024),(179947571792941/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(351/1024),(9237215712009/62500000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (4561/3392) (63912269074387/25000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(4561/3392),(63912269074387/25000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (187/512) (191807571067121/1000000000000000) (15782080995433/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0084 ⟨(187/512),(191807571067121/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(187/512),(15782080995433/100000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (225/248) (266491860612783/250000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(225/248),(266491860612783/250000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (789/2048) (50597384461801/250000000000000) (83406264922093/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0108 ⟨(789/2048),(50597384461801/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(789/2048),(83406264922093/500000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.lens (1297/1024) (344643160229867/500000000000000) (85744408530007/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1848 ⟨(1297/1024),(344643160229867/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(1297/1024),(85744408530007/125000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (849/2048) (3404617272761/15625000000000) (45018388284207/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(849/2048),(3404617272761/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(849/2048),(45018388284207/250000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.lens (1305/1024) (693897868467163/1000000000000000) (346283832456039/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1872 ⟨(1305/1024),(693897868467163/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(1305/1024),(346283832456039/500000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (855/2048) (109723741255453/500000000000000) (45351673479881/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0156 ⟨(855/2048),(109723741255453/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(855/2048),(45351673479881/250000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (4561/4960) (136563989863009/125000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(4561/4960),(136563989863009/125000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (25/64) (102615231931143/500000000000000) (84617190647729/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0108 ⟨(25/64),(102615231931143/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(25/64),(84617190647729/500000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.lens (1475/1024) (158767287745661/200000000000000) (84930188510313/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2208 ⟨(1475/1024),(158767287745661/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(1475/1024),(84930188510313/100000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (215/512) (44148198849617/200000000000000) (18251865452563/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0156 ⟨(215/512),(44148198849617/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(215/512),(18251865452563/100000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.lens (1313/1024) (87314631062731/125000000000000) (546281870357/781250000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1884 ⟨(1313/1024),(87314631062731/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1313/1024),(546281870357/781250000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (447/1024) (114770862826731/500000000000000) (11881552354483/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(447/1024),(114770862826731/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(447/1024),(11881552354483/62500000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.lens (371/256) (399619922127123/500000000000000) (429295795457233/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2220 ⟨(371/256),(399619922127123/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(371/256),(429295795457233/500000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (433/1024) (8891737881683/40000000000000) (183854228600071/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(433/1024),(8891737881683/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(433/1024),(183854228600071/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.lens (1321/1024) (21973248216199/31250000000000) (28239028341029/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1896 ⟨(1321/1024),(21973248216199/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1321/1024),(28239028341029/40000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (225/512) (11554784512691/50000000000000) (191448165286223/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(225/512),(11554784512691/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(225/512),(191448165286223/1000000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (2311/912) (27587123130062133/1000000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(2311/912),(27587123130062133/1000000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (711/2048) (45566752065627/250000000000000) (74875952281363/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0060 ⟨(711/2048),(45566752065627/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(711/2048),(74875952281363/500000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (2311/1696) (1325056795371641/500000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(2311/1696),(1325056795371641/500000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (379/1024) (48596887177021/250000000000000) (1250069542327/7812500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0084 ⟨(379/1024),(48596887177021/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(379/1024),(1250069542327/7812500000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (1561/608) (1179816892558553/40000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(1561/608),(1179816892558553/40000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (45/128) (184586923736483/1000000000000000) (37927692323479/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0072 ⟨(45/128),(184586923736483/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(45/128),(37927692323479/250000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (9427/3648) (30498516953723299/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(9427/3648),(30498516953723299/1000000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (725/2048) (46468993745231/250000000000000) (152800082069581/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0072 ⟨(725/2048),(46468993745231/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(725/2048),(152800082069581/1000000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (4683/3392) (2747165037931967/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(4683/3392),(2747165037931967/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (767/2048) (24588758636341/125000000000000) (161980917772229/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(767/2048),(24588758636341/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(767/2048),(161980917772229/1000000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (2311/2480) (223943479962743/200000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(2311/2480),(223943479962743/200000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (811/2048) (20807220000451/100000000000000) (171660349242529/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(811/2048),(20807220000451/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(811/2048),(171660349242529/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.lens (1493/1024) (201163888684043/250000000000000) (433997928326103/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2244 ⟨(1493/1024),(201163888684043/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(1493/1024),(433997928326103/500000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (109/256) (223846162080329/1000000000000000) (185191145342471/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(109/256),(223846162080329/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(109/256),(185191145342471/1000000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.lens (1329/1024) (707778634985127/1000000000000000) (2784271417199/3906250000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1920 ⟨(1329/1024),(707778634985127/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1329/1024),(2784271417199/3906250000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (453/1024) (58162482038513/250000000000000) (192792897980067/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(453/1024),(58162482038513/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(453/1024),(192792897980067/1000000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.lens (3003/2048) (202445457174597/250000000000000) (438492519815947/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2256 ⟨(3003/2048),(202445457174597/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(3003/2048),(438492519815947/500000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (439/1024) (14087446331711/62500000000000) (46632353920397/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0180 ⟨(439/1024),(14087446331711/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(439/1024),(46632353920397/250000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.lens (1337/1024) (712421208900507/1000000000000000) (719635213562857/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1932 ⟨(1337/1024),(712421208900507/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1337/1024),(719635213562857/1000000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (57/128) (117102220657259/500000000000000) (48534761722651/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(57/128),(117102220657259/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(57/128),(48534761722651/250000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (4683/4960) (1147600345361243/1000000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(4683/4960),(1147600345361243/1000000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (821/2048) (105328154719561/500000000000000) (86934700800953/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(821/2048),(105328154719561/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(821/2048),(86934700800953/500000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (9427/9920) (580900561491057/500000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(9427/9920),(580900561491057/500000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (827/2048) (212207104857579/1000000000000000) (3503930245777/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(827/2048),(212207104857579/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(827/2048),(3503930245777/20000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.lens (3021/2048) (815221905123731/1000000000000000) (55413691563631/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2280 ⟨(3021/2048),(815221905123731/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3021/2048),(55413691563631/62500000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (883/2048) (226693493878909/1000000000000000) (93822841435569/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0180 ⟨(883/2048),(226693493878909/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(883/2048),(93822841435569/500000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.lens (2691/2048) (717362675105643/1000000000000000) (726997132343127/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1944 ⟨(2691/2048),(717362675105643/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2691/2048),(726997132343127/1000000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (459/1024) (235759231698449/1000000000000000) (97743311596557/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(459/1024),(235759231698449/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(459/1024),(97743311596557/500000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.lens (1519/1024) (410185735041847/500000000000000) (895829741352721/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2292 ⟨(1519/1024),(410185735041847/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(1519/1024),(895829741352721/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (889/2048) (228246962511563/1000000000000000) (37797292661689/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0180 ⟨(889/2048),(228246962511563/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(889/2048),(37797292661689/200000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.lens (2707/2048) (180505443829087/250000000000000) (733994334887627/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1968 ⟨(2707/2048),(180505443829087/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2707/2048),(733994334887627/1000000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (231/512) (237314301271969/1000000000000000) (196835638101157/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(231/512),(237314301271969/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(231/512),(196835638101157/1000000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.lens (1167/1024) (615351624219309/1000000000000000) (293099292583157/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1596 ⟨(1167/1024),(615351624219309/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(1167/1024),(293099292583157/500000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (265/256) (555769381441921/1000000000000000) (513297771074587/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1380 ⟨(265/256),(555769381441921/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(265/256),(513297771074587/1000000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.lens (957/2048) (30734032822517/125000000000000) (204281439973197/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(957/2048),(30734032822517/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(957/2048),(204281439973197/1000000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (2349/2048) (619568642245313/1000000000000000) (14789852409353/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1608 ⟨(2349/2048),(619568642245313/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2349/2048),(14789852409353/25000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.lens (2133/2048) (559359391522631/1000000000000000) (517524351793789/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1392 ⟨(2133/2048),(559359391522631/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2133/2048),(517524351793789/1000000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (241/512) (247688712285183/1000000000000000) (102933335006383/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(241/512),(247688712285183/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(241/512),(102933335006383/500000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.lens (1941/2048) (101338369888043/200000000000000) (228714845817433/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(1941/2048),(101338369888043/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1941/2048),(228714845817433/500000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (125/256) (128518425759807/500000000000000) (13378280630389/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0288 ⟨(125/256),(128518425759807/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(125/256),(13378280630389/62500000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.lens (1789/2048) (93099129737751/200000000000000) (41303413036693/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(1789/2048),(93099129737751/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1789/2048),(41303413036693/100000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (523/1024) (268997805225047/1000000000000000) (22459610778289/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0324 ⟨(523/1024),(268997805225047/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(523/1024),(22459610778289/100000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.lens (1953/2048) (101992432327059/200000000000000) (461047146097689/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(1953/2048),(101992432327059/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1953/2048),(461047146097689/1000000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (503/1024) (129297967648757/500000000000000) (215422310586027/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0288 ⟨(503/1024),(129297967648757/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(503/1024),(215422310586027/1000000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.lens (1801/2048) (93746636554691/200000000000000) (416447688701/1000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(1801/2048),(93746636554691/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1801/2048),(416447688701/1000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (1053/2048) (135409793104491/500000000000000) (226209132680117/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(1053/2048),(135409793104491/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1053/2048),(226209132680117/1000000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.lens (2363/2048) (124701920710169/200000000000000) (74583315549149/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1620 ⟨(2363/2048),(124701920710169/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2363/2048),(74583315549149/125000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (931/2048) (59782226149857/250000000000000) (198411322078519/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0216 ⟨(931/2048),(59782226149857/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(931/2048),(198411322078519/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.lens (2147/2048) (563229639352077/1000000000000000) (522103460023251/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1404 ⟨(2147/2048),(563229639352077/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2147/2048),(522103460023251/1000000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (485/1024) (249245987947367/1000000000000000) (51806772741699/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(485/1024),(249245987947367/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(485/1024),(51806772741699/250000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.lens (1189/1024) (627737556679027/1000000000000000) (301070548921561/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1632 ⟨(1189/1024),(627737556679027/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1189/1024),(301070548921561/500000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (937/2048) (240684585842539/1000000000000000) (199763492618489/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(937/2048),(240684585842539/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(937/2048),(199763492618489/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.lens (2161/2048) (113420832305533/200000000000000) (526711381621477/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1416 ⟨(2161/2048),(113420832305533/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2161/2048),(526711381621477/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (977/2048) (251063184251713/1000000000000000) (52204048180163/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(977/2048),(251063184251713/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(977/2048),(52204048180163/250000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.lens (983/1024) (513508096047191/1000000000000000) (58123218471069/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(983/1024),(513508096047191/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(983/1024),(58123218471069/125000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (1013/2048) (260415256262513/1000000000000000) (27127808410227/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(1013/2048),(260415256262513/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1013/2048),(27127808410227/125000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.lens (453/512) (471703081487417/1000000000000000) (209794979540897/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(453/512),(471703081487417/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(453/512),(209794979540897/500000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (265/512) (68160452130747/250000000000000) (113912236961091/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(265/512),(68160452130747/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(265/512),(113912236961091/500000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.lens (1979/2048) (32316079969679/62500000000000) (234472544526409/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(1979/2048),(32316079969679/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1979/2048),(234472544526409/500000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (255/512) (131117500078549/500000000000000) (43724966213821/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(255/512),(131117500078549/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(255/512),(43724966213821/200000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.lens (57/64) (474945346639249/1000000000000000) (423032430845361/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(57/64),(474945346639249/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(57/64),(423032430845361/1000000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (1067/2048) (274464475408343/1000000000000000) (114721075458113/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(1067/2048),(274464475408343/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1067/2048),(114721075458113/500000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.lens (1659/2048) (215287051132667/500000000000000) (376968152795557/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(1659/2048),(215287051132667/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1659/2048),(376968152795557/1000000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (1097/2048) (28228101756977/100000000000000) (236401972677613/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0372 ⟨(1097/2048),(28228101756977/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1097/2048),(236401972677613/1000000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.lens (773/1024) (400430974665747/1000000000000000) (173434314084769/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0804 ⟨(773/1024),(400430974665747/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(773/1024),(173434314084769/500000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (1153/2048) (296894791888689/1000000000000000) (24951476999199/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0420 ⟨(1153/2048),(296894791888689/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(1153/2048),(24951476999199/100000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.lens (835/1024) (86703717793983/200000000000000) (189978912811837/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0924 ⟨(835/1024),(86703717793983/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(835/1024),(189978912811837/500000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (69/128) (71026522109959/250000000000000) (238032321771167/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0372 ⟨(69/128),(71026522109959/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(69/128),(238032321771167/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.lens (389/512) (201545515306779/500000000000000) (43686120965279/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(389/512),(201545515306779/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(389/512),(43686120965279/125000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (1161/2048) (298984985227929/1000000000000000) (50280275507183/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0432 ⟨(1161/2048),(298984985227929/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(1161/2048),(50280275507183/200000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.lens (181/256) (74887016830093/200000000000000) (64320781677443/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0708 ⟨(181/256),(74887016830093/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(181/256),(64320781677443/200000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (1215/2048) (313110852727609/1000000000000000) (132113631896523/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0480 ⟨(1215/2048),(313110852727609/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(1215/2048),(132113631896523/500000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.lens (1361/2048) (351461889926449/1000000000000000) (299765024916681/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0624 ⟨(1361/2048),(351461889926449/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1361/2048),(299765024916681/1000000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (321/512) (331205655355411/1000000000000000) (280858886807501/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0552 ⟨(321/512),(331205655355411/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(321/512),(280858886807501/1000000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.lens (1457/2048) (188408554226417/500000000000000) (161946901772553/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0720 ⟨(1457/2048),(188408554226417/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1457/2048),(161946901772553/500000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (1223/2048) (31520615849733/100000000000000) (13307063836571/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0492 ⟨(1223/2048),(31520615849733/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1223/2048),(13307063836571/50000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.lens (685/1024) (353834077113297/1000000000000000) (302000020091151/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0636 ⟨(685/1024),(353834077113297/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(685/1024),(302000020091151/1000000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (323/512) (166653505034203/500000000000000) (70701422495297/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0552 ⟨(323/512),(166653505034203/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(323/512),(70701422495297/250000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.lens (1681/2048) (436464948742341/1000000000000000) (23934910166931/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0936 ⟨(1681/2048),(436464948742341/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1681/2048),(23934910166931/62500000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (139/256) (71548113353943/250000000000000) (239898591033417/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0384 ⟨(139/256),(71548113353943/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(139/256),(239898591033417/1000000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.lens (1567/2048) (101504682222313/250000000000000) (3523807604637/10000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0828 ⟨(1567/2048),(101504682222313/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1567/2048),(3523807604637/10000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (73/128) (37601803932767/125000000000000) (25305497165123/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0432 ⟨(73/128),(37601803932767/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(73/128),(25305497165123/100000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.lens (423/512) (109853299331923/250000000000000) (96492621585043/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0948 ⟨(423/512),(109853299331923/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(423/512),(96492621585043/250000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (1119/2048) (288018524946481/1000000000000000) (241534235681779/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0396 ⟨(1119/2048),(288018524946481/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1119/2048),(241534235681779/1000000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.lens (1577/2048) (204340886470079/500000000000000) (71003663206217/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(1577/2048),(204340886470079/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1577/2048),(71003663206217/200000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (147/256) (9465807312627/31250000000000) (254948035781149/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0444 ⟨(147/256),(9465807312627/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(147/256),(254948035781149/1000000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.lens (1467/2048) (379465044693923/1000000000000000) (326445133053791/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0732 ⟨(1467/2048),(379465044693923/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1467/2048),(326445133053791/1000000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (1231/2048) (12692085841917/40000000000000) (67014741419023/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0492 ⟨(1231/2048),(12692085841917/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1231/2048),(67014741419023/250000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.lens (1379/2048) (356207248554009/1000000000000000) (76060116424063/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0636 ⟨(1379/2048),(356207248554009/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1379/2048),(76060116424063/250000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (1301/2048) (335671902404713/1000000000000000) (28500058256449/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0564 ⟨(1301/2048),(335671902404713/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1301/2048),(28500058256449/100000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.lens (1477/2048) (191057149686299/500000000000000) (41125488304743/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0732 ⟨(1477/2048),(191057149686299/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1477/2048),(41125488304743/125000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (1239/2048) (159699410238101/500000000000000) (269980363187207/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0504 ⟨(1239/2048),(159699410238101/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1239/2048),(269980363187207/1000000000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.lens (347/512) (179290705942939/500000000000000) (306486413581441/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0648 ⟨(347/512),(179290705942939/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(347/512),(306486413581441/1000000000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (1309/2048) (168887403254217/500000000000000) (286955848591977/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0576 ⟨(1309/2048),(168887403254217/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1309/2048),(286955848591977/1000000000000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.lens (2393/2048) (631971250310277/1000000000000000) (607657501191177/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1656 ⟨(2393/2048),(631971250310277/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2393/2048),(607657501191177/1000000000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.lens (943/2048) (48448110504127/200000000000000) (100558568765047/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(943/2048),(48448110504127/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(943/2048),(100558568765047/500000000000000)⟩ (by decide +kernel))
private def w120 := EndpointWitness.lens (1087/1024) (71338224435703/125000000000000) (33188520142079/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1428 ⟨(1087/1024),(71338224435703/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(1087/1024),(33188520142079/62500000000000)⟩ (by decide +kernel))
private def w121 := EndpointWitness.lens (983/2048) (252621104536053/1000000000000000) (52544989868157/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(983/2048),(252621104536053/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(983/2048),(52544989868157/250000000000000)⟩ (by decide +kernel))
private def w122 := EndpointWitness.lens (301/256) (127242148541597/200000000000000) (122643277451341/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1668 ⟨(301/256),(127242148541597/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(301/256),(122643277451341/200000000000000)⟩ (by decide +kernel))
private def w123 := EndpointWitness.lens (949/2048) (243796806612139/1000000000000000) (40494453638029/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(949/2048),(243796806612139/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(949/2048),(40494453638029/200000000000000)⟩ (by decide +kernel))
private def w124 := EndpointWitness.lens (547/512) (574588677918679/1000000000000000) (33480060648891/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1452 ⟨(547/512),(574588677918679/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(547/512),(33480060648891/62500000000000)⟩ (by decide +kernel))
private def w125 := EndpointWitness.lens (989/2048) (254179325501363/1000000000000000) (211545288860333/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0276 ⟨(989/2048),(254179325501363/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(989/2048),(211545288860333/1000000000000000)⟩ (by decide +kernel))
private def w126 := EndpointWitness.lens (1991/2048) (520336358559437/1000000000000000) (472618506619513/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(1991/2048),(520336358559437/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1991/2048),(472618506619513/1000000000000000)⟩ (by decide +kernel))
private def w127 := EndpointWitness.lens (513/1024) (65948779921303/250000000000000) (110000028374421/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(513/1024),(65948779921303/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(513/1024),(110000028374421/500000000000000)⟩ (by decide +kernel))
private def w128 := EndpointWitness.lens (459/512) (478190111947771/1000000000000000) (85298050393143/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(459/512),(478190111947771/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(459/512),(85298050393143/200000000000000)⟩ (by decide +kernel))
private def w129 := EndpointWitness.lens (537/1024) (13814379505639/50000000000000) (14441386447333/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0348 ⟨(537/1024),(13814379505639/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(537/1024),(14441386447333/62500000000000)⟩ (by decide +kernel))
private def w130 := EndpointWitness.lens (501/512) (104778374922629/200000000000000) (95323698507843/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(501/512),(104778374922629/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(501/512),(95323698507843/200000000000000)⟩ (by decide +kernel))
private def w131 := EndpointWitness.lens (1033/2048) (5312313150587/20000000000000) (221606569682037/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(1033/2048),(5312313150587/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1033/2048),(221606569682037/1000000000000000)⟩ (by decide +kernel))
private def w132 := EndpointWitness.lens (1847/2048) (120291673802879/250000000000000) (214836781150243/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(1847/2048),(120291673802879/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1847/2048),(214836781150243/500000000000000)⟩ (by decide +kernel))
private def w133 := EndpointWitness.lens (1081/2048) (55622231178107/200000000000000) (232684590229379/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0360 ⟨(1081/2048),(55622231178107/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1081/2048),(232684590229379/1000000000000000)⟩ (by decide +kernel))
private def w134 := EndpointWitness.lens (1211/1024) (160043221482623/250000000000000) (618443595791361/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1680 ⟨(1211/1024),(160043221482623/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1211/1024),(618443595791361/1000000000000000)⟩ (by decide +kernel))
private def w135 := EndpointWitness.lens (955/2048) (61338337524621/250000000000000) (203828896015543/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(955/2048),(61338337524621/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(955/2048),(203828896015543/1000000000000000)⟩ (by decide +kernel))
private def w136 := EndpointWitness.lens (2201/2048) (578198147086557/1000000000000000) (27001965304949/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1464 ⟨(2201/2048),(578198147086557/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2201/2048),(27001965304949/50000000000000)⟩ (by decide +kernel))
private def w137 := EndpointWitness.lens (249/512) (25599763265943/100000000000000) (5328504093663/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0276 ⟨(249/512),(25599763265943/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(249/512),(5328504093663/25000000000000)⟩ (by decide +kernel))
private def w138 := EndpointWitness.lens (2437/2048) (322211878268979/500000000000000) (624086509840969/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1692 ⟨(2437/2048),(322211878268979/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2437/2048),(624086509840969/1000000000000000)⟩ (by decide +kernel))
private def w139 := EndpointWitness.lens (961/2048) (49382036992827/200000000000000) (102593516231819/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(961/2048),(49382036992827/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(961/2048),(102593516231819/500000000000000)⟩ (by decide +kernel))
private def w140 := EndpointWitness.lens (2215/2048) (36380596606689/62500000000000) (544762244235153/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1476 ⟨(2215/2048),(36380596606689/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2215/2048),(544762244235153/1000000000000000)⟩ (by decide +kernel))
private def w141 := EndpointWitness.lens (501/1024) (128778255986391/500000000000000) (214508919017041/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0288 ⟨(501/1024),(128778255986391/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(501/1024),(214508919017041/1000000000000000)⟩ (by decide +kernel))
private def w142 := EndpointWitness.lens (63/64) (263588425385221/500000000000000) (480329897268791/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(63/64),(263588425385221/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(63/64),(480329897268791/1000000000000000)⟩ (by decide +kernel))
private def w143 := EndpointWitness.lens (65/128) (66859156869457/250000000000000) (223215343987949/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0324 ⟨(65/128),(66859156869457/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(65/128),(223215343987949/1000000000000000)⟩ (by decide +kernel))
private def w144 := EndpointWitness.lens (1859/2048) (15138009811063/31250000000000) (433161318783499/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(1859/2048),(15138009811063/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1859/2048),(433161318783499/1000000000000000)⟩ (by decide +kernel))
private def w145 := EndpointWitness.lens (17/32) (279935176002407/1000000000000000) (117154695902981/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0360 ⟨(17/32),(279935176002407/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(17/32),(117154695902981/500000000000000)⟩ (by decide +kernel))
private def w146 := EndpointWitness.lens (2029/2048) (66342351461/125000000000) (484371550780929/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(2029/2048),(66342351461/125000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2029/2048),(484371550780929/1000000000000000)⟩ (by decide +kernel))
private def w147 := EndpointWitness.lens (1047/2048) (269258032753789/1000000000000000) (11241319941361/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0324 ⟨(1047/2048),(269258032753789/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1047/2048),(11241319941361/50000000000000)⟩ (by decide +kernel))
private def w148 := EndpointWitness.lens (1871/2048) (121917124309179/250000000000000) (27291560435157/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(1871/2048),(121917124309179/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1871/2048),(27291560435157/62500000000000)⟩ (by decide +kernel))
private def w149 := EndpointWitness.lens (1095/2048) (281759653715809/1000000000000000) (5898415191281/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0372 ⟨(1095/2048),(281759653715809/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1095/2048),(5898415191281/25000000000000)⟩ (by decide +kernel))
private def w150 := EndpointWitness.lens (1703/2048) (442363350547991/1000000000000000) (388993720274347/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(1703/2048),(442363350547991/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1703/2048),(388993720274347/1000000000000000)⟩ (by decide +kernel))
private def w151 := EndpointWitness.lens (563/1024) (57969013725929/200000000000000) (121586191618899/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0396 ⟨(563/1024),(57969013725929/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(563/1024),(121586191618899/500000000000000)⟩ (by decide +kernel))
private def w152 := EndpointWitness.lens (1587/2048) (102836564352681/250000000000000) (178832099617837/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(1587/2048),(102836564352681/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1587/2048),(178832099617837/500000000000000)⟩ (by decide +kernel))
private def w153 := EndpointWitness.lens (37/64) (152498944323801/500000000000000) (128422294178133/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0456 ⟨(37/64),(152498944323801/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(37/64),(128422294178133/500000000000000)⟩ (by decide +kernel))
private def w154 := EndpointWitness.lens (1713/2048) (445046974181157/1000000000000000) (391752034529207/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(1713/2048),(445046974181157/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1713/2048),(391752034529207/1000000000000000)⟩ (by decide +kernel))
private def w155 := EndpointWitness.lens (567/1024) (18245820594351/62500000000000) (245047642666993/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0408 ⟨(567/1024),(18245820594351/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(567/1024),(245047642666993/1000000000000000)⟩ (by decide +kernel))
private def w156 := EndpointWitness.lens (1597/2048) (103503048416087/250000000000000) (72063698930391/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(1597/2048),(103503048416087/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1597/2048),(72063698930391/200000000000000)⟩ (by decide +kernel))
private def w157 := EndpointWitness.lens (1191/2048) (306828975334209/1000000000000000) (5170139164429/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0456 ⟨(1191/2048),(306828975334209/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(1191/2048),(5170139164429/20000000000000)⟩ (by decide +kernel))
private def w158 := EndpointWitness.lens (743/1024) (384499764830187/1000000000000000) (331313230610613/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(743/1024),(384499764830187/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(743/1024),(331313230610613/1000000000000000)⟩ (by decide +kernel))
private def w159 := EndpointWitness.lens (1247/2048) (321496186892377/1000000000000000) (27190550201493/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0516 ⟨(1247/2048),(321496186892377/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1247/2048),(27190550201493/100000000000000)⟩ (by decide +kernel))
private def w160 := EndpointWitness.lens (1397/2048) (360956574771421/1000000000000000) (30873791596759/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0660 ⟨(1397/2048),(360956574771421/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1397/2048),(30873791596759/100000000000000)⟩ (by decide +kernel))
private def w161 := EndpointWitness.lens (659/1024) (340141455181457/1000000000000000) (28916034924991/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0576 ⟨(659/1024),(340141455181457/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(659/1024),(28916034924991/100000000000000)⟩ (by decide +kernel))
private def w162 := EndpointWitness.lens (187/256) (387151554520571/1000000000000000) (66777271996027/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0756 ⟨(187/256),(387151554520571/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(187/256),(66777271996027/200000000000000)⟩ (by decide +kernel))
private def w163 := EndpointWitness.lens (1255/2048) (323594250420191/1000000000000000) (68458603775377/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0516 ⟨(1255/2048),(323594250420191/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1255/2048),(68458603775377/250000000000000)⟩ (by decide +kernel))
private def w164 := EndpointWitness.lens (703/1024) (363332744898619/1000000000000000) (155497512725733/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0672 ⟨(703/1024),(363332744898619/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(703/1024),(155497512725733/500000000000000)⟩ (by decide +kernel))
private def w165 := EndpointWitness.lens (663/1024) (4278074153813/12500000000000) (291124233939031/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0588 ⟨(663/1024),(4278074153813/12500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(663/1024),(291124233939031/1000000000000000)⟩ (by decide +kernel))
private def w166 := EndpointWitness.lens (431/512) (448000807740519/1000000000000000) (394797208694513/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(431/512),(448000807740519/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(431/512),(394797208694513/1000000000000000)⟩ (by decide +kernel))
private def w167 := EndpointWitness.lens (1141/2048) (293760696083697/1000000000000000) (123345610991001/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0408 ⟨(1141/2048),(293760696083697/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1141/2048),(123345610991001/500000000000000)⟩ (by decide +kernel))
private def w168 := EndpointWitness.lens (1607/2048) (416679593112177/1000000000000000) (72596257520257/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(1607/2048),(416679593112177/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1607/2048),(72596257520257/200000000000000)⟩ (by decide +kernel))
private def w169 := EndpointWitness.lens (1199/2048) (154461133104937/500000000000000) (130205068316183/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0468 ⟨(1199/2048),(154461133104937/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(1199/2048),(130205068316183/500000000000000)⟩ (by decide +kernel))
private def w170 := EndpointWitness.lens (1735/2048) (450956592408121/1000000000000000) (397854060035729/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0996 ⟨(1735/2048),(450956592408121/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1735/2048),(397854060035729/1000000000000000)⟩ (by decide +kernel))
private def w171 := EndpointWitness.lens (287/512) (1847429657617/6250000000000) (31042171030193/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0420 ⟨(287/512),(1847429657617/6250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(287/512),(31042171030193/125000000000000)⟩ (by decide +kernel))
private def w172 := EndpointWitness.lens (809/1024) (419615436172331/1000000000000000) (365920277253451/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(809/1024),(419615436172331/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(809/1024),(365920277253451/1000000000000000)⟩ (by decide +kernel))
private def w173 := EndpointWitness.lens (1207/2048) (311016223655241/1000000000000000) (262316894488781/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0468 ⟨(1207/2048),(311016223655241/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(1207/2048),(262316894488781/1000000000000000)⟩ (by decide +kernel))
private def w174 := EndpointWitness.lens (1505/2048) (77907863848869/200000000000000) (336208731089157/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(1505/2048),(77907863848869/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1505/2048),(336208731089157/1000000000000000)⟩ (by decide +kernel))
private def w175 := EndpointWitness.lens (1263/2048) (40711627024629/125000000000000) (137883567791687/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0528 ⟨(1263/2048),(40711627024629/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1263/2048),(137883567791687/500000000000000)⟩ (by decide +kernel))
private def w176 := EndpointWitness.lens (1415/2048) (73141985996233/200000000000000) (78314448752571/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0672 ⟨(1415/2048),(73141985996233/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1415/2048),(78314448752571/250000000000000)⟩ (by decide +kernel))
private def w177 := EndpointWitness.lens (1335/2048) (13784574559057/40000000000000) (18333657443467/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0600 ⟨(1335/2048),(13784574559057/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1335/2048),(18333657443467/62500000000000)⟩ (by decide +kernel))
private def w178 := EndpointWitness.lens (1515/2048) (78438736695779/200000000000000) (13551859952479/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(1515/2048),(78438736695779/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1515/2048),(13551859952479/40000000000000)⟩ (by decide +kernel))
private def w179 := EndpointWitness.lens (159/256) (328054973517353/1000000000000000) (27794603866351/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0540 ⟨(159/256),(328054973517353/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(159/256),(27794603866351/100000000000000)⟩ (by decide +kernel))
private def w180 := EndpointWitness.lens (89/128) (92022034439677/250000000000000) (315526278006297/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(89/128),(92022034439677/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(89/128),(315526278006297/1000000000000000)⟩ (by decide +kernel))
private def w181 := EndpointWitness.lens (21/32) (346983750436401/1000000000000000) (295558056494261/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0612 ⟨(21/32),(346983750436401/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(21/32),(295558056494261/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitM (.leaf (w4, w5)) (.leaf (w6, w7)))) (.splitT (.splitM (.leaf (w8, w9)) (.splitT (.leaf (w10, w11)) (.leaf (w12, w13)))) (.splitM (.leaf (w14, w15)) (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23))))))) (.splitM (.splitT (.splitM (.leaf (w24, w25)) (.leaf (w26, w27))) (.splitM (.splitT (.leaf (w28, w29)) (.leaf (w30, w31))) (.leaf (w32, w33)))) (.splitT (.splitM (.leaf (w34, w35)) (.splitT (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))) (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))))) (.splitM (.splitT (.leaf (w44, w45)) (.leaf (w46, w47))) (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitM (.leaf (w52, w53)) (.leaf (w54, w55)))))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w56, w51)) (.leaf (w57, w58))) (.splitM (.leaf (w59, w55)) (.leaf (w60, w61)))) (.splitT (.splitM (.leaf (w62, w63)) (.leaf (w64, w65))) (.splitM (.leaf (w66, w67)) (.leaf (w68, w69))))) (.splitM (.splitT (.splitM (.leaf (w70, w71)) (.leaf (w72, w73))) (.splitM (.leaf (w74, w75)) (.leaf (w76, w77)))) (.splitT (.splitM (.leaf (w78, w79)) (.leaf (w80, w81))) (.splitM (.leaf (w82, w83)) (.leaf (w84, w85)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w86, w87)) (.leaf (w88, w89))) (.splitM (.leaf (w90, w91)) (.leaf (w92, w93)))) (.splitT (.splitM (.leaf (w94, w95)) (.leaf (w96, w97))) (.splitM (.leaf (w98, w99)) (.leaf (w100, w101))))) (.splitM (.splitT (.splitM (.leaf (w102, w103)) (.leaf (w104, w105))) (.splitM (.leaf (w106, w107)) (.leaf (w108, w109)))) (.splitT (.splitM (.leaf (w110, w111)) (.leaf (w112, w113))) (.splitM (.leaf (w114, w115)) (.leaf (w116, w117))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w118, w119)) (.leaf (w120, w121))) (.splitM (.leaf (w122, w123)) (.leaf (w124, w125)))) (.splitT (.splitM (.leaf (w126, w127)) (.leaf (w128, w129))) (.splitM (.leaf (w130, w131)) (.leaf (w132, w133))))) (.splitM (.splitT (.splitM (.leaf (w134, w135)) (.leaf (w136, w137))) (.splitM (.leaf (w138, w139)) (.leaf (w140, w141)))) (.splitT (.splitM (.leaf (w142, w143)) (.leaf (w144, w145))) (.splitM (.leaf (w146, w147)) (.leaf (w148, w149)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w150, w151)) (.leaf (w152, w153))) (.splitM (.leaf (w154, w155)) (.leaf (w156, w157)))) (.splitT (.splitM (.leaf (w158, w159)) (.leaf (w160, w161))) (.splitM (.leaf (w162, w163)) (.leaf (w164, w165))))) (.splitM (.splitT (.splitM (.leaf (w166, w167)) (.leaf (w168, w169))) (.splitM (.leaf (w170, w171)) (.leaf (w172, w173)))) (.splitT (.splitM (.leaf (w174, w175)) (.leaf (w176, w177))) (.splitM (.leaf (w178, w179)) (.leaf (w180, w181))))))))

private theorem verified_witnesses : tree_Lemma22Part0003.checkWitness ⟨(45/256),(593/3200),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0003 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0003.AllLeaves (TimeAreaData Y) ⟨(45/256),(593/3200),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0003 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0003
