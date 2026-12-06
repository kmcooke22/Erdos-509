import WitnessEndpoint
import Lemma22Part0001
import DenseClockReplay0012
import DenseClockReplay0024
import DenseClockReplay0036
import DenseClockReplay0048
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
import DenseClockReplay0336
import DenseClockReplay0348
import DenseClockReplay0360
import DenseClockReplay0372
import DenseClockReplay0384
import DenseClockReplay0396
import DenseClockReplay0408
import DenseClockReplay0432
import DenseClockReplay0444
import DenseClockReplay0468
import DenseClockReplay0480
import DenseClockReplay0504
import DenseClockReplay0516
import DenseClockReplay0528
import DenseClockReplay0540
import DenseClockReplay0564
import DenseClockReplay0576
import DenseClockReplay0588
import DenseClockReplay0600
import DenseClockReplay0624
import DenseClockReplay0648
import DenseClockReplay0660
import DenseClockReplay0672
import DenseClockReplay0684
import DenseClockReplay0696
import DenseClockReplay0708
import DenseClockReplay0720
import DenseClockReplay0744
import DenseClockReplay0768
import DenseClockReplay0792
import DenseClockReplay0816
import DenseClockReplay0840
import DenseClockReplay0864
import DenseClockReplay0888
import DenseClockReplay0912
import DenseClockReplay0936
import DenseClockReplay0960
import DenseClockReplay0996
import DenseClockReplay1020
import DenseClockReplay1044
import DenseClockReplay1080
import DenseClockReplay1104
import DenseClockReplay1128
import DenseClockReplay1164
import DenseClockReplay1188
import DenseClockReplay1212
import DenseClockReplay1236
import DenseClockReplay1248
import DenseClockReplay1284
import DenseClockReplay1320
import DenseClockReplay1356
import DenseClockReplay1392
import DenseClockReplay1416
import DenseClockReplay1452
import DenseClockReplay1488
import DenseClockReplay1524
import DenseClockReplay1560
import DenseClockReplay1584
import DenseClockReplay1620
import DenseClockReplay1656
import DenseClockReplay1692
import DenseClockReplay1920
import DenseClockReplay1968
import DenseClockReplay2004
import DenseClockReplay2052
import DenseClockReplay2088
import DenseClockReplay2136
import DenseClockReplay2172
import DenseClockReplay2220
import DenseClockReplay2256
import DenseClockReplay2292
import DenseClockReplay2340
import DenseClockReplay2376
import LensAreaReplay0449
import LensAreaReplay0513
import LensAreaReplay0577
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
import LensAreaReplay2049
import LensAreaReplay2113
import LensAreaReplay2177
import LensAreaReplay2241
import LensAreaReplay2305
import LensAreaReplay2369
import LensAreaReplay2625
import LensAreaReplay2689
import LensAreaReplay2753
import LensAreaReplay2817
import LensAreaReplay2881
import LensAreaReplay2945
import LensAreaReplay3009
import LensAreaReplay3073
import TailReplay0704
import TailReplay0896
import TailReplay1152
import TailReplay1216
import TailReplay1280
import TailReplay1408
import TailReplay1472
import TailReplay1536
import TailReplay1600
import TailReplay1664
import TailReplay1728
import TailReplay1792
import TailReplay1856
import TailReplay2752
import TailReplay2816
import TailReplay2880

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (205/212) (1201209443244741/1000000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(205/212),(1201209443244741/1000000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (505/2048) (25857027541047/200000000000000) (105508516001903/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0012 ⟨(505/2048),(25857027541047/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0449 ⟨(505/2048),(105508516001903/1000000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.lens (1925/2048) (502335659976581/1000000000000000) (226316599469009/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(1925/2048),(502335659976581/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1925/2048),(226316599469009/500000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (9/32) (29504445060137/200000000000000) (120639525651237/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0012 ⟨(9/32),(29504445060137/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0513 ⟨(9/32),(120639525651237/1000000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.lens (1959/2048) (127899586230279/250000000000000) (462862402173823/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(1959/2048),(127899586230279/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1959/2048),(462862402173823/1000000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (587/2048) (150349756575723/1000000000000000) (61497017225267/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0024 ⟨(587/2048),(150349756575723/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(587/2048),(61497017225267/500000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (1701/1696) (645400451569581/500000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(1701/1696),(645400451569581/500000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (131/512) (67081654421423/500000000000000) (2190937320939/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0012 ⟨(131/512),(67081654421423/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0513 ⟨(131/512),(2190937320939/20000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.lens (1993/2048) (520883145031911/1000000000000000) (473232498321757/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(1993/2048),(520883145031911/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1993/2048),(473232498321757/1000000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (299/1024) (153177874257231/1000000000000000) (125351463122463/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0024 ⟨(299/1024),(153177874257231/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(299/1024),(125351463122463/1000000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.lens (507/512) (106092938902551/200000000000000) (242029937040757/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(507/512),(106092938902551/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(507/512),(242029937040757/500000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (19/64) (77874704371659/500000000000000) (63748581820781/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0024 ⟨(19/64),(77874704371659/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(19/64),(63748581820781/500000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.lens (1315/2048) (169676234073917/500000000000000) (288424945045423/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0576 ⟨(1315/2048),(169676234073917/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1315/2048),(288424945045423/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (671/2048) (171961980205979/1000000000000000) (141074544921777/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0048 ⟨(671/2048),(171961980205979/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(671/2048),(141074544921777/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.lens (1339/2048) (172833653151223/500000000000000) (294324328746093/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0600 ⟨(1339/2048),(172833653151223/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1339/2048),(294324328746093/1000000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (683/2048) (35010505639881/200000000000000) (71836463997211/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0048 ⟨(683/2048),(35010505639881/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(683/2048),(71836463997211/500000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.lens (249/512) (25599763265943/100000000000000) (5328504093663/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0276 ⟨(249/512),(25599763265943/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(249/512),(5328504093663/25000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (401/1024) (51436770639439/250000000000000) (42418789571993/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(401/1024),(51436770639439/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(401/1024),(42418789571993/250000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.lens (1015/2048) (16308446237087/62500000000000) (108740029733717/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(1015/2048),(16308446237087/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1015/2048),(108740029733717/500000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (817/2048) (209622583581881/1000000000000000) (86492681405459/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(817/2048),(209622583581881/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(817/2048),(86492681405459/500000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.lens (1363/2048) (35198895796589/100000000000000) (300261222128349/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0624 ⟨(1363/2048),(35198895796589/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1363/2048),(300261222128349/1000000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (695/2048) (178143892754571/1000000000000000) (146275411077223/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0060 ⟨(695/2048),(178143892754571/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(695/2048),(146275411077223/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.lens (103/128) (42763147295961/100000000000000) (74797884601071/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(103/128),(42763147295961/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(103/128),(74797884601071/200000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (177/512) (181493809863251/1000000000000000) (149099487236373/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0060 ⟨(177/512),(181493809863251/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(177/512),(149099487236373/1000000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.lens (1387/2048) (71663513347961/200000000000000) (306236590478421/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0648 ⟨(1387/2048),(71663513347961/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1387/2048),(306236590478421/1000000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (771/2048) (197742466488633/1000000000000000) (40714552606501/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(771/2048),(197742466488633/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(771/2048),(40714552606501/250000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.lens (1033/2048) (5312313150587/20000000000000) (221606569682037/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(1033/2048),(5312313150587/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1033/2048),(221606569682037/1000000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (831/2048) (106620553528297/500000000000000) (88040979511913/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(831/2048),(106620553528297/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(831/2048),(88040979511913/500000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.lens (299/512) (308137204289081/1000000000000000) (259696026975057/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0468 ⟨(299/512),(308137204289081/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(299/512),(259696026975057/1000000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (423/1024) (217119613331601/1000000000000000) (179407475381863/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(423/1024),(217119613331601/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(423/1024),(179407475381863/1000000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.lens (1051/2048) (54059806492867/200000000000000) (112874016454287/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(1051/2048),(54059806492867/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1051/2048),(112874016454287/500000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (469/1024) (48188778749391/200000000000000) (24998624676261/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(469/1024),(48188778749391/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(469/1024),(24998624676261/125000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (881/848) (1387074486397791/1000000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(881/848),(1387074486397791/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (543/2048) (139043036750581/1000000000000000) (14199116334181/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0012 ⟨(543/2048),(139043036750581/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0513 ⟨(543/2048),(14199116334181/125000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (3585/3392) (359467849543263/250000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(3585/3392),(359467849543263/250000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (69/256) (552168151729/3906250000000) (115512265986433/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0012 ⟨(69/256),(552168151729/3906250000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0513 ⟨(69/256),(115512265986433/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.lens (2667/2048) (710389107541011/1000000000000000) (14332505309999/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1920 ⟨(2667/2048),(710389107541011/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2667/2048),(14332505309999/20000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (619/2048) (158578677451049/1000000000000000) (64930165545153/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0024 ⟨(619/2048),(158578677451049/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(619/2048),(64930165545153/500000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.lens (1031/1024) (539796036614939/1000000000000000) (24736548113561/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(1031/1024),(539796036614939/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1031/1024),(24736548113561/50000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (333/1024) (21334311165009/125000000000000) (34998269114607/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0048 ⟨(333/1024),(21334311165009/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(333/1024),(34998269114607/250000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.lens (2709/2048) (722604733786769/1000000000000000) (367436852102799/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1968 ⟨(2709/2048),(722604733786769/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2709/2048),(367436852102799/500000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (315/1024) (20176070703501/125000000000000) (132226591206813/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0036 ⟨(315/1024),(20176070703501/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(315/1024),(132226591206813/1000000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.lens (131/128) (549151150958103/1000000000000000) (505558148516161/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1356 ⟨(131/128),(549151150958103/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(131/128),(505558148516161/1000000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (677/2048) (86753576533669/500000000000000) (14237322893711/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0048 ⟨(677/2048),(86753576533669/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(677/2048),(14237322893711/100000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (1823/1696) (745264287519743/500000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(1823/1696),(745264287519743/500000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (561/2048) (35916856351989/250000000000000) (58716715510561/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0012 ⟨(561/2048),(35916856351989/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0513 ⟨(561/2048),(58716715510561/500000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (3707/3392) (1545114142914369/1000000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(3707/3392),(1545114142914369/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (571/2048) (36559293650323/250000000000000) (119570243685141/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0012 ⟨(571/2048),(36559293650323/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0513 ⟨(571/2048),(119570243685141/1000000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.lens (2751/2048) (183719141924661/250000000000000) (9419851006963/12500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2004 ⟨(2751/2048),(183719141924661/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2751/2048),(9419851006963/12500000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (5/16) (163981738396697/1000000000000000) (33595117723853/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0036 ⟨(5/16),(163981738396697/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(5/16),(33595117723853/250000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.lens (2129/2048) (27912719288611/50000000000000) (258110635507929/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1392 ⟨(2129/2048),(27912719288611/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2129/2048),(258110635507929/500000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (689/2048) (176598107471389/1000000000000000) (144973652047663/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0060 ⟨(689/2048),(176598107471389/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(689/2048),(144973652047663/1000000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.lens (2793/2048) (149441244240231/200000000000000) (386395204258459/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2052 ⟨(2793/2048),(149441244240231/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2793/2048),(386395204258459/500000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (651/2048) (83406420443641/500000000000000) (5470112071521/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0036 ⟨(651/2048),(83406420443641/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(651/2048),(5470112071521/40000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.lens (2163/2048) (567658016025049/1000000000000000) (32960751997673/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1416 ⟨(2163/2048),(567658016025049/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2163/2048),(32960751997673/62500000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (175/512) (17943220587837/100000000000000) (147361008094259/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0060 ⟨(175/512),(17943220587837/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(175/512),(147361008094259/1000000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.lens (419/512) (87025092219621/200000000000000) (381593211900103/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0936 ⟨(419/512),(87025092219621/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(419/512),(381593211900103/1000000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (45/128) (184586923736483/1000000000000000) (37927692323479/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0072 ⟨(45/128),(184586923736483/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(45/128),(37927692323479/250000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.lens (705/1024) (72877829167877/200000000000000) (155999999436621/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0672 ⟨(705/1024),(72877829167877/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(705/1024),(155999999436621/500000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (49/128) (100549236231371/500000000000000) (165713031573143/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0108 ⟨(49/128),(100549236231371/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(49/128),(165713031573143/1000000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.lens (213/256) (44263164128889/100000000000000) (9731728121729/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(213/256),(44263164128889/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(213/256),(9731728121729/25000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (733/2048) (187938771279999/1000000000000000) (154544567244907/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0072 ⟨(733/2048),(187938771279999/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(733/2048),(154544567244907/1000000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.lens (717/1024) (370731799748291/1000000000000000) (39756697625499/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(717/1024),(370731799748291/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(717/1024),(39756697625499/125000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (399/1024) (40942774389561/200000000000000) (168793740384481/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0108 ⟨(399/1024),(40942774389561/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(399/1024),(168793740384481/1000000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.lens (1217/2048) (313634615531313/1000000000000000) (66176356043899/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0480 ⟨(1217/2048),(313634615531313/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1217/2048),(66176356043899/250000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (861/2048) (4419994365029/20000000000000) (36548231485319/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0156 ⟨(861/2048),(4419994365029/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(861/2048),(36548231485319/200000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.lens (535/1024) (137622877628541/500000000000000) (115068080455327/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0348 ⟨(535/1024),(137622877628541/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(535/1024),(115068080455327/500000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (477/1024) (245093906003049/1000000000000000) (101801343461217/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(477/1024),(245093906003049/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(477/1024),(101801343461217/500000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.lens (619/1024) (79784174608627/250000000000000) (134869992284269/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0504 ⟨(619/1024),(79784174608627/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(619/1024),(134869992284269/500000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (219/512) (224881452090571/1000000000000000) (9304158724641/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(219/512),(224881452090571/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(219/512),(9304158724641/50000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.lens (17/32) (279935176002407/1000000000000000) (117154695902981/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0360 ⟨(17/32),(279935176002407/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(17/32),(117154695902981/500000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (971/2048) (62376390662351/250000000000000) (207453976953523/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(971/2048),(62376390662351/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(971/2048),(207453976953523/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.lens (433/512) (450150274898999/1000000000000000) (397019207916329/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0996 ⟨(433/512),(450150274898999/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(433/512),(397019207916329/1000000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (745/2048) (95516849896297/500000000000000) (6286599969879/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0084 ⟨(745/2048),(95516849896297/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(745/2048),(6286599969879/40000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.lens (729/1024) (75416368611231/200000000000000) (324148603702411/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0720 ⟨(729/1024),(75416368611231/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(729/1024),(324148603702411/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (811/2048) (20807220000451/100000000000000) (171660349242529/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(811/2048),(20807220000451/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(811/2048),(171660349242529/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.lens (55/64) (28605101662649/62500000000000) (404845560741277/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1020 ⟨(55/64),(28605101662649/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(55/64),(404845560741277/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (757/2048) (19412952262809/100000000000000) (159789949091299/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0084 ⟨(757/2048),(19412952262809/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(757/2048),(159789949091299/1000000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.lens (741/1024) (76687884904209/200000000000000) (20642881788469/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(741/1024),(76687884904209/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(741/1024),(20642881788469/62500000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (825/2048) (1058450727027/5000000000000) (6990160048001/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(825/2048),(1058450727027/5000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(825/2048),(6990160048001/40000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.lens (629/1024) (324381205015327/1000000000000000) (137279368658523/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0528 ⟨(629/1024),(324381205015327/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(629/1024),(137279368658523/500000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (891/2048) (228764845228901/1000000000000000) (189433697299107/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(891/2048),(228764845228901/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(891/2048),(189433697299107/1000000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.lens (553/1024) (142313811270873/500000000000000) (238498586719997/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0384 ⟨(553/1024),(142313811270873/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(553/1024),(238498586719997/1000000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (987/2048) (31707485622551/125000000000000) (211090004717303/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0276 ⟨(987/2048),(31707485622551/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(987/2048),(211090004717303/1000000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.lens (1279/2048) (65978535023263/200000000000000) (55928826452461/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0540 ⟨(1279/2048),(65978535023263/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1279/2048),(55928826452461/200000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (905/2048) (232390869441697/1000000000000000) (19256867781729/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(905/2048),(232390869441697/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(905/2048),(19256867781729/100000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.lens (1125/2048) (289584104785311/1000000000000000) (242938208151849/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0396 ⟨(1125/2048),(289584104785311/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1125/2048),(242938208151849/1000000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (1003/2048) (257816354987699/1000000000000000) (214737200113827/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0288 ⟨(1003/2048),(257816354987699/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1003/2048),(214737200113827/1000000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (157/76) (10815124831967811/1000000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(157/76),(10815124831967811/1000000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (145/512) (7427517567907/50000000000000) (24299075311077/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0024 ⟨(145/512),(7427517567907/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(145/512),(24299075311077/200000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (471/424) (320339744519257/200000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(471/424),(320339744519257/200000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (309/1024) (158321445778211/1000000000000000) (129645370787821/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0024 ⟨(309/1024),(158321445778211/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(309/1024),(129645370787821/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (3829/1824) (2890811346956951/250000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(3829/1824),(2890811346956951/250000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (589/2048) (150863915841349/1000000000000000) (123422438934919/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0024 ⟨(589/2048),(150863915841349/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(589/2048),(123422438934919/1000000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (3829/3392) (332071104226343/200000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(3829/3392),(332071104226343/200000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (157/512) (160893993914819/1000000000000000) (131796129364447/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0036 ⟨(157/512),(160893993914819/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(157/512),(131796129364447/1000000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.lens (2835/2048) (759595356067803/1000000000000000) (198125989731357/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2088 ⟨(2835/2048),(759595356067803/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2835/2048),(198125989731357/250000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (331/1024) (169644596087673/1000000000000000) (139128400392519/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0048 ⟨(331/1024),(169644596087673/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(331/1024),(139128400392519/1000000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.lens (2197/2048) (288543567715281/500000000000000) (430956401427/800000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1452 ⟨(2197/2048),(288543567715281/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2197/2048),(430956401427/800000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (89/256) (182524752877903/1000000000000000) (7498471824349/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0060 ⟨(89/256),(182524752877903/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(89/256),(7498471824349/50000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.lens (719/512) (771748525300481/1000000000000000) (406132398628521/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2136 ⟨(719/512),(771748525300481/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(719/512),(406132398628521/500000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (21/64) (43054873762223/250000000000000) (3532273054757/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0048 ⟨(21/64),(43054873762223/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(21/64),(3532273054757/25000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.lens (2231/2048) (586542344169533/1000000000000000) (137549423942663/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1488 ⟨(2231/2048),(586542344169533/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2231/2048),(137549423942663/250000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (723/2048) (1158502102733/6250000000000) (152364266002723/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0072 ⟨(723/2048),(1158502102733/6250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(723/2048),(152364266002723/1000000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.tail (1945/912) (12363116096810941/1000000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(1945/912),(12363116096810941/1000000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (599/2048) (153435005334609/1000000000000000) (62782960824677/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0024 ⟨(599/2048),(153435005334609/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(599/2048),(62782960824677/500000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.tail (1945/1696) (860580213263811/500000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(1945/1696),(860580213263811/500000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (319/1024) (163467061720373/1000000000000000) (33487371088949/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0036 ⟨(319/1024),(163467061720373/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(319/1024),(33487371088949/250000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.tail (1317/608) (6609158350307149/500000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(1317/608),(6609158350307149/500000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.tail (3951/3392) (1784192105932559/1000000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(3951/3392),(1784192105932559/1000000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.lens (81/256) (33208131555337/200000000000000) (68052740465407/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0036 ⟨(81/256),(33208131555337/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(81/256),(68052740465407/500000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (1459/1024) (196065074923263/250000000000000) (104132799515901/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2172 ⟨(1459/1024),(196065074923263/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1459/1024),(104132799515901/125000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.lens (283/256) (297872493810071/500000000000000) (561538419798367/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1524 ⟨(283/256),(297872493810071/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(283/256),(561538419798367/1000000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (735/2048) (188454531235287/1000000000000000) (30996199130111/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0072 ⟨(735/2048),(188454531235287/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(735/2048),(30996199130111/200000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.lens (2959/2048) (199134153210559/250000000000000) (213483141823839/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2220 ⟨(2959/2048),(199134153210559/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2959/2048),(213483141823839/250000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (347/1024) (177886247488231/1000000000000000) (18257297367657/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0060 ⟨(347/1024),(177886247488231/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(347/1024),(18257297367657/125000000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.lens (2297/2048) (604973355451333/1000000000000000) (573059322491339/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1560 ⟨(2297/2048),(604973355451333/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2297/2048),(573059322491339/1000000000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (373/1024) (191291650661863/1000000000000000) (157383571379131/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0084 ⟨(373/1024),(191291650661863/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(373/1024),(157383571379131/1000000000000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.lens (447/512) (116306491118759/250000000000000) (51593792349941/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(447/512),(116306491118759/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(447/512),(51593792349941/125000000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.lens (385/1024) (197484357502691/1000000000000000) (81319419229447/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(385/1024),(197484357502691/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(385/1024),(81319419229447/500000000000000)⟩ (by decide +kernel))
private def w120 := EndpointWitness.lens (753/1024) (38980469428747/100000000000000) (336467158261059/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(753/1024),(38980469428747/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(753/1024),(336467158261059/1000000000000000)⟩ (by decide +kernel))
private def w121 := EndpointWitness.lens (419/1024) (215050879630543/1000000000000000) (177632861198927/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(419/1024),(215050879630543/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(419/1024),(177632861198927/1000000000000000)⟩ (by decide +kernel))
private def w122 := EndpointWitness.lens (227/256) (236391780046343/500000000000000) (105183938861729/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(227/256),(236391780046343/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(227/256),(105183938861729/250000000000000)⟩ (by decide +kernel))
private def w123 := EndpointWitness.lens (391/1024) (50145523061623/250000000000000) (165273465304449/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(391/1024),(50145523061623/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(391/1024),(165273465304449/1000000000000000)⟩ (by decide +kernel))
private def w124 := EndpointWitness.lens (765/1024) (396177803921541/1000000000000000) (68538567341073/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(765/1024),(396177803921541/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(765/1024),(68538567341073/200000000000000)⟩ (by decide +kernel))
private def w125 := EndpointWitness.lens (213/512) (21867146176913/100000000000000) (180739958865227/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0156 ⟨(213/512),(21867146176913/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(213/512),(180739958865227/1000000000000000)⟩ (by decide +kernel))
private def w126 := EndpointWitness.lens (325/512) (335409090971867/1000000000000000) (284756456393297/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0564 ⟨(325/512),(335409090971867/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(325/512),(284756456393297/1000000000000000)⟩ (by decide +kernel))
private def w127 := EndpointWitness.lens (115/256) (118138778552357/500000000000000) (195936134429203/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(115/256),(118138778552357/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(115/256),(195936134429203/1000000000000000)⟩ (by decide +kernel))
private def w128 := EndpointWitness.lens (1143/2048) (36785368306289/125000000000000) (247161286653557/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0408 ⟨(1143/2048),(36785368306289/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1143/2048),(247161286653557/1000000000000000)⟩ (by decide +kernel))
private def w129 := EndpointWitness.lens (255/512) (131117500078549/500000000000000) (43724966213821/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(255/512),(131117500078549/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(255/512),(43724966213821/200000000000000)⟩ (by decide +kernel))
private def w130 := EndpointWitness.lens (165/256) (340667504582271/1000000000000000) (18103183562111/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0588 ⟨(165/256),(340667504582271/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(165/256),(18103183562111/62500000000000)⟩ (by decide +kernel))
private def w131 := EndpointWitness.lens (935/2048) (240165993810783/1000000000000000) (39862521169353/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0216 ⟨(935/2048),(240165993810783/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(935/2048),(39862521169353/200000000000000)⟩ (by decide +kernel))
private def w132 := EndpointWitness.lens (1161/2048) (298984985227929/1000000000000000) (50280275507183/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0432 ⟨(1161/2048),(298984985227929/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(1161/2048),(50280275507183/200000000000000)⟩ (by decide +kernel))
private def w133 := EndpointWitness.lens (259/512) (16649751257689/62500000000000) (222295766366499/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(259/512),(16649751257689/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(259/512),(222295766366499/1000000000000000)⟩ (by decide +kernel))
private def w134 := EndpointWitness.lens (461/512) (480354688631193/1000000000000000) (13400127630397/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(461/512),(480354688631193/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(461/512),(13400127630397/31250000000000)⟩ (by decide +kernel))
private def w135 := EndpointWitness.lens (795/2048) (637309481673/3125000000000) (42033258329423/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0108 ⟨(795/2048),(637309481673/3125000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(795/2048),(42033258329423/250000000000000)⟩ (by decide +kernel))
private def w136 := EndpointWitness.lens (1553/2048) (80458573117203/200000000000000) (348702013611933/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(1553/2048),(80458573117203/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1553/2048),(348702013611933/1000000000000000)⟩ (by decide +kernel))
private def w137 := EndpointWitness.lens (865/2048) (22203468675081/100000000000000) (183631539974787/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(865/2048),(22203468675081/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(865/2048),(183631539974787/1000000000000000)⟩ (by decide +kernel))
private def w138 := EndpointWitness.lens (117/128) (121984907242431/250000000000000) (436957660925801/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(117/128),(121984907242431/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(117/128),(436957660925801/1000000000000000)⟩ (by decide +kernel))
private def w139 := EndpointWitness.lens (807/2048) (207038746928777/1000000000000000) (42694424672379/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(807/2048),(207038746928777/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(807/2048),(42694424672379/250000000000000)⟩ (by decide +kernel))
private def w140 := EndpointWitness.lens (1577/2048) (204340886470079/500000000000000) (71003663206217/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(1577/2048),(204340886470079/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1577/2048),(71003663206217/200000000000000)⟩ (by decide +kernel))
private def w141 := EndpointWitness.lens (879/2048) (225657997000261/1000000000000000) (93376296553581/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0180 ⟨(879/2048),(225657997000261/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(879/2048),(93376296553581/500000000000000)⟩ (by decide +kernel))
private def w142 := EndpointWitness.lens (1341/2048) (43274231049637/125000000000000) (294817624005431/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0600 ⟨(1341/2048),(43274231049637/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1341/2048),(294817624005431/1000000000000000)⟩ (by decide +kernel))
private def w143 := EndpointWitness.lens (475/1024) (244056210376111/1000000000000000) (202698268548979/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(475/1024),(244056210376111/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(475/1024),(202698268548979/1000000000000000)⟩ (by decide +kernel))
private def w144 := EndpointWitness.lens (1179/2048) (151845138903929/500000000000000) (127829416253721/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0444 ⟨(1179/2048),(151845138903929/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(1179/2048),(127829416253721/500000000000000)⟩ (by decide +kernel))
private def w145 := EndpointWitness.lens (263/512) (2113744569047/7812500000000) (7061829974577/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(263/512),(2113744569047/7812500000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(263/512),(7061829974577/31250000000000)⟩ (by decide +kernel))
private def w146 := EndpointWitness.lens (681/1024) (351725417912317/1000000000000000) (15000654508033/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0624 ⟨(681/1024),(351725417912317/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(681/1024),(15000654508033/50000000000000)⟩ (by decide +kernel))
private def w147 := EndpointWitness.lens (241/512) (247688712285183/1000000000000000) (102933335006383/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(241/512),(247688712285183/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(241/512),(102933335006383/500000000000000)⟩ (by decide +kernel))
private def w148 := EndpointWitness.lens (599/1024) (154330284250479/500000000000000) (16260752764649/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0468 ⟨(599/1024),(154330284250479/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(599/1024),(16260752764649/62500000000000)⟩ (by decide +kernel))
private def w149 := EndpointWitness.lens (1069/2048) (274985319485881/1000000000000000) (229904776084727/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0348 ⟨(1069/2048),(274985319485881/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1069/2048),(229904776084727/1000000000000000)⟩ (by decide +kernel))
private def w150 := EndpointWitness.tail (1003/456) (1413267456436891/100000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(1003/456),(1413267456436891/100000000000000)⟩ (by decide +kernel))
private def w151 := EndpointWitness.lens (617/2048) (158064219216379/1000000000000000) (12943043599949/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0024 ⟨(617/2048),(158064219216379/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(617/2048),(12943043599949/100000000000000)⟩ (by decide +kernel))
private def w152 := EndpointWitness.tail (1003/848) (1849532107413331/1000000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(1003/848),(1849532107413331/1000000000000000)⟩ (by decide +kernel))
private def w153 := EndpointWitness.lens (329/1024) (168614790680399/1000000000000000) (138264164446499/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0048 ⟨(329/1024),(168614790680399/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(329/1024),(138264164446499/1000000000000000)⟩ (by decide +kernel))
private def w154 := EndpointWitness.tail (4073/1824) (3777570451407729/250000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(4073/1824),(3777570451407729/250000000000000)⟩ (by decide +kernel))
private def w155 := EndpointWitness.lens (627/2048) (160636715857529/1000000000000000) (131580937411799/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0036 ⟨(627/2048),(160636715857529/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(627/2048),(131580937411799/1000000000000000)⟩ (by decide +kernel))
private def w156 := EndpointWitness.tail (4073/3392) (1917264965458879/1000000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(4073/3392),(1917264965458879/1000000000000000)⟩ (by decide +kernel))
private def w157 := EndpointWitness.lens (167/512) (171189469043249/1000000000000000) (70212790225701/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0048 ⟨(167/512),(171189469043249/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(167/512),(70212790225701/500000000000000)⟩ (by decide +kernel))
private def w158 := EndpointWitness.lens (2999/2048) (161714928001137/200000000000000) (218715109968103/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2256 ⟨(2999/2048),(161714928001137/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2999/2048),(218715109968103/250000000000000)⟩ (by decide +kernel))
private def w159 := EndpointWitness.lens (11/32) (180462961048921/1000000000000000) (74115006050043/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0060 ⟨(11/32),(180462961048921/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(11/32),(74115006050043/500000000000000)⟩ (by decide +kernel))
private def w160 := EndpointWitness.lens (2331/2048) (153627222785501/250000000000000) (585124300160943/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1584 ⟨(2331/2048),(153627222785501/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2331/2048),(585124300160943/1000000000000000)⟩ (by decide +kernel))
private def w161 := EndpointWitness.lens (95/64) (820978055826347/1000000000000000) (224230149945093/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2292 ⟨(95/64),(820978055826347/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(95/64),(224230149945093/250000000000000)⟩ (by decide +kernel))
private def w162 := EndpointWitness.lens (715/2048) (18329802229289/100000000000000) (75311105680257/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0072 ⟨(715/2048),(18329802229289/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(715/2048),(75311105680257/500000000000000)⟩ (by decide +kernel))
private def w163 := EndpointWitness.lens (591/512) (311895644829727/500000000000000) (298515103750967/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1620 ⟨(591/512),(311895644829727/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(591/512),(298515103750967/500000000000000)⟩ (by decide +kernel))
private def w164 := EndpointWitness.lens (769/2048) (197226254946931/1000000000000000) (40604874764897/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(769/2048),(197226254946931/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(769/2048),(40604874764897/250000000000000)⟩ (by decide +kernel))
private def w165 := EndpointWitness.tail (689/304) (1615551360824647/100000000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(689/304),(1615551360824647/100000000000000)⟩ (by decide +kernel))
private def w166 := EndpointWitness.lens (159/512) (10184525385877/62500000000000) (5340744139157/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0036 ⟨(159/512),(10184525385877/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0577 ⟨(159/512),(5340744139157/40000000000000)⟩ (by decide +kernel))
private def w167 := EndpointWitness.tail (39/32) (1987478310347903/1000000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(39/32),(1987478310347903/1000000000000000)⟩ (by decide +kernel))
private def w168 := EndpointWitness.lens (339/1024) (173764701492317/1000000000000000) (142589774689143/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0048 ⟨(339/1024),(173764701492317/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(339/1024),(142589774689143/1000000000000000)⟩ (by decide +kernel))
private def w169 := EndpointWitness.tail (4195/1824) (1079565487690697/62500000000000) (fun _ h ht => soundTailReplay2880 h ht ⟨(4195/1824),(1079565487690697/62500000000000)⟩ (by decide +kernel))
private def w170 := EndpointWitness.lens (645/2048) (165268522982251/1000000000000000) (27091680379391/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0036 ⟨(645/2048),(165268522982251/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(645/2048),(27091680379391/200000000000000)⟩ (by decide +kernel))
private def w171 := EndpointWitness.tail (4195/3392) (2060262981521671/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(4195/3392),(2060262981521671/1000000000000000)⟩ (by decide +kernel))
private def w172 := EndpointWitness.lens (43/128) (176340496670287/1000000000000000) (72378396550981/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0048 ⟨(43/128),(176340496670287/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0641 ⟨(43/128),(72378396550981/500000000000000)⟩ (by decide +kernel))
private def w173 := EndpointWitness.lens (3081/2048) (833448559771639/1000000000000000) (36785104894609/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2340 ⟨(3081/2048),(833448559771639/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3081/2048),(36785104894609/40000000000000)⟩ (by decide +kernel))
private def w174 := EndpointWitness.lens (363/1024) (5816681353183/31250000000000) (76509017861153/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0072 ⟨(363/1024),(5816681353183/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(363/1024),(76509017861153/500000000000000)⟩ (by decide +kernel))
private def w175 := EndpointWitness.lens (2397/2048) (39568825762981/62500000000000) (12182713794421/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1656 ⟨(2397/2048),(39568825762981/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2397/2048),(12182713794421/20000000000000)⟩ (by decide +kernel))
private def w176 := EndpointWitness.lens (195/512) (100032869087133/500000000000000) (82417015810331/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(195/512),(100032869087133/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(195/512),(82417015810331/500000000000000)⟩ (by decide +kernel))
private def w177 := EndpointWitness.lens (3121/2048) (845681405795599/1000000000000000) (188487024112969/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2376 ⟨(3121/2048),(845681405795599/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3121/2048),(188487024112969/200000000000000)⟩ (by decide +kernel))
private def w178 := EndpointWitness.lens (23/64) (94356210196541/500000000000000) (151561773613/976562500000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0072 ⟨(23/64),(94356210196541/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(23/64),(151561773613/976562500000)⟩ (by decide +kernel))
private def w179 := EndpointWitness.lens (1215/1024) (3212196386437/5000000000000) (621447658540521/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1692 ⟨(1215/1024),(3212196386437/5000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1215/1024),(621447658540521/1000000000000000)⟩ (by decide +kernel))
private def w180 := EndpointWitness.lens (99/256) (20316425618149/100000000000000) (83736315120943/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0108 ⟨(99/256),(20316425618149/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(99/256),(83736315120943/500000000000000)⟩ (by decide +kernel))
private def w181 := EndpointWitness.lens (475/512) (19821546551873/40000000000000) (445198886538781/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(475/512),(19821546551873/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(475/512),(445198886538781/1000000000000000)⟩ (by decide +kernel))
private def w182 := EndpointWitness.lens (819/2048) (105069716391243/500000000000000) (173427312302733/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(819/2048),(105069716391243/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(819/2048),(173427312302733/1000000000000000)⟩ (by decide +kernel))
private def w183 := EndpointWitness.lens (1601/2048) (83015795443907/200000000000000) (180691293662201/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(1601/2048),(83015795443907/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1601/2048),(180691293662201/500000000000000)⟩ (by decide +kernel))
private def w184 := EndpointWitness.lens (223/512) (22902379784823/100000000000000) (94828686060267/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(223/512),(22902379784823/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(223/512),(94828686060267/500000000000000)⟩ (by decide +kernel))
private def w185 := EndpointWitness.lens (1927/2048) (100575984221893/200000000000000) (453231101130139/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(1927/2048),(100575984221893/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1927/2048),(453231101130139/1000000000000000)⟩ (by decide +kernel))
private def w186 := EndpointWitness.lens (13/32) (42699925002287/200000000000000) (176303409445857/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(13/32),(42699925002287/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(13/32),(176303409445857/1000000000000000)⟩ (by decide +kernel))
private def w187 := EndpointWitness.lens (203/256) (421217562664121/1000000000000000) (367527781477649/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(203/256),(421217562664121/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(203/256),(367527781477649/1000000000000000)⟩ (by decide +kernel))
private def w188 := EndpointWitness.lens (453/1024) (58162482038513/250000000000000) (192792897980067/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(453/1024),(58162482038513/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(453/1024),(192792897980067/1000000000000000)⟩ (by decide +kernel))
private def w189 := EndpointWitness.lens (691/1024) (71399705148659/200000000000000) (304988501055737/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0648 ⟨(691/1024),(71399705148659/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(691/1024),(304988501055737/1000000000000000)⟩ (by decide +kernel))
private def w190 := EndpointWitness.lens (979/2048) (12579122886381/50000000000000) (104635304365923/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(979/2048),(12579122886381/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(979/2048),(104635304365923/500000000000000)⟩ (by decide +kernel))
private def w191 := EndpointWitness.lens (19/32) (313372728837813/1000000000000000) (52893263097403/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0480 ⟨(19/32),(313372728837813/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(19/32),(52893263097403/200000000000000)⟩ (by decide +kernel))
private def w192 := EndpointWitness.lens (1085/2048) (5583067945103/20000000000000) (116806376901459/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0360 ⟨(1085/2048),(5583067945103/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1085/2048),(116806376901459/500000000000000)⟩ (by decide +kernel))
private def w193 := EndpointWitness.lens (1403/2048) (362540575798191/1000000000000000) (38780253668791/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0660 ⟨(1403/2048),(362540575798191/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1403/2048),(38780253668791/125000000000000)⟩ (by decide +kernel))
private def w194 := EndpointWitness.lens (497/1024) (127739037051817/500000000000000) (106342132732539/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0276 ⟨(497/1024),(127739037051817/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(497/1024),(106342132732539/500000000000000)⟩ (by decide +kernel))
private def w195 := EndpointWitness.lens (617/1024) (31808831819087/100000000000000) (53755810678051/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0504 ⟨(617/1024),(31808831819087/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(617/1024),(53755810678051/200000000000000)⟩ (by decide +kernel))
private def w196 := EndpointWitness.lens (1101/2048) (283323858450963/1000000000000000) (237333300699267/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0372 ⟨(1101/2048),(283323858450963/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1101/2048),(237333300699267/1000000000000000)⟩ (by decide +kernel))
private def w197 := EndpointWitness.lens (1955/2048) (510507479723943/1000000000000000) (28853234099723/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(1955/2048),(510507479723943/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1955/2048),(28853234099723/62500000000000)⟩ (by decide +kernel))
private def w198 := EndpointWitness.lens (211/512) (216602387455047/1000000000000000) (89481802542891/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(211/512),(216602387455047/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(211/512),(89481802542891/500000000000000)⟩ (by decide +kernel))
private def w199 := EndpointWitness.lens (919/2048) (236018390519397/1000000000000000) (2446391985057/12500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(919/2048),(236018390519397/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(919/2048),(2446391985057/12500000000000)⟩ (by decide +kernel))
private def w200 := EndpointWitness.lens (1983/2048) (518149994254811/1000000000000000) (23508378099749/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(1983/2048),(518149994254811/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1983/2048),(23508378099749/50000000000000)⟩ (by decide +kernel))
private def w201 := EndpointWitness.lens (107/256) (219706170450987/1000000000000000) (181629012355229/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0156 ⟨(107/256),(219706170450987/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(107/256),(181629012355229/1000000000000000)⟩ (by decide +kernel))
private def w202 := EndpointWitness.lens (209/256) (434054150967291/1000000000000000) (380502587649083/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0936 ⟨(209/256),(434054150967291/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(209/256),(380502587649083/1000000000000000)⟩ (by decide +kernel))
private def w203 := EndpointWitness.lens (933/2048) (239647433420801/1000000000000000) (39772376494681/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0216 ⟨(933/2048),(239647433420801/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(933/2048),(39772376494681/200000000000000)⟩ (by decide +kernel))
private def w204 := EndpointWitness.lens (1683/2048) (87400170597377/200000000000000) (383505349487149/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0936 ⟨(1683/2048),(87400170597377/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1683/2048),(383505349487149/1000000000000000)⟩ (by decide +kernel))
private def w205 := EndpointWitness.lens (939/2048) (60300802397317/250000000000000) (200214543208957/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(939/2048),(60300802397317/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(939/2048),(200214543208957/1000000000000000)⟩ (by decide +kernel))
private def w206 := EndpointWitness.lens (1423/2048) (367823841705401/1000000000000000) (78818485131779/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(1423/2048),(367823841705401/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1423/2048),(78818485131779/250000000000000)⟩ (by decide +kernel))
private def w207 := EndpointWitness.lens (1009/2048) (129687796350281/500000000000000) (54026955745293/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0288 ⟨(1009/2048),(129687796350281/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1009/2048),(54026955745293/250000000000000)⟩ (by decide +kernel))
private def w208 := EndpointWitness.lens (313/512) (161403697289343/500000000000000) (68277657074739/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0516 ⟨(313/512),(161403697289343/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(313/512),(68277657074739/250000000000000)⟩ (by decide +kernel))
private def w209 := EndpointWitness.lens (1117/2048) (287496742188929/1000000000000000) (24106665412477/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0384 ⟨(1117/2048),(287496742188929/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1117/2048),(24106665412477/100000000000000)⟩ (by decide +kernel))
private def w210 := EndpointWitness.lens (1261/2048) (81292064658877/250000000000000) (27528359670009/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0528 ⟨(1261/2048),(81292064658877/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1261/2048),(27528359670009/100000000000000)⟩ (by decide +kernel))
private def w211 := EndpointWitness.lens (563/1024) (57969013725929/200000000000000) (121586191618899/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0396 ⟨(563/1024),(57969013725929/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(563/1024),(121586191618899/500000000000000)⟩ (by decide +kernel))
private def w212 := EndpointWitness.lens (361/512) (14935069784139/40000000000000) (1001837744697/3125000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0708 ⟨(361/512),(14935069784139/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(361/512),(1001837744697/3125000000000)⟩ (by decide +kernel))
private def w213 := EndpointWitness.lens (1023/2048) (263015020660009/1000000000000000) (54828059683183/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(1023/2048),(263015020660009/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1023/2048),(54828059683183/250000000000000)⟩ (by decide +kernel))
private def w214 := EndpointWitness.lens (727/1024) (188011491528039/500000000000000) (323129844817871/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0720 ⟨(727/1024),(188011491528039/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(727/1024),(323129844817871/1000000000000000)⟩ (by decide +kernel))
private def w215 := EndpointWitness.lens (1031/2048) (132547729954057/500000000000000) (221147336070327/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(1031/2048),(132547729954057/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1031/2048),(221147336070327/1000000000000000)⟩ (by decide +kernel))
private def w216 := EndpointWitness.lens (635/1024) (327530016364577/1000000000000000) (277461415458041/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0540 ⟨(635/1024),(327530016364577/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(635/1024),(277461415458041/1000000000000000)⟩ (by decide +kernel))
private def w217 := EndpointWitness.lens (567/1024) (18245820594351/62500000000000) (245047642666993/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0408 ⟨(567/1024),(18245820594351/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(567/1024),(245047642666993/1000000000000000)⟩ (by decide +kernel))
private def w218 := EndpointWitness.lens (571/1024) (11760872653523/40000000000000) (49385245618923/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0408 ⟨(571/1024),(11760872653523/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(571/1024),(49385245618923/200000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.splitT (.leaf (w2, w3)) (.leaf (w4, w5)))) (.splitM (.leaf (w6, w7)) (.splitT (.leaf (w8, w9)) (.leaf (w10, w11))))) (.splitT (.splitM (.splitT (.leaf (w12, w13)) (.leaf (w14, w15))) (.splitT (.leaf (w16, w17)) (.leaf (w18, w19)))) (.splitM (.splitT (.leaf (w20, w21)) (.splitM (.leaf (w22, w23)) (.leaf (w24, w25)))) (.splitT (.leaf (w26, w27)) (.splitM (.leaf (w28, w29)) (.leaf (w30, w31))))))) (.splitM (.splitT (.splitM (.splitT (.leaf (w32, w33)) (.leaf (w34, w35))) (.splitT (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))) (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))))) (.splitM (.splitT (.leaf (w44, w45)) (.leaf (w46, w47))) (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitM (.leaf (w52, w53)) (.leaf (w54, w55)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w56, w57)) (.leaf (w58, w59))) (.splitM (.leaf (w60, w61)) (.leaf (w62, w63)))) (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71))))) (.splitM (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79)))) (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87)))))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95)))) (.splitT (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))) (.splitM (.leaf (w100, w101)) (.leaf (w102, w103))))) (.splitM (.splitT (.splitM (.leaf (w104, w105)) (.leaf (w106, w107))) (.splitM (.leaf (w108, w11)) (.leaf (w109, w110)))) (.splitT (.splitM (.leaf (w111, w15)) (.leaf (w112, w113))) (.splitM (.leaf (w114, w115)) (.leaf (w116, w117)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w118, w119)) (.leaf (w120, w121))) (.splitM (.leaf (w122, w123)) (.leaf (w124, w125)))) (.splitT (.splitM (.leaf (w126, w127)) (.leaf (w128, w129))) (.splitM (.leaf (w130, w131)) (.leaf (w132, w133))))) (.splitM (.splitT (.splitM (.leaf (w134, w135)) (.leaf (w136, w137))) (.splitM (.leaf (w138, w139)) (.leaf (w140, w141)))) (.splitT (.splitM (.leaf (w142, w143)) (.leaf (w144, w145))) (.splitM (.leaf (w146, w147)) (.leaf (w148, w149))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w150, w151)) (.leaf (w152, w153))) (.splitM (.leaf (w154, w155)) (.leaf (w156, w157)))) (.splitT (.splitM (.leaf (w158, w159)) (.leaf (w160, w77))) (.splitM (.leaf (w161, w162)) (.leaf (w163, w164))))) (.splitM (.splitT (.splitM (.leaf (w165, w166)) (.leaf (w167, w168))) (.splitM (.leaf (w169, w170)) (.leaf (w171, w172)))) (.splitT (.splitM (.leaf (w173, w174)) (.leaf (w175, w176))) (.splitM (.leaf (w177, w178)) (.leaf (w179, w180)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w181, w182)) (.leaf (w183, w184))) (.splitM (.leaf (w185, w186)) (.leaf (w187, w188)))) (.splitT (.splitM (.leaf (w189, w190)) (.leaf (w191, w192))) (.splitM (.leaf (w193, w194)) (.leaf (w195, w196))))) (.splitM (.splitT (.splitM (.leaf (w197, w198)) (.leaf (w22, w199))) (.splitM (.leaf (w200, w201)) (.splitT (.leaf (w202, w203)) (.leaf (w204, w205))))) (.splitT (.splitM (.leaf (w206, w207)) (.splitT (.leaf (w208, w209)) (.leaf (w210, w211)))) (.splitM (.splitT (.leaf (w212, w213)) (.leaf (w214, w215))) (.splitT (.leaf (w216, w217)) (.leaf (w84, w218)))))))))

private theorem verified_witnesses : tree_Lemma22Part0001.checkWitness ⟨(41/320),(133/800),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0001 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0001.AllLeaves (TimeAreaData Y) ⟨(41/320),(133/800),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0001 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0001
