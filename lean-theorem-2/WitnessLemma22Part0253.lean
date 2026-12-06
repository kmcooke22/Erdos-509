import WitnessEndpoint
import Lemma22Part0253
import DenseClockReplay1008
import DenseClockReplay1020
import DenseClockReplay1032
import DenseClockReplay1044
import DenseClockReplay1128
import DenseClockReplay1140
import DenseClockReplay1152
import DenseClockReplay1164
import DenseClockReplay1272
import DenseClockReplay1284
import DenseClockReplay1296
import DenseClockReplay1308
import DenseClockReplay1344
import DenseClockReplay1356
import DenseClockReplay1368
import DenseClockReplay1380
import DenseClockReplay1428
import DenseClockReplay1440
import DenseClockReplay1452
import DenseClockReplay1464
import DenseClockReplay1512
import DenseClockReplay1608
import DenseClockReplay1620
import DenseClockReplay1632
import DenseClockReplay1644
import DenseClockReplay1656
import DenseClockReplay1704
import DenseClockReplay1716
import DenseClockReplay1728
import DenseClockReplay1740
import DenseClockReplay1752
import DenseClockReplay1824
import DenseClockReplay1836
import DenseClockReplay1848
import DenseClockReplay1860
import DenseClockReplay1872
import DenseClockReplay1944
import DenseClockReplay1956
import DenseClockReplay1968
import DenseClockReplay1980
import DenseClockReplay1992
import DenseClockReplay2076
import DenseClockReplay2088
import DenseClockReplay2100
import DenseClockReplay2112
import DenseClockReplay2124
import DenseClockReplay2220
import DenseClockReplay2232
import DenseClockReplay2244
import DenseClockReplay2256
import DenseClockReplay2268
import DenseClockReplay2376
import DenseClockReplay2388
import DenseClockReplay2400
import DenseClockReplay2412
import DenseClockReplay2424
import DenseClockReplay2436
import LensAreaReplay1729
import LensAreaReplay1857
import LensAreaReplay1985
import LensAreaReplay2049
import LensAreaReplay2113
import LensAreaReplay2177
import LensAreaReplay2241
import LensAreaReplay2305
import LensAreaReplay2369
import LensAreaReplay2433
import LensAreaReplay2561
import LensAreaReplay2625
import LensAreaReplay2689
import LensAreaReplay2817
import LensAreaReplay2945
import LensAreaReplay3009
import LensAreaReplay3073
import LensAreaReplay3137
import TailReplay0192
import TailReplay0256
import TailReplay0320
import TailReplay0384
import TailReplay0704
import TailReplay0768
import TailReplay0832
import TailReplay1088
import TailReplay1152
import TailReplay1216
import TailReplay1472
import TailReplay1536
import TailReplay1600
import TailReplay1792
import TailReplay1856
import TailReplay2048
import TailReplay2240
import TailReplay2432
import TailReplay2624
import TailReplay2816
import TailReplay3264

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (2711/848) (103879812204663451/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(2711/848),(103879812204663451/1000000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (877/1024) (228033340743369/500000000000000) (10079048933087/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1008 ⟨(877/1024),(228033340743369/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(877/1024),(10079048933087/25000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (10905/3392) (107684058989921547/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(10905/3392),(107684058989921547/1000000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (1763/2048) (458489322603321/1000000000000000) (405688711461441/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1020 ⟨(1763/2048),(458489322603321/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1763/2048),(405688711461441/1000000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (2711/1240) (13762497214013209/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(2711/1240),(13762497214013209/1000000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (1873/2048) (488210778679981/1000000000000000) (437250466678951/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(1873/2048),(488210778679981/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1873/2048),(437250466678951/1000000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (21749/9920) (6966399401546721/500000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(21749/9920),(6966399401546721/500000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (939/1024) (97913359468823/200000000000000) (219358088089471/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(939/1024),(97913359468823/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(939/1024),(219358088089471/500000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (2711/1436) (3788558071399543/500000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(2711/1436),(3788558071399543/500000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (2009/2048) (26263013386627/50000000000000) (478162668350541/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(2009/2048),(26263013386627/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2009/2048),(478162668350541/1000000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (2711/1632) (601835596998759/125000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(2711/1632),(601835596998759/125000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (2085/2048) (273060930231861/500000000000000) (100407565583291/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1344 ⟨(2085/2048),(273060930231861/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2085/2048),(100407565583291/200000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (21749/11488) (7658012216595503/1000000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(21749/11488),(7658012216595503/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (1007/1024) (526629156257371/1000000000000000) (59963755758969/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(1007/1024),(526629156257371/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1007/1024),(59963755758969/125000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (21749/13056) (1214971448875047/250000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(21749/13056),(1214971448875047/250000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (1045/1024) (27374924805563/50000000000000) (503635890236871/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1344 ⟨(1045/1024),(27374924805563/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1045/1024),(503635890236871/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (2181/992) (2821041551816969/200000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(2181/992),(2821041551816969/200000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1883/2048) (12273081684687/25000000000000) (220092348555731/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(1883/2048),(12273081684687/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1883/2048),(220092348555731/500000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (10905/5744) (7739771966575961/1000000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(10905/5744),(7739771966575961/1000000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (505/512) (264136239436329/500000000000000) (240785574172743/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(505/512),(264136239436329/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(505/512),(240785574172743/500000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (3635/2176) (61318889616319/12500000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(3635/2176),(61318889616319/12500000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (131/128) (549151150958103/1000000000000000) (505558148516161/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1356 ⟨(131/128),(549151150958103/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(131/128),(505558148516161/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (21871/11488) (7822404613664377/1000000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(21871/11488),(7822404613664377/1000000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (2025/2048) (264821231710451/500000000000000) (48312562658929/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(2025/2048),(264821231710451/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2025/2048),(48312562658929/100000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (21871/13056) (2475782440655527/500000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(21871/13056),(2475782440655527/500000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (2101/2048) (137632235547101/250000000000000) (507163870412097/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1356 ⟨(2101/2048),(137632235547101/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2101/2048),(507163870412097/1000000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (5483/1696) (111627623447168121/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(5483/1696),(111627623447168121/1000000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (1773/2048) (115295680877281/250000000000000) (408505750152739/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(1773/2048),(115295680877281/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1773/2048),(408505750152739/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (11027/3392) (115715607614950299/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(11027/3392),(115715607614950299/1000000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (891/1024) (463608213867351/1000000000000000) (411049745652443/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(891/1024),(463608213867351/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(891/1024),(411049745652443/1000000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (5483/2480) (1445645240344649/100000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(5483/2480),(1445645240344649/100000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (1893/2048) (98727513625187/200000000000000) (443130229249291/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(1893/2048),(98727513625187/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1893/2048),(443130229249291/1000000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (5483/2872) (7905919477230769/1000000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(5483/2872),(7905919477230769/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (2031/2048) (265643553169849/500000000000000) (484995296262693/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(2031/2048),(265643553169849/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2031/2048),(484995296262693/1000000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (5483/3264) (624756369102917/125000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(5483/3264),(624756369102917/125000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (2107/2048) (138045747255551/250000000000000) (509095370869293/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1368 ⟨(2107/2048),(138045747255551/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2107/2048),(509095370869293/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (21993/11488) (3995162988071113/500000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(21993/11488),(3995162988071113/500000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (509/512) (532658195382347/1000000000000000) (486556953201113/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1296 ⟨(509/512),(532658195382347/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(509/512),(486556953201113/1000000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (7331/4352) (2522486721450779/500000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(7331/4352),(2522486721450779/500000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (33/32) (69195243082617/125000000000000) (255354418530933/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1368 ⟨(33/32),(69195243082617/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(33/32),(255354418530933/500000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (11027/4960) (3704110915319719/250000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(11027/4960),(3704110915319719/250000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (1903/2048) (496353693963807/1000000000000000) (111521793935343/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(1903/2048),(496353693963807/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1903/2048),(111521793935343/250000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (11027/5744) (8075633629824909/1000000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(11027/5744),(8075633629824909/1000000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (2041/2048) (534029789281647/1000000000000000) (122030474817213/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1296 ⟨(2041/2048),(534029789281647/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2041/2048),(122030474817213/250000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (11027/6528) (1273084112177997/250000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(11027/6528),(1273084112177997/250000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (1059/1024) (138804348526149/250000000000000) (102529936392889/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1380 ⟨(1059/1024),(138804348526149/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(1059/1024),(102529936392889/200000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (22115/13056) (205605764235431/40000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(22115/13056),(205605764235431/40000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (2047/2048) (267838185428631/500000000000000) (30625262458249/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨(2047/2048),(267838185428631/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2047/2048),(30625262458249/62500000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (2711/1828) (33718103819211/10000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(2711/1828),(33718103819211/10000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (1083/1024) (568488963173583/1000000000000000) (528364128247969/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1428 ⟨(1083/1024),(568488963173583/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(1083/1024),(528364128247969/1000000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (2711/2024) (158125174990011/62500000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(2711/2024),(158125174990011/62500000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (1127/1024) (118590723528791/200000000000000) (558083085913337/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1512 ⟨(1127/1024),(118590723528791/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1127/1024),(558083085913337/1000000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (21749/16192) (1274568657865879/500000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(21749/16192),(1274568657865879/500000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (543/512) (114030290883743/200000000000000) (8286755789227/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1428 ⟨(543/512),(114030290883743/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(543/512),(8286755789227/15625000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (2711/2220) (499281424963681/250000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(2711/2220),(499281424963681/250000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (587/512) (619287333203707/1000000000000000) (591233139435057/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1608 ⟨(587/512),(619287333203707/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(587/512),(591233139435057/1000000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (2711/2416) (1638157201549027/1000000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(2711/2416),(1638157201549027/1000000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (2451/2048) (129679324685037/200000000000000) (314696666923697/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1704 ⟨(2451/2048),(129679324685037/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2451/2048),(314696666923697/500000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (21749/17760) (402178384492889/200000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(21749/17760),(402178384492889/200000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (2355/2048) (621257022491681/1000000000000000) (296881816873651/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1608 ⟨(2355/2048),(621257022491681/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2355/2048),(296881816873651/500000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (21749/19328) (824265046846323/500000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(21749/19328),(824265046846323/500000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (1229/1024) (20324531979701/31250000000000) (316030724402177/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1716 ⟨(1229/1024),(20324531979701/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1229/1024),(316030724402177/500000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (10905/8096) (2568416546759/1000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(10905/8096),(2568416546759/1000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (2177/2048) (571537473740157/1000000000000000) (266006691579963/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1440 ⟨(2177/2048),(571537473740157/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2177/2048),(266006691579963/500000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (21871/16192) (517568317481693/200000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(21871/16192),(517568317481693/200000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (2183/2048) (573201431712851/1000000000000000) (53401159969621/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1440 ⟨(2183/2048),(573201431712851/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2183/2048),(53401159969621/100000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (727/592) (101237651794449/50000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(727/592),(101237651794449/50000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (2361/2048) (311473153543217/500000000000000) (595939707154991/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1620 ⟨(2361/2048),(311473153543217/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2361/2048),(595939707154991/1000000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (10905/9664) (414742166875147/250000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(10905/9664),(414742166875147/250000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (77/64) (326045207952339/500000000000000) (634356279580789/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1728 ⟨(77/64),(326045207952339/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(77/64),(634356279580789/1000000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (21871/17760) (2038709694212381/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(21871/17760),(2038709694212381/1000000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (2367/2048) (624636499695267/1000000000000000) (598122357049203/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1620 ⟨(2367/2048),(624636499695267/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2367/2048),(598122357049203/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (21871/19328) (834736669436197/500000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(21871/19328),(834736669436197/500000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (1235/1024) (653796781597641/1000000000000000) (159164606980141/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1728 ⟨(1235/1024),(653796781597641/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1235/1024),(159164606980141/250000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (2711/2612) (1384266831691759/1000000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(2711/2612),(1384266831691759/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (2563/2048) (680372861212699/1000000000000000) (10520511573247/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1824 ⟨(2563/2048),(680372861212699/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2563/2048),(10520511573247/15625000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (2711/2808) (1197550637433597/1000000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(2711/2808),(1197550637433597/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (2685/2048) (715617594762181/1000000000000000) (724390333994167/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1944 ⟨(2685/2048),(715617594762181/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2685/2048),(724390333994167/1000000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (21749/20896) (696186213358219/500000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(21749/20896),(696186213358219/500000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (1285/1024) (136476626111029/200000000000000) (338074147643659/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1824 ⟨(1285/1024),(136476626111029/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(1285/1024),(338074147643659/500000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (1673/1728) (301018030488249/250000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(1673/1728),(301018030488249/250000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (673/512) (35882681594009/50000000000000) (363716251692649/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1956 ⟨(673/512),(35882681594009/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(673/512),(363716251692649/500000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (2711/3004) (52789717329373/50000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(2711/3004),(52789717329373/50000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (1409/1024) (754573432236331/1000000000000000) (392230767426107/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2076 ⟨(1409/1024),(754573432236331/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(1409/1024),(392230767426107/500000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.lens (3125/2048) (423454187259273/500000000000000) (118094079744149/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2376 ⟨(3125/2048),(423454187259273/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3125/2048),(118094079744149/125000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (741/512) (159607605883937/200000000000000) (856517395845509/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2220 ⟨(741/512),(159607605883937/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(741/512),(856517395845509/1000000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (21749/24032) (33161493204027/31250000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(21749/24032),(33161493204027/31250000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (2825/2048) (189160019123653/250000000000000) (787762598752679/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2088 ⟨(2825/2048),(189160019123653/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2825/2048),(787762598752679/1000000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.lens (3133/2048) (849364345888141/1000000000000000) (949408150758381/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2388 ⟨(3133/2048),(849364345888141/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3133/2048),(949408150758381/1000000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (743/512) (200110566683129/250000000000000) (430335721512491/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2232 ⟨(743/512),(200110566683129/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(743/512),(430335721512491/500000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (10905/10448) (17506568552167/12500000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(10905/10448),(17506568552167/12500000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (161/128) (684107350220407/1000000000000000) (339293816206381/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1836 ⟨(161/128),(684107350220407/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(161/128),(339293816206381/500000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (3635/3744) (151328640053517/125000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(3635/3744),(151328640053517/125000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (2699/2048) (28787648498913/40000000000000) (182621843700803/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1956 ⟨(2699/2048),(28787648498913/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2699/2048),(182621843700803/250000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (21871/20896) (1408726281979501/1000000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(21871/20896),(1408726281979501/1000000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (2583/2048) (686120266011513/1000000000000000) (340721969055119/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1836 ⟨(2583/2048),(686120266011513/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2583/2048),(340721969055119/500000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (21871/22464) (1217221826256863/1000000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(21871/22464),(1217221826256863/1000000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (2705/2048) (360719472060341/500000000000000) (366558009793959/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1968 ⟨(2705/2048),(360719472060341/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2705/2048),(366558009793959/500000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (10905/12016) (133321070802867/125000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(10905/12016),(133321070802867/125000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (177/128) (94838551128953/125000000000000) (791078377555751/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2088 ⟨(177/128),(94838551128953/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(177/128),(791078377555751/1000000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.lens (3141/2048) (851823041828493/1000000000000000) (954091189392981/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2400 ⟨(3141/2048),(851823041828493/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3141/2048),(954091189392981/1000000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (2979/2048) (401273986616711/500000000000000) (216081218967021/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2232 ⟨(2979/2048),(401273986616711/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2979/2048),(216081218967021/250000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (21871/24032) (535998418728159/500000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(21871/24032),(535998418728159/500000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (355/256) (380537147607797/500000000000000) (794886006365309/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2100 ⟨(355/256),(380537147607797/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(355/256),(794886006365309/1000000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.lens (3149/2048) (21357111940913/25000000000000) (958802022803391/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2400 ⟨(3149/2048),(21357111940913/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3149/2048),(958802022803391/1000000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (2987/2048) (804956791395311/1000000000000000) (173704344666599/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2244 ⟨(2987/2048),(804956791395311/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2987/2048),(173704344666599/200000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.tail (5483/4048) (521482708088873/200000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(5483/4048),(521482708088873/200000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (2189/2048) (114973238877327/200000000000000) (268007651740611/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1452 ⟨(2189/2048),(114973238877327/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2189/2048),(268007651740611/500000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.tail (21993/16192) (164195844810697/62500000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(21993/16192),(164195844810697/62500000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (2195/2048) (144132941267733/250000000000000) (67253065973123/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1452 ⟨(2195/2048),(144132941267733/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(2195/2048),(67253065973123/125000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.tail (5483/4440) (1026381278013661/500000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(5483/4440),(1026381278013661/500000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (2373/2048) (626327603997487/1000000000000000) (600311624166789/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1632 ⟨(2373/2048),(626327603997487/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2373/2048),(600311624166789/1000000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.tail (5483/4832) (168004452634109/100000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(5483/4832),(168004452634109/100000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (2477/2048) (163947194187937/250000000000000) (1278707155379/2000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1740 ⟨(2477/2048),(163947194187937/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2477/2048),(1278707155379/2000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.tail (7331/5920) (413382456893233/200000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(7331/5920),(413382456893233/200000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (2379/2048) (628019623686101/1000000000000000) (75313443691499/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1632 ⟨(2379/2048),(628019623686101/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2379/2048),(75313443691499/125000000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.tail (21993/19328) (1690682651089883/1000000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(21993/19328),(1690682651089883/1000000000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (2483/2048) (657497264403833/1000000000000000) (641671739169889/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1740 ⟨(2483/2048),(657497264403833/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2483/2048),(641671739169889/1000000000000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.tail (11027/8096) (330875329562077/125000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(11027/8096),(330875329562077/125000000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.lens (275/256) (144480090066723/250000000000000) (67462890323767/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1464 ⟨(275/256),(144480090066723/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(275/256),(67462890323767/125000000000000)⟩ (by decide +kernel))
private def w120 := EndpointWitness.tail (11027/8880) (2081159547232249/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(11027/8880),(2081159547232249/1000000000000000)⟩ (by decide +kernel))
private def w121 := EndpointWitness.lens (2385/2048) (629712562467903/1000000000000000) (60471017445903/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1644 ⟨(2385/2048),(629712562467903/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2385/2048),(60471017445903/100000000000000)⟩ (by decide +kernel))
private def w122 := EndpointWitness.tail (11027/9664) (425347034242233/250000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(11027/9664),(425347034242233/250000000000000)⟩ (by decide +kernel))
private def w123 := EndpointWitness.lens (1245/1024) (329745872999613/500000000000000) (644385698549103/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1752 ⟨(1245/1024),(329745872999613/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1245/1024),(644385698549103/1000000000000000)⟩ (by decide +kernel))
private def w124 := EndpointWitness.tail (22115/19328) (1712161410512229/1000000000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(22115/19328),(1712161410512229/1000000000000000)⟩ (by decide +kernel))
private def w125 := EndpointWitness.lens (299/256) (631688824309541/1000000000000000) (121457685313313/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1656 ⟨(299/256),(631688824309541/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(299/256),(121457685313313/200000000000000)⟩ (by decide +kernel))
private def w126 := EndpointWitness.tail (5483/5224) (354243774919797/250000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(5483/5224),(354243774919797/250000000000000)⟩ (by decide +kernel))
private def w127 := EndpointWitness.lens (2589/2048) (687846763968391/1000000000000000) (683901185516793/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1848 ⟨(2589/2048),(687846763968391/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2589/2048),(683901185516793/1000000000000000)⟩ (by decide +kernel))
private def w128 := EndpointWitness.tail (5483/5616) (1223850433890207/1000000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(5483/5616),(1223850433890207/1000000000000000)⟩ (by decide +kernel))
private def w129 := EndpointWitness.lens (339/256) (180869852626841/250000000000000) (92024342439791/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1968 ⟨(339/256),(180869852626841/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(339/256),(92024342439791/125000000000000)⟩ (by decide +kernel))
private def w130 := EndpointWitness.tail (21993/20896) (1425272218453621/1000000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(21993/20896),(1425272218453621/1000000000000000)⟩ (by decide +kernel))
private def w131 := EndpointWitness.lens (649/512) (689862349376879/1000000000000000) (686778531981943/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1860 ⟨(649/512),(689862349376879/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(649/512),(686778531981943/1000000000000000)⟩ (by decide +kernel))
private def w132 := EndpointWitness.tail (7331/7488) (615257569419057/500000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(7331/7488),(615257569419057/500000000000000)⟩ (by decide +kernel))
private def w133 := EndpointWitness.lens (2719/2048) (725521441264453/1000000000000000) (739286442079037/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1980 ⟨(2719/2048),(725521441264453/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2719/2048),(739286442079037/1000000000000000)⟩ (by decide +kernel))
private def w134 := EndpointWitness.tail (5483/6008) (538726367762021/500000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(5483/6008),(538726367762021/500000000000000)⟩ (by decide +kernel))
private def w135 := EndpointWitness.lens (2847/2048) (381573136276717/500000000000000) (798233709705721/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2100 ⟨(2847/2048),(381573136276717/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2847/2048),(798233709705721/1000000000000000)⟩ (by decide +kernel))
private def w136 := EndpointWitness.lens (789/512) (428220246810301/500000000000000) (962947016332491/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2412 ⟨(789/512),(428220246810301/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(789/512),(962947016332491/1000000000000000)⟩ (by decide +kernel))
private def w137 := EndpointWitness.lens (1497/1024) (201766631704551/250000000000000) (872212935126409/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2244 ⟨(1497/1024),(201766631704551/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(1497/1024),(872212935126409/1000000000000000)⟩ (by decide +kernel))
private def w138 := EndpointWitness.tail (21993/24032) (1082936401233129/1000000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(21993/24032),(1082936401233129/1000000000000000)⟩ (by decide +kernel))
private def w139 := EndpointWitness.lens (1427/1024) (47826247719907/62500000000000) (801596496798219/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2112 ⟨(1427/1024),(47826247719907/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(1427/1024),(801596496798219/1000000000000000)⟩ (by decide +kernel))
private def w140 := EndpointWitness.lens (791/512) (107363388534033/125000000000000) (241927675288197/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2412 ⟨(791/512),(107363388534033/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(791/512),(241927675288197/250000000000000)⟩ (by decide +kernel))
private def w141 := EndpointWitness.lens (1501/1024) (809479973239903/1000000000000000) (27389166822183/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2256 ⟨(1501/1024),(809479973239903/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(1501/1024),(27389166822183/31250000000000)⟩ (by decide +kernel))
private def w142 := EndpointWitness.tail (11027/10448) (1433617921130461/1000000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(11027/10448),(1433617921130461/1000000000000000)⟩ (by decide +kernel))
private def w143 := EndpointWitness.lens (2603/2048) (86484922742499/125000000000000) (689667329739303/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1860 ⟨(2603/2048),(86484922742499/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2603/2048),(689667329739303/1000000000000000)⟩ (by decide +kernel))
private def w144 := EndpointWitness.tail (11027/11232) (61860806883761/50000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(11027/11232),(61860806883761/50000000000000)⟩ (by decide +kernel))
private def w145 := EndpointWitness.lens (1363/1024) (363782521888057/500000000000000) (742391227222979/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1980 ⟨(1363/1024),(363782521888057/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(1363/1024),(742391227222979/1000000000000000)⟩ (by decide +kernel))
private def w146 := EndpointWitness.tail (22115/20896) (22531445190523/15625000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(22115/20896),(22531445190523/15625000000000)⟩ (by decide +kernel))
private def w147 := EndpointWitness.lens (2609/2048) (346804711985911/500000000000000) (692152621658813/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1872 ⟨(2609/2048),(346804711985911/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2609/2048),(692152621658813/1000000000000000)⟩ (by decide +kernel))
private def w148 := EndpointWitness.tail (22115/22464) (621976814023321/500000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(22115/22464),(621976814023321/500000000000000)⟩ (by decide +kernel))
private def w149 := EndpointWitness.lens (2733/2048) (91201278182951/125000000000000) (4659432473893/6250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1992 ⟨(2733/2048),(91201278182951/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2733/2048),(4659432473893/6250000000000)⟩ (by decide +kernel))
private def w150 := EndpointWitness.tail (11027/12016) (1088447975906217/1000000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(11027/12016),(1088447975906217/1000000000000000)⟩ (by decide +kernel))
private def w151 := EndpointWitness.lens (2861/2048) (767295376264553/1000000000000000) (402487243668603/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2124 ⟨(2861/2048),(767295376264553/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2861/2048),(402487243668603/500000000000000)⟩ (by decide +kernel))
private def w152 := EndpointWitness.lens (793/512) (215344126837853/250000000000000) (972502972175247/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2424 ⟨(793/512),(215344126837853/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(793/512),(972502972175247/1000000000000000)⟩ (by decide +kernel))
private def w153 := EndpointWitness.lens (3009/2048) (811593779317349/1000000000000000) (440091498575961/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2268 ⟨(3009/2048),(811593779317349/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3009/2048),(440091498575961/500000000000000)⟩ (by decide +kernel))
private def w154 := EndpointWitness.tail (22115/24032) (1093987601585203/1000000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(22115/24032),(1093987601585203/1000000000000000)⟩ (by decide +kernel))
private def w155 := EndpointWitness.lens (717/512) (384686259494247/500000000000000) (101045975270787/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2124 ⟨(717/512),(384686259494247/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(717/512),(101045975270787/125000000000000)⟩ (by decide +kernel))
private def w156 := EndpointWitness.lens (795/512) (172769741312507/200000000000000) (488662055581643/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2436 ⟨(795/512),(172769741312507/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(795/512),(488662055581643/500000000000000)⟩ (by decide +kernel))
private def w157 := EndpointWitness.lens (377/256) (813709499456607/1000000000000000) (883930830646119/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2268 ⟨(377/256),(813709499456607/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(377/256),(883930830646119/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w0, w1))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w2, w3)))) (.splitT (.splitM (.splitT (.leaf (w4, w5)) (.leaf (w6, w7))) (.splitT (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))) (.splitM (.leaf (w12, w13)) (.leaf (w14, w15))))) (.splitM (.leaf (w16, w17)) (.splitT (.splitM (.leaf (w18, w19)) (.leaf (w20, w21))) (.splitM (.leaf (w22, w23)) (.leaf (w24, w25))))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w26, w27))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w28, w29)))) (.splitT (.splitM (.leaf (w30, w31)) (.splitT (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))) (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))))) (.splitM (.leaf (w40, w41)) (.splitT (.splitM (.leaf (w42, w43)) (.leaf (w44, w45))) (.leaf (w46, w47))))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.leaf (w52, w53))) (.splitT (.splitM (.leaf (w54, w55)) (.leaf (w56, w57))) (.splitM (.leaf (w58, w59)) (.leaf (w60, w61))))) (.splitM (.splitT (.leaf (w62, w63)) (.leaf (w64, w65))) (.splitT (.splitM (.leaf (w66, w67)) (.leaf (w68, w69))) (.splitM (.leaf (w70, w71)) (.leaf (w72, w73)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w74, w75)) (.leaf (w76, w77))) (.splitM (.leaf (w78, w79)) (.leaf (w80, w81)))) (.splitT (.splitM (.leaf (w82, w83)) (.leaf (w84, w85))) (.splitM (.leaf (w86, w87)) (.leaf (w88, w89))))) (.splitM (.splitT (.splitM (.leaf (w90, w91)) (.leaf (w92, w93))) (.splitM (.leaf (w94, w95)) (.leaf (w96, w97)))) (.splitT (.splitM (.leaf (w98, w99)) (.leaf (w100, w101))) (.splitM (.leaf (w102, w103)) (.leaf (w104, w105))))))) (.splitM (.splitT (.splitM (.splitT (.leaf (w106, w107)) (.leaf (w108, w109))) (.splitT (.splitM (.leaf (w110, w111)) (.leaf (w112, w113))) (.splitM (.leaf (w114, w115)) (.leaf (w116, w117))))) (.splitM (.leaf (w118, w119)) (.splitT (.splitM (.leaf (w120, w121)) (.leaf (w122, w123))) (.leaf (w124, w125))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w126, w127)) (.leaf (w128, w129))) (.splitM (.leaf (w130, w131)) (.leaf (w132, w133)))) (.splitT (.splitM (.leaf (w134, w135)) (.leaf (w136, w137))) (.splitM (.leaf (w138, w139)) (.leaf (w140, w141))))) (.splitM (.splitT (.splitM (.leaf (w142, w143)) (.leaf (w144, w145))) (.splitM (.leaf (w146, w147)) (.leaf (w148, w149)))) (.splitT (.splitM (.leaf (w150, w151)) (.leaf (w152, w153))) (.splitM (.leaf (w154, w155)) (.leaf (w156, w157))))))))

private theorem verified_witnesses : tree_Lemma22Part0253.checkWitness ⟨(2711/6400),(693/1600),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0253 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0253.AllLeaves (TimeAreaData Y) ⟨(2711/6400),(693/1600),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0253 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0253
