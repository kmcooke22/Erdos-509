import WitnessEndpoint
import Lemma22Part0002
import DenseClockReplay0036
import DenseClockReplay0048
import DenseClockReplay0060
import DenseClockReplay0072
import DenseClockReplay0084
import DenseClockReplay0096
import DenseClockReplay0120
import DenseClockReplay0132
import DenseClockReplay0144
import DenseClockReplay0168
import DenseClockReplay0180
import DenseClockReplay0192
import DenseClockReplay0204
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
import DenseClockReplay0384
import DenseClockReplay0396
import DenseClockReplay0408
import DenseClockReplay0420
import DenseClockReplay0432
import DenseClockReplay0444
import DenseClockReplay0456
import DenseClockReplay0468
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
import DenseClockReplay0636
import DenseClockReplay0648
import DenseClockReplay0660
import DenseClockReplay0672
import DenseClockReplay0684
import DenseClockReplay0696
import DenseClockReplay0720
import DenseClockReplay0732
import DenseClockReplay0744
import DenseClockReplay0756
import DenseClockReplay0768
import DenseClockReplay0780
import DenseClockReplay0792
import DenseClockReplay0852
import DenseClockReplay0864
import DenseClockReplay0876
import DenseClockReplay0888
import DenseClockReplay0900
import DenseClockReplay0912
import DenseClockReplay0948
import DenseClockReplay0960
import DenseClockReplay0972
import DenseClockReplay0984
import DenseClockReplay0996
import DenseClockReplay1008
import DenseClockReplay1020
import DenseClockReplay1032
import DenseClockReplay1140
import DenseClockReplay1152
import DenseClockReplay1164
import DenseClockReplay1176
import DenseClockReplay1188
import DenseClockReplay1272
import DenseClockReplay1284
import DenseClockReplay1296
import DenseClockReplay1308
import DenseClockReplay1320
import DenseClockReplay1332
import DenseClockReplay1356
import DenseClockReplay1368
import DenseClockReplay1560
import DenseClockReplay1572
import DenseClockReplay1716
import DenseClockReplay1752
import DenseClockReplay1788
import DenseClockReplay1800
import DenseClockReplay1824
import DenseClockReplay1836
import DenseClockReplay2412
import DenseClockReplay2448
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
import LensAreaReplay1857
import LensAreaReplay1921
import LensAreaReplay1985
import LensAreaReplay2049
import LensAreaReplay2241
import LensAreaReplay2305
import LensAreaReplay2433
import LensAreaReplay2497
import LensAreaReplay2561
import LensAreaReplay3137
import LensAreaReplay3201
import TailReplay0064
import TailReplay0192
import TailReplay1920
import TailReplay1984
import TailReplay2880
import TailReplay2944

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (7/3) (577121431344873/31250000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(7/3),(577121431344873/31250000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (655/2048) (41960623482051/250000000000000) (1100930196453/8000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0036 ⟨(655/2048),(41960623482051/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(655/2048),(1100930196453/8000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (133/106) (53392828627719/25000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(133/106),(53392828627719/25000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (349/1024) (44729215808927/250000000000000) (146926681834293/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0060 ⟨(349/1024),(44729215808927/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(349/1024),(146926681834293/1000000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (1439/608) (2468171873334159/125000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(1439/608),(2468171873334159/125000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (83/256) (85079765845613/500000000000000) (69780341613777/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0048 ⟨(83/256),(85079765845613/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(83/256),(69780341613777/500000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (4317/3392) (2213926415753723/1000000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(4317/3392),(2213926415753723/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (177/512) (181493809863251/1000000000000000) (149099487236373/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0060 ⟨(177/512),(181493809863251/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(177/512),(149099487236373/1000000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.lens (3161/2048) (214495450579471/250000000000000) (482960492212581/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2412 ⟨(3161/2048),(214495450579471/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3161/2048),(482960492212581/500000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (747/2048) (3830992155009/20000000000000) (157602174932411/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0084 ⟨(747/2048),(3830992155009/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(747/2048),(157602174932411/1000000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.lens (2463/2048) (130361223267811/200000000000000) (158493325214827/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1716 ⟨(2463/2048),(130361223267811/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2463/2048),(158493325214827/250000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (803/2048) (51501350492631/250000000000000) (169895597936817/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(803/2048),(51501350492631/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(803/2048),(169895597936817/1000000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.lens (3201/2048) (435175834150737/500000000000000) (495059525811767/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2448 ⟨(3201/2048),(435175834150737/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3201 ⟨(3201/2048),(495059525811767/500000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (379/1024) (48596887177021/250000000000000) (1250069542327/7812500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0084 ⟨(379/1024),(48596887177021/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(379/1024),(1250069542327/7812500000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.lens (39/32) (66120237420121/100000000000000) (161680023194897/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1752 ⟨(39/32),(66120237420121/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(39/32),(161680023194897/250000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (815/2048) (209105761766117/1000000000000000) (172543552732547/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(815/2048),(209105761766117/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(815/2048),(172543552732547/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (2189/912) (21111232629576341/1000000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(2189/912),(21111232629576341/1000000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (337/1024) (34546908293913/200000000000000) (141723760670293/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0048 ⟨(337/1024),(34546908293913/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(337/1024),(141723760670293/1000000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (2189/1696) (1147501991453661/500000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(2189/1696),(1147501991453661/500000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (359/1024) (7362853809759/40000000000000) (75637627933937/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0072 ⟨(359/1024),(7362853809759/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(359/1024),(75637627933937/500000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (4439/1824) (2257157149159707/100000000000000) (fun _ h ht => soundTailReplay2944 h ht ⟨(4439/1824),(2257157149159707/100000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (683/2048) (35010505639881/200000000000000) (71836463997211/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0048 ⟨(683/2048),(35010505639881/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(683/2048),(71836463997211/500000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (4439/3392) (2379050741741717/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(4439/3392),(2379050741741717/1000000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (91/256) (93324739042793/500000000000000) (2397719289087/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0072 ⟨(91/256),(93324739042793/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(91/256),(2397719289087/15625000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (2189/2480) (202959530423453/200000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(2189/2480),(202959530423453/200000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (3/8) (39393631762509/200000000000000) (162200192180041/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(3/8),(39393631762509/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(3/8),(162200192180041/1000000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.lens (2529/2048) (134125741917483/200000000000000) (329847907230063/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1788 ⟨(2529/2048),(134125741917483/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2529/2048),(329847907230063/500000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (413/1024) (211948621668309/1000000000000000) (8748761954789/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(413/1024),(211948621668309/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(413/1024),(8748761954789/50000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.lens (2545/2048) (337605040468351/500000000000000) (41629492628401/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1800 ⟨(2545/2048),(337605040468351/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2545/2048),(41629492628401/62500000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (13/32) (42699925002287/200000000000000) (176303409445857/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(13/32),(42699925002287/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(13/32),(176303409445857/1000000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (4439/4960) (16251061096913/15625000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(4439/4960),(16251061096913/15625000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (779/2048) (19980757092009/100000000000000) (41153591094323/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(779/2048),(19980757092009/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(779/2048),(41153591094323/250000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.lens (2561/2048) (135959751764191/200000000000000) (672504616396729/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1824 ⟨(2561/2048),(135959751764191/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2561/2048),(672504616396729/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (419/1024) (215050879630543/1000000000000000) (177632861198927/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(419/1024),(215050879630543/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(419/1024),(177632861198927/1000000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.lens (2577/2048) (27375792881671/40000000000000) (678994987845439/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1836 ⟨(2577/2048),(27375792881671/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2577/2048),(678994987845439/1000000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (843/2048) (108171892575981/500000000000000) (89370862125019/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(843/2048),(108171892575981/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(843/2048),(89370862125019/500000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.lens (1005/1024) (32845875359341/62500000000000) (59808985904031/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(1005/1024),(32845875359341/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1005/1024),(59808985904031/125000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (869/2048) (139418607287/625000000000) (18452251845557/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(869/2048),(139418607287/625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(869/2048),(18452251845557/100000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.lens (253/256) (529368426488141/1000000000000000) (120703617798681/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(253/256),(529368426488141/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(253/256),(120703617798681/250000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (875/2048) (224622618548613/1000000000000000) (185860110627989/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(875/2048),(224622618548613/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(875/2048),(185860110627989/1000000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.lens (1695/2048) (440217595012633/1000000000000000) (193396938887331/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0948 ⟨(1695/2048),(440217595012633/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1695/2048),(193396938887331/500000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (473/1024) (243018643515943/1000000000000000) (201794516428951/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(473/1024),(243018643515943/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(473/1024),(201794516428951/1000000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.lens (1707/2048) (443436608864199/1000000000000000) (48761988328179/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(1707/2048),(443436608864199/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1707/2048),(48761988328179/125000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (953/2048) (48966893998457/200000000000000) (101688259841149/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(953/2048),(48966893998457/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(953/2048),(101688259841149/500000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.lens (1019/1024) (266603386130263/500000000000000) (121795634003719/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1296 ⟨(1019/1024),(266603386130263/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1019/1024),(121795634003719/250000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (881/2048) (226175730600111/1000000000000000) (93599530937497/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0180 ⟨(881/2048),(226175730600111/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(881/2048),(93599530937497/500000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.lens (2051/2048) (536774498715559/1000000000000000) (491261724575041/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨(2051/2048),(536774498715559/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2051/2048),(491261724575041/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (887/2048) (227729109762343/1000000000000000) (18853938317951/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0180 ⟨(887/2048),(227729109762343/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(887/2048),(18853938317951/100000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.lens (1719/2048) (223328957608149/500000000000000) (393411598720601/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(1719/2048),(223328957608149/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1719/2048),(393411598720601/1000000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (959/2048) (7699725234713/31250000000000) (20473415198061/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(959/2048),(7699725234713/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(959/2048),(20473415198061/100000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.lens (939/1024) (97913359468823/200000000000000) (219358088089471/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(939/1024),(97913359468823/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(939/1024),(219358088089471/500000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (483/1024) (124103885683701/500000000000000) (206319973551281/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(483/1024),(124103885683701/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(483/1024),(206319973551281/1000000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.lens (865/1024) (112403202755409/250000000000000) (396463126383259/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(865/1024),(112403202755409/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(865/1024),(396463126383259/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (1011/2048) (12994770362823/50000000000000) (108282527633209/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0288 ⟨(1011/2048),(12994770362823/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1011/2048),(108282527633209/500000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.lens (183/256) (189335262939549/500000000000000) (20354934755017/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0720 ⟨(183/256),(189335262939549/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(183/256),(20354934755017/62500000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (519/1024) (266916306069591/1000000000000000) (111377731159149/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0324 ⟨(519/1024),(266916306069591/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(519/1024),(111377731159149/500000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.lens (1475/2048) (190792171220369/500000000000000) (41061444070639/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0732 ⟨(1475/2048),(190792171220369/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1475/2048),(41061444070639/125000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (1045/2048) (268737586637013/1000000000000000) (224365863616473/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0324 ⟨(1045/2048),(268737586637013/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1045/2048),(224365863616473/1000000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.lens (161/256) (166128121131783/500000000000000) (281831795123249/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0552 ⟨(161/256),(166128121131783/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(161/256),(281831795123249/1000000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (575/1024) (37013891758819/125000000000000) (124404085050557/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0420 ⟨(575/1024),(37013891758819/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(575/1024),(124404085050557/500000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.lens (345/512) (71294199071513/200000000000000) (304489742791847/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0636 ⟨(345/512),(71294199071513/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(345/512),(304489742791847/1000000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (579/1024) (298201087674699/1000000000000000) (250693499435161/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0432 ⟨(579/1024),(298201087674699/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(579/1024),(250693499435161/1000000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.lens (1297/2048) (334620725201817/1000000000000000) (284024452376023/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0564 ⟨(1297/2048),(334620725201817/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1297/2048),(284024452376023/1000000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (153/256) (315468119551867/1000000000000000) (66595196537997/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0492 ⟨(153/256),(315468119551867/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(153/256),(66595196537997/250000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.lens (1593/2048) (412945644219693/1000000000000000) (359255761576319/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(1593/2048),(412945644219693/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1593/2048),(359255761576319/1000000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (1053/2048) (135409793104491/500000000000000) (226209132680117/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(1053/2048),(135409793104491/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1053/2048),(226209132680117/1000000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.lens (1485/2048) (19211732984669/50000000000000) (13242253457871/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(1485/2048),(19211732984669/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1485/2048),(13242253457871/40000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (1107/2048) (56977680770849/200000000000000) (59682948659963/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0384 ⟨(1107/2048),(56977680770849/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1107/2048),(59682948659963/250000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.lens (401/512) (415879218961541/1000000000000000) (181090776184301/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(401/512),(415879218961541/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(401/512),(181090776184301/500000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (265/512) (68160452130747/250000000000000) (113912236961091/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(265/512),(68160452130747/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(265/512),(113912236961091/500000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.lens (1495/2048) (96721578744779/250000000000000) (41703587904737/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0756 ⟨(1495/2048),(96721578744779/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1495/2048),(41703587904737/125000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (557/1024) (143357070076203/500000000000000) (240365663855297/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0384 ⟨(557/1024),(143357070076203/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(557/1024),(240365663855297/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.lens (695/1024) (359109139208983/1000000000000000) (9593320799391/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0648 ⟨(695/1024),(359109139208983/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(695/1024),(9593320799391/31250000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (583/1024) (300291682130401/1000000000000000) (63145561753879/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0432 ⟨(583/1024),(300291682130401/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(583/1024),(63145561753879/250000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.lens (1307/2048) (337249011565967/1000000000000000) (143233327516269/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0576 ⟨(1307/2048),(337249011565967/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1307/2048),(143233327516269/500000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (77/128) (158782096341583/500000000000000) (134149468441477/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0492 ⟨(77/128),(158782096341583/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(77/128),(134149468441477/500000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.lens (175/256) (72349703836871/200000000000000) (309489660176403/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0660 ⟨(175/256),(72349703836871/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(175/256),(309489660176403/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (587/1024) (302382922429889/1000000000000000) (254474443932913/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0444 ⟨(587/1024),(302382922429889/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(587/1024),(254474443932913/1000000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.lens (329/512) (16980772611519/50000000000000) (288670016216107/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0576 ⟨(329/512),(16980772611519/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(329/512),(288670016216107/1000000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (1241/2048) (159961548503233/500000000000000) (135230647931099/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0504 ⟨(1241/2048),(159961548503233/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1241/2048),(135230647931099/500000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.lens (2065/2048) (540620523439197/1000000000000000) (247839972945387/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(2065/2048),(540620523439197/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2065/2048),(247839972945387/500000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (447/1024) (114770862826731/500000000000000) (11881552354483/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(447/1024),(114770862826731/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(447/1024),(11881552354483/62500000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.lens (2079/2048) (272235293522473/500000000000000) (31257794421691/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(2079/2048),(272235293522473/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2079/2048),(31257794421691/62500000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (225/512) (11554784512691/50000000000000) (191448165286223/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(225/512),(11554784512691/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(225/512),(191448165286223/1000000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.lens (945/1024) (123205771716207/250000000000000) (110561344061989/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(945/1024),(123205771716207/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(945/1024),(110561344061989/250000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (973/2048) (250024736786543/1000000000000000) (103953938630851/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(973/2048),(250024736786543/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(973/2048),(103953938630851/500000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.lens (871/1024) (113209642382811/250000000000000) (199902733870221/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0996 ⟨(871/1024),(113209642382811/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(871/1024),(199902733870221/500000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (509/1024) (130857514993601/500000000000000) (54541696632257/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(509/1024),(130857514993601/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(509/1024),(54541696632257/250000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.lens (1903/2048) (496353693963807/1000000000000000) (111521793935343/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(1903/2048),(496353693963807/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1903/2048),(111521793935343/250000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (245/512) (25184210693377/100000000000000) (104748940748173/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(245/512),(25184210693377/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(245/512),(104748940748173/500000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.lens (877/1024) (228033340743369/500000000000000) (10079048933087/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1008 ⟨(877/1024),(228033340743369/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(877/1024),(10079048933087/25000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (1025/2048) (263535077936507/1000000000000000) (219770738389743/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(1025/2048),(263535077936507/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1025/2048),(219770738389743/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.lens (9/8) (151733562512989/250000000000000) (575526892993109/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1560 ⟨(9/8),(151733562512989/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(9/8),(575526892993109/1000000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (453/1024) (58162482038513/250000000000000) (192792897980067/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(453/1024),(58162482038513/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(453/1024),(192792897980067/1000000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.lens (523/512) (68506162129673/125000000000000) (504276086125339/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1356 ⟨(523/512),(68506162129673/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(523/512),(504276086125339/1000000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (59/128) (48499981637963/200000000000000) (201342889155299/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(59/128),(48499981637963/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(59/128),(201342889155299/1000000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.lens (2319/2048) (611140178882247/1000000000000000) (290421526913319/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1572 ⟨(2319/2048),(611140178882247/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2319/2048),(290421526913319/500000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (57/128) (117102220657259/500000000000000) (48534761722651/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(57/128),(117102220657259/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(57/128),(48534761722651/250000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.lens (1053/1024) (275953630798981/500000000000000) (254386550940033/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1368 ⟨(1053/1024),(275953630798981/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1053/1024),(254386550940033/500000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (951/2048) (244315622188003/1000000000000000) (202924310548613/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(951/2048),(244315622188003/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(951/2048),(202924310548613/1000000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.lens (1915/2048) (19984618903887/40000000000000) (224825369379187/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(1915/2048),(19984618903887/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1915/2048),(224825369379187/500000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (493/1024) (25340017730853/100000000000000) (210862428107177/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(493/1024),(25340017730853/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(493/1024),(210862428107177/1000000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.lens (883/1024) (91859433601789/200000000000000) (81306553021281/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1020 ⟨(883/1024),(91859433601789/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(883/1024),(81306553021281/200000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (129/256) (132677777157101/500000000000000) (221376929828881/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(129/256),(132677777157101/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(129/256),(221376929828881/1000000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.lens (241/256) (503152079719509/1000000000000000) (453530229254623/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(241/256),(503152079719509/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(241/256),(453530229254623/1000000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (993/2048) (51043661502357/200000000000000) (53114095588963/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0276 ⟨(993/2048),(51043661502357/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(993/2048),(53114095588963/250000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.lens (1777/2048) (231130275724321/500000000000000) (409635397170953/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(1777/2048),(231130275724321/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1777/2048),(409635397170953/1000000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (1039/2048) (2671764623363/10000000000000) (22298537991043/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0324 ⟨(1039/2048),(2671764623363/10000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1039/2048),(22298537991043/100000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.lens (1615/2048) (83762914773869/200000000000000) (182558849001721/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(1615/2048),(83762914773869/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1615/2048),(182558849001721/500000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (1067/2048) (274464475408343/1000000000000000) (114721075458113/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(1067/2048),(274464475408343/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1067/2048),(114721075458113/500000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.lens (1505/2048) (77907863848869/200000000000000) (336208731089157/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(1505/2048),(77907863848869/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1505/2048),(336208731089157/1000000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (561/1024) (11552050855001/40000000000000) (121117995630881/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0396 ⟨(561/1024),(11552050855001/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(561/1024),(121117995630881/500000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.lens (813/1024) (105437931061041/250000000000000) (184032156907901/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(813/1024),(105437931061041/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(813/1024),(184032156907901/500000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (1075/2048) (138274035908443/500000000000000) (46258761948099/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0348 ⟨(1075/2048),(138274035908443/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1075/2048),(46258761948099/200000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.lens (379/512) (392459195125077/1000000000000000) (339055704331363/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0780 ⟨(379/512),(392459195125077/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(379/512),(339055704331363/1000000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (565/1024) (290889021135319/1000000000000000) (4882191982147/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0396 ⟨(565/1024),(290889021135319/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(565/1024),(4882191982147/20000000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.lens (1409/2048) (364125026771649/1000000000000000) (6234973008933/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0672 ⟨(1409/2048),(364125026771649/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1409/2048),(6234973008933/20000000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (591/1024) (152237406788927/500000000000000) (256370121451963/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0456 ⟨(591/1024),(152237406788927/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(591/1024),(256370121451963/1000000000000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.lens (1325/2048) (341982831841233/1000000000000000) (145439262143997/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0588 ⟨(1325/2048),(341982831841233/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1325/2048),(145439262143997/500000000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.lens (625/1024) (161141439373451/500000000000000) (272628400350907/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0516 ⟨(625/1024),(161141439373451/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(625/1024),(272628400350907/1000000000000000)⟩ (by decide +kernel))
private def w120 := EndpointWitness.lens (1419/2048) (366766784495977/1000000000000000) (78566325281623/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(1419/2048),(366766784495977/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1419/2048),(78566325281623/250000000000000)⟩ (by decide +kernel))
private def w121 := EndpointWitness.lens (595/1024) (306567360591559/1000000000000000) (16141831938317/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0456 ⟨(595/1024),(306567360591559/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(595/1024),(16141831938317/62500000000000)⟩ (by decide +kernel))
private def w122 := EndpointWitness.lens (667/1024) (344351157889473/1000000000000000) (146546114480351/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0600 ⟨(667/1024),(344351157889473/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(667/1024),(146546114480351/500000000000000)⟩ (by decide +kernel))
private def w123 := EndpointWitness.lens (629/1024) (324381205015327/1000000000000000) (137279368658523/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0528 ⟨(629/1024),(324381205015327/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(629/1024),(137279368658523/500000000000000)⟩ (by decide +kernel))
private def w124 := EndpointWitness.lens (1637/2048) (424690685458999/1000000000000000) (46377689534471/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0900 ⟨(1637/2048),(424690685458999/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1637/2048),(46377689534471/125000000000000)⟩ (by decide +kernel))
private def w125 := EndpointWitness.lens (541/1024) (6959292557493/25000000000000) (116458278839007/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0360 ⟨(541/1024),(6959292557493/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(541/1024),(116458278839007/500000000000000)⟩ (by decide +kernel))
private def w126 := EndpointWitness.lens (763/1024) (197557534035757/500000000000000) (683304155479/2000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0780 ⟨(763/1024),(197557534035757/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(763/1024),(683304155479/2000000000000)⟩ (by decide +kernel))
private def w127 := EndpointWitness.lens (1137/2048) (146358156725523/500000000000000) (49150344159611/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0408 ⟨(1137/2048),(146358156725523/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1137/2048),(49150344159611/200000000000000)⟩ (by decide +kernel))
private def w128 := EndpointWitness.lens (103/128) (42763147295961/100000000000000) (74797884601071/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(103/128),(42763147295961/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(103/128),(74797884601071/200000000000000)⟩ (by decide +kernel))
private def w129 := EndpointWitness.lens (545/1024) (280456408512003/1000000000000000) (4695481267967/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0360 ⟨(545/1024),(280456408512003/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(545/1024),(4695481267967/20000000000000)⟩ (by decide +kernel))
private def w130 := EndpointWitness.lens (3/4) (397772324209287/1000000000000000) (344256358713393/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(3/4),(397772324209287/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(3/4),(344256358713393/1000000000000000)⟩ (by decide +kernel))
private def w131 := EndpointWitness.lens (1145/2048) (294805236287137/1000000000000000) (49526312270023/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0408 ⟨(1145/2048),(294805236287137/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1145/2048),(49526312270023/200000000000000)⟩ (by decide +kernel))
private def w132 := EndpointWitness.lens (1429/2048) (184704904532221/500000000000000) (39598629359467/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(1429/2048),(184704904532221/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1429/2048),(39598629359467/125000000000000)⟩ (by decide +kernel))
private def w133 := EndpointWitness.lens (1199/2048) (154461133104937/500000000000000) (130205068316183/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0468 ⟨(1199/2048),(154461133104937/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(1199/2048),(130205068316183/500000000000000)⟩ (by decide +kernel))
private def w134 := EndpointWitness.lens (1343/2048) (6934408757797/20000000000000) (295311180292247/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0612 ⟨(1343/2048),(6934408757797/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1343/2048),(295311180292247/1000000000000000)⟩ (by decide +kernel))
private def w135 := EndpointWitness.lens (1267/2048) (163371332019017/500000000000000) (276734934006291/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0528 ⟨(1267/2048),(163371332019017/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1267/2048),(276734934006291/1000000000000000)⟩ (by decide +kernel))
private def w136 := EndpointWitness.lens (719/1024) (92947405786607/250000000000000) (159533256212987/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(719/1024),(92947405786607/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(719/1024),(159533256212987/500000000000000)⟩ (by decide +kernel))
private def w137 := EndpointWitness.lens (1207/2048) (311016223655241/1000000000000000) (262316894488781/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0468 ⟨(1207/2048),(311016223655241/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(1207/2048),(262316894488781/1000000000000000)⟩ (by decide +kernel))
private def w138 := EndpointWitness.lens (169/256) (87272669845289/250000000000000) (5950708573807/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0612 ⟨(169/256),(87272669845289/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(169/256),(5950708573807/20000000000000)⟩ (by decide +kernel))
private def w139 := EndpointWitness.lens (1275/2048) (82210623212793/250000000000000) (69668357035469/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0540 ⟨(1275/2048),(82210623212793/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1275/2048),(69668357035469/250000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitM (.leaf (w4, w5)) (.leaf (w6, w7)))) (.splitT (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))) (.splitM (.leaf (w12, w13)) (.leaf (w14, w15))))) (.splitM (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23)))) (.splitT (.splitM (.leaf (w24, w25)) (.splitT (.leaf (w26, w27)) (.leaf (w28, w29)))) (.splitM (.leaf (w30, w31)) (.splitT (.leaf (w32, w33)) (.leaf (w34, w35))))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.leaf (w36, w37)) (.leaf (w38, w39))) (.splitT (.leaf (w40, w41)) (.leaf (w42, w43)))) (.splitM (.splitT (.leaf (w44, w45)) (.leaf (w46, w47))) (.splitT (.leaf (w48, w49)) (.splitM (.leaf (w50, w51)) (.leaf (w52, w53)))))) (.splitT (.splitM (.splitT (.leaf (w54, w55)) (.leaf (w56, w57))) (.splitT (.leaf (w58, w59)) (.splitM (.leaf (w60, w61)) (.leaf (w62, w63))))) (.splitM (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71)))) (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79))))))) (.splitM (.splitT (.splitM (.splitT (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitT (.splitM (.leaf (w84, w85)) (.leaf (w86, w87))) (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))))) (.splitM (.splitT (.splitM (.leaf (w92, w93)) (.leaf (w94, w95))) (.splitM (.leaf (w96, w97)) (.leaf (w98, w99)))) (.splitT (.splitM (.leaf (w100, w101)) (.leaf (w102, w103))) (.splitM (.leaf (w104, w105)) (.leaf (w106, w107)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w108, w109)) (.leaf (w110, w111))) (.splitM (.leaf (w112, w113)) (.leaf (w114, w115)))) (.splitT (.splitM (.leaf (w116, w117)) (.leaf (w118, w119))) (.splitM (.leaf (w120, w121)) (.leaf (w122, w123))))) (.splitM (.splitT (.splitM (.leaf (w124, w125)) (.leaf (w126, w127))) (.splitM (.leaf (w128, w129)) (.leaf (w130, w131)))) (.splitT (.splitM (.leaf (w132, w133)) (.leaf (w134, w135))) (.splitM (.leaf (w136, w137)) (.leaf (w138, w139))))))))

private theorem verified_witnesses : tree_Lemma22Part0002.checkWitness ⟨(133/800),(45/256),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0002 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0002.AllLeaves (TimeAreaData Y) ⟨(133/800),(45/256),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0002 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0002
