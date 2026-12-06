import WitnessEndpoint
import Lemma22Part0252
import DenseClockReplay0876
import DenseClockReplay0888
import DenseClockReplay0972
import DenseClockReplay0984
import DenseClockReplay0996
import DenseClockReplay1008
import DenseClockReplay1092
import DenseClockReplay1104
import DenseClockReplay1116
import DenseClockReplay1128
import DenseClockReplay1152
import DenseClockReplay1164
import DenseClockReplay1176
import DenseClockReplay1224
import DenseClockReplay1236
import DenseClockReplay1248
import DenseClockReplay1260
import DenseClockReplay1296
import DenseClockReplay1308
import DenseClockReplay1320
import DenseClockReplay1332
import DenseClockReplay1380
import DenseClockReplay1392
import DenseClockReplay1404
import DenseClockReplay1416
import DenseClockReplay1464
import DenseClockReplay1476
import DenseClockReplay1488
import DenseClockReplay1500
import DenseClockReplay1512
import DenseClockReplay1560
import DenseClockReplay1572
import DenseClockReplay1584
import DenseClockReplay1596
import DenseClockReplay1656
import DenseClockReplay1668
import DenseClockReplay1680
import DenseClockReplay1692
import DenseClockReplay1704
import DenseClockReplay1764
import DenseClockReplay1776
import DenseClockReplay1788
import DenseClockReplay1800
import DenseClockReplay1812
import DenseClockReplay1884
import DenseClockReplay1896
import DenseClockReplay1908
import DenseClockReplay1920
import DenseClockReplay1932
import DenseClockReplay2016
import DenseClockReplay2028
import DenseClockReplay2040
import DenseClockReplay2052
import DenseClockReplay2064
import DenseClockReplay2160
import DenseClockReplay2172
import DenseClockReplay2184
import DenseClockReplay2196
import DenseClockReplay2208
import DenseClockReplay2316
import DenseClockReplay2328
import DenseClockReplay2340
import DenseClockReplay2352
import DenseClockReplay2364
import DenseClockReplay2376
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
import LensAreaReplay2433
import LensAreaReplay2497
import LensAreaReplay2625
import LensAreaReplay2753
import LensAreaReplay2881
import LensAreaReplay2945
import LensAreaReplay3009
import LensAreaReplay3073
import TailReplay0064
import TailReplay0128
import TailReplay0192
import TailReplay0512
import TailReplay0576
import TailReplay0640
import TailReplay0960
import TailReplay1024
import TailReplay1088
import TailReplay1408
import TailReplay1472
import TailReplay1728
import TailReplay1792
import TailReplay1984
import TailReplay2048
import TailReplay2176
import TailReplay2240
import TailReplay2368
import TailReplay2560
import TailReplay2624
import TailReplay2816
import TailReplay3008
import TailReplay3072
import TailReplay3200
import TailReplay3264
import TailReplay3456

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (1325/228) (2422928303283606477/125000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(1325/228),(2422928303283606477/125000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (403/512) (10450346127827/25000000000000) (45539487190057/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(403/512),(10450346127827/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(403/512),(45539487190057/125000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (25/8) (3598405496067873/40000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(25/8),(3598405496067873/40000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (1715/2048) (445583890429177/1000000000000000) (392304839767389/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(1715/2048),(445583890429177/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1715/2048),(392304839767389/1000000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (10661/1824) (4144849360616532301/200000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(10661/1824),(4144849360616532301/200000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (1621/2048) (420416432333351/1000000000000000) (91680909406171/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(1621/2048),(420416432333351/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1621/2048),(91680909406171/250000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (10661/3392) (93254623175673293/1000000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(10661/3392),(93254623175673293/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (1725/2048) (448269434571453/1000000000000000) (197537309909557/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(1725/2048),(448269434571453/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1725/2048),(197537309909557/500000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (1325/522) (27826672604984601/1000000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(1325/522),(27826672604984601/1000000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (229/256) (119277061090993/250000000000000) (26583495508521/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(229/256),(119277061090993/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(229/256),(26583495508521/62500000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (265/124) (6236461924399201/500000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(265/124),(6236461924399201/500000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (1897/2048) (494723798715139/1000000000000000) (111077907944381/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(1897/2048),(494723798715139/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1897/2048),(111077907944381/250000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (7087/2784) (14118063913812757/500000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(7087/2784),(14118063913812757/500000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (1837/2048) (478460622598307/1000000000000000) (426779102326557/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(1837/2048),(478460622598307/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1837/2048),(426779102326557/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (21261/9920) (12627267840219103/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(21261/9920),(12627267840219103/1000000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (951/1024) (496081998876753/1000000000000000) (222895482106241/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(951/1024),(496081998876753/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(951/1024),(222895482106241/500000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (1325/718) (43499781611011/6250000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(1325/718),(43499781611011/6250000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (983/1024) (513508096047191/1000000000000000) (58123218471069/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(983/1024),(513508096047191/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(983/1024),(58123218471069/125000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (1325/816) (4467887375896449/1000000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(1325/816),(4467887375896449/1000000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (255/256) (133438857507149/250000000000000) (487808646137847/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1296 ⟨(255/256),(133438857507149/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(255/256),(487808646137847/1000000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (21261/11488) (1758568049998509/250000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(21261/11488),(1758568049998509/250000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (1971/2048) (514872780475691/1000000000000000) (466506102303489/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(1971/2048),(514872780475691/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1971/2048),(466506102303489/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (7087/4352) (281864537922277/62500000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(7087/4352),(281864537922277/62500000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (2045/2048) (2090341519859/3906250000000) (489376235330207/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨(2045/2048),(2090341519859/3906250000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2045/2048),(489376235330207/1000000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (10661/4176) (28651607973969391/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(10661/4176),(28651607973969391/1000000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (921/1024) (119953359753937/250000000000000) (428224975906759/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(921/1024),(119953359753937/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(921/1024),(428224975906759/1000000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (10661/4960) (12783521734079417/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(10661/4960),(12783521734079417/1000000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (1907/2048) (49744065826651/100000000000000) (89454635161051/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(1907/2048),(49744065826651/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1907/2048),(89454635161051/200000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (21383/8352) (29073201697679877/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(21383/8352),(29073201697679877/1000000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (1847/2048) (120291673802879/250000000000000) (214836781150243/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(1847/2048),(120291673802879/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1847/2048),(214836781150243/500000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (21383/9920) (6470854582064751/500000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(21383/9920),(6470854582064751/500000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (239/256) (99759955706287/200000000000000) (448758280870557/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(239/256),(99759955706287/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(239/256),(448758280870557/1000000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (10661/5744) (888671584069731/125000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(10661/5744),(888671584069731/125000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (1977/2048) (258255519307041/500000000000000) (234167299476731/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(1977/2048),(258255519307041/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1977/2048),(234167299476731/500000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (10661/6528) (455217162605463/100000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(10661/6528),(455217162605463/100000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (2051/2048) (536774498715559/1000000000000000) (491261724575041/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨(2051/2048),(536774498715559/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2051/2048),(491261724575041/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (21383/11488) (7185274945339057/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(21383/11488),(7185274945339057/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (991/1024) (51787678641829/100000000000000) (234930878428667/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(991/1024),(51787678641829/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(991/1024),(234930878428667/500000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (21383/13056) (1148727032684743/250000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(21383/13056),(1148727032684743/250000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (2057/2048) (269211151493489/500000000000000) (3852750167949/7812500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(2057/2048),(269211151493489/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2057/2048),(3852750167949/7812500000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (1787/304) (5539454120622331631/250000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(1787/304),(5539454120622331631/250000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (815/1024) (84564045416753/200000000000000) (369138429102479/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(815/1024),(84564045416753/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(815/1024),(369138429102479/1000000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (5361/1696) (12083719793586221/125000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(5361/1696),(12083719793586221/125000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (1735/2048) (450956592408121/1000000000000000) (397854060035729/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0996 ⟨(1735/2048),(450956592408121/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1735/2048),(397854060035729/1000000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (10783/3392) (50104980648464999/500000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(10783/3392),(50104980648464999/500000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (109/128) (453376424187801/1000000000000000) (200181947794337/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1008 ⟨(109/128),(453376424187801/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(109/128),(200181947794337/500000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (1787/696) (29500998956913739/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(1787/696),(29500998956913739/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (1853/2048) (241395592702809/500000000000000) (215707732942217/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(1853/2048),(241395592702809/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1853/2048),(215707732942217/500000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (5361/2480) (6550927028285537/500000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(5361/2480),(6550927028285537/500000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (959/1024) (250215666764837/500000000000000) (450544246594089/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(959/1024),(250215666764837/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(959/1024),(450544246594089/1000000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (21505/8352) (7483772758379087/250000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(21505/8352),(7483772758379087/250000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (929/1024) (484145414747967/1000000000000000) (43287006804361/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(929/1024),(484145414747967/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(929/1024),(43287006804361/100000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (4301/1984) (13263980633676517/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(4301/1984),(13263980633676517/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (1923/2048) (250895736768927/500000000000000) (226017884020883/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(1923/2048),(250895736768927/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1923/2048),(226017884020883/500000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (5361/2872) (7261987578651193/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(5361/2872),(7261987578651193/1000000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (1987/2048) (519243020310127/1000000000000000) (18855681274639/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(1987/2048),(519243020310127/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1987/2048),(18855681274639/40000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (1787/1088) (2319022926232453/500000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(1787/1088),(2319022926232453/500000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (1031/1024) (539796036614939/1000000000000000) (24736548113561/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(1031/1024),(539796036614939/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1031/1024),(24736548113561/50000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (21505/11488) (7339519224200777/1000000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(21505/11488),(7339519224200777/1000000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (1993/2048) (520883145031911/1000000000000000) (473232498321757/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(1993/2048),(520883145031911/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1993/2048),(473232498321757/1000000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (1265/768) (1170397139480313/250000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(1265/768),(1170397139480313/250000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (517/512) (541445195721241/1000000000000000) (248315074163141/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(517/512),(541445195721241/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(517/512),(248315074163141/500000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (10783/4960) (13428113417452497/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(10783/4960),(13428113417452497/1000000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (1863/2048) (485500088999427/1000000000000000) (13572732075497/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(1863/2048),(485500088999427/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1863/2048),(13572732075497/31250000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (21627/9920) (3398569308337177/250000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(21627/9920),(3398569308337177/250000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (467/512) (243427604885793/500000000000000) (43578755470417/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(467/512),(243427604885793/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(467/512),(43578755470417/100000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (10783/5744) (231808707064473/31250000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(10783/5744),(231808707064473/31250000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (999/1024) (65281306795227/125000000000000) (474769685727653/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(999/1024),(65281306795227/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(999/1024),(474769685727653/1000000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (10783/6528) (4725540049159101/1000000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(10783/6528),(4725540049159101/1000000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (2073/2048) (542820062704611/1000000000000000) (498216537461767/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(2073/2048),(542820062704611/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2073/2048),(498216537461767/1000000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (21627/11488) (1874268655417151/250000000000000) (fun _ h ht => soundTailReplay2624 h ht ⟨(21627/11488),(1874268655417151/250000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (501/512) (104778374922629/200000000000000) (95323698507843/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(501/512),(104778374922629/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(501/512),(95323698507843/200000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (7209/4352) (4769904163923807/1000000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(7209/4352),(4769904163923807/1000000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (2079/2048) (272235293522473/500000000000000) (31257794421691/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(2079/2048),(272235293522473/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2079/2048),(31257794421691/62500000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (1325/914) (788530524033909/250000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(1325/914),(788530524033909/250000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (265/256) (555769381441921/1000000000000000) (513297771074587/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1380 ⟨(265/256),(555769381441921/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(265/256),(513297771074587/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (1325/1012) (2382007762045503/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(1325/1012),(2382007762045503/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (1103/1024) (289793710468479/500000000000000) (67715319373859/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1464 ⟨(1103/1024),(289793710468479/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(1103/1024),(67715319373859/125000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (21261/14624) (3180545268191673/1000000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(21261/14624),(3180545268191673/1000000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (2125/2048) (111429944930329/200000000000000) (102984100044679/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1380 ⟨(2125/2048),(111429944930329/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2125/2048),(102984100044679/200000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (21261/16192) (480004597068151/200000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(21261/16192),(480004597068151/200000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (553/512) (116251059811267/200000000000000) (271873801692241/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1476 ⟨(553/512),(116251059811267/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(553/512),(271873801692241/500000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (265/222) (1890334961814439/1000000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(265/222),(1890334961814439/1000000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (2299/2048) (605533490028551/1000000000000000) (35860217785739/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1560 ⟨(2299/2048),(605533490028551/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2299/2048),(35860217785739/62500000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (1325/1208) (1557489552397237/1000000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(1325/1208),(1557489552397237/1000000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (75/64) (316974477453177/500000000000000) (610246321131487/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1656 ⟨(75/64),(316974477453177/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(75/64),(610246321131487/1000000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (7087/5920) (1903365073986731/1000000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(7087/5920),(1903365073986731/1000000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (2305/2048) (607214474801563/1000000000000000) (143970022729509/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1560 ⟨(2305/2048),(607214474801563/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2305/2048),(143970022729509/250000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (21261/19328) (313470330602077/200000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(21261/19328),(313470330602077/200000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (1203/1024) (317822569953197/500000000000000) (153118181030627/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1668 ⟨(1203/1024),(317822569953197/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1203/1024),(153118181030627/250000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (10661/7312) (641437959260371/200000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(10661/7312),(641437959260371/200000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (2131/2048) (111761369101867/200000000000000) (516872522077471/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1392 ⟨(2131/2048),(111761369101867/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2131/2048),(516872522077471/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (10661/8096) (2418174458515433/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(10661/8096),(2418174458515433/1000000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (1109/1024) (72865499747313/125000000000000) (545778301900431/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1476 ⟨(1109/1024),(72865499747313/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(1109/1024),(545778301900431/1000000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (21383/14624) (1617028767421217/500000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(21383/14624),(1617028767421217/500000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (2137/2048) (560464742853447/1000000000000000) (518829751839001/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1392 ⟨(2137/2048),(560464742853447/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2137/2048),(518829751839001/1000000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (21383/16192) (1218231606016509/500000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(21383/16192),(1218231606016509/500000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (139/128) (584593521068609/1000000000000000) (547814684897111/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1488 ⟨(139/128),(584593521068609/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(139/128),(547814684897111/1000000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (10661/8880) (1916485002951633/1000000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(10661/8880),(1916485002951633/1000000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (2311/2048) (608896333893671/1000000000000000) (115600581388503/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1572 ⟨(2311/2048),(608896333893671/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2311/2048),(115600581388503/200000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (10661/9664) (1577276200930711/1000000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(10661/9664),(1577276200930711/1000000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (603/512) (637342260853139/1000000000000000) (614706016248437/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1668 ⟨(603/512),(637342260853139/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(603/512),(614706016248437/1000000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (21383/17760) (964847683908937/500000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(21383/17760),(964847683908937/500000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (2317/2048) (610579070860377/1000000000000000) (116026394163947/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1572 ⟨(2317/2048),(610579070860377/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2317/2048),(116026394163947/200000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.tail (21383/19328) (1587263591577641/1000000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(21383/19328),(1587263591577641/1000000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (2419/2048) (639323423272953/1000000000000000) (617320288155277/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1680 ⟨(2419/2048),(639323423272953/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2419/2048),(617320288155277/1000000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.tail (1325/1306) (330274474647473/250000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(1325/1306),(330274474647473/250000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (2509/2048) (166228037879951/250000000000000) (162950992526177/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1764 ⟨(2509/2048),(166228037879951/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2509/2048),(162950992526177/250000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.tail (1325/1404) (229326879801013/200000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(1325/1404),(229326879801013/200000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (2629/2048) (699384001087941/1000000000000000) (14009977042351/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1884 ⟨(2629/2048),(699384001087941/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2629/2048),(14009977042351/20000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.tail (21261/20896) (664416803493561/500000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(21261/20896),(664416803493561/500000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (629/512) (83363958940871/125000000000000) (654556327562239/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1776 ⟨(629/512),(83363958940871/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(629/512),(654556327562239/1000000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.tail (7087/7488) (1152878609687083/1000000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(7087/7488),(1152878609687083/1000000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (659/512) (701407948217583/1000000000000000) (14068856148121/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1896 ⟨(659/512),(701407948217583/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(659/512),(14068856148121/20000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.tail (1325/1502) (1013774913898279/1000000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(1325/1502),(1013774913898279/1000000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (345/256) (737513712991087/1000000000000000) (757661014324431/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2016 ⟨(345/256),(737513712991087/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(345/256),(757661014324431/1000000000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.lens (3063/2048) (413982660371013/500000000000000) (909577001816003/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2316 ⟨(3063/2048),(413982660371013/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3063/2048),(909577001816003/1000000000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (363/256) (390041302755807/500000000000000) (165213166312793/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2160 ⟨(363/256),(390041302755807/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(363/256),(165213166312793/200000000000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.tail (21261/24032) (254733623276631/250000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(21261/24032),(254733623276631/250000000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.lens (173/128) (369930041958131/500000000000000) (15226007738551/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2028 ⟨(173/128),(369930041958131/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(173/128),(15226007738551/20000000000000)⟩ (by decide +kernel))
private def w120 := EndpointWitness.lens (3071/2048) (207600171054919/250000000000000) (914027965104399/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2328 ⟨(3071/2048),(207600171054919/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3071/2048),(914027965104399/1000000000000000)⟩ (by decide +kernel))
private def w121 := EndpointWitness.lens (91/64) (782468982486049/1000000000000000) (166011183979647/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2172 ⟨(91/64),(782468982486049/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(91/64),(166011183979647/200000000000000)⟩ (by decide +kernel))
private def w122 := EndpointWitness.tail (10661/10448) (167076826492493/125000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(10661/10448),(167076826492493/125000000000000)⟩ (by decide +kernel))
private def w123 := EndpointWitness.lens (2523/2048) (20903517597137/31250000000000) (164329800936987/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1776 ⟨(2523/2048),(20903517597137/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2523/2048),(164329800936987/250000000000000)⟩ (by decide +kernel))
private def w124 := EndpointWitness.tail (10661/11232) (1159156824378641/1000000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(10661/11232),(1159156824378641/1000000000000000)⟩ (by decide +kernel))
private def w125 := EndpointWitness.lens (2643/2048) (87929172732103/125000000000000) (706398716555727/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1896 ⟨(2643/2048),(87929172732103/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2643/2048),(706398716555727/1000000000000000)⟩ (by decide +kernel))
private def w126 := EndpointWitness.tail (21383/20896) (268888235736603/200000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(21383/20896),(268888235736603/200000000000000)⟩ (by decide +kernel))
private def w127 := EndpointWitness.lens (2529/2048) (134125741917483/200000000000000) (329847907230063/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1788 ⟨(2529/2048),(134125741917483/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2529/2048),(329847907230063/500000000000000)⟩ (by decide +kernel))
private def w128 := EndpointWitness.tail (21383/22464) (116546922825489/100000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(21383/22464),(116546922825489/100000000000000)⟩ (by decide +kernel))
private def w129 := EndpointWitness.lens (1325/1024) (705460309005057/1000000000000000) (709366670172837/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1908 ⟨(1325/1024),(705460309005057/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1325/1024),(709366670172837/1000000000000000)⟩ (by decide +kernel))
private def w130 := EndpointWitness.tail (10661/12016) (204824066369909/200000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(10661/12016),(204824066369909/200000000000000)⟩ (by decide +kernel))
private def w131 := EndpointWitness.lens (2775/2048) (370957449309787/500000000000000) (764499627439743/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2028 ⟨(2775/2048),(370957449309787/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2775/2048),(764499627439743/1000000000000000)⟩ (by decide +kernel))
private def w132 := EndpointWitness.lens (3079/2048) (208209664280711/250000000000000) (918504474674349/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2328 ⟨(3079/2048),(208209664280711/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3079/2048),(918504474674349/1000000000000000)⟩ (by decide +kernel))
private def w133 := EndpointWitness.lens (2919/2048) (9806987260879/12500000000000) (166712928264313/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2172 ⟨(2919/2048),(9806987260879/12500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2919/2048),(166712928264313/200000000000000)⟩ (by decide +kernel))
private def w134 := EndpointWitness.tail (21383/24032) (1029332563774513/1000000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(21383/24032),(1029332563774513/1000000000000000)⟩ (by decide +kernel))
private def w135 := EndpointWitness.lens (1391/1024) (185992836377749/250000000000000) (383856392085573/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2040 ⟨(1391/1024),(185992836377749/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(1391/1024),(383856392085573/500000000000000)⟩ (by decide +kernel))
private def w136 := EndpointWitness.lens (1543/1024) (834974035375201/1000000000000000) (922442569310683/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2340 ⟨(1543/1024),(834974035375201/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1543/1024),(922442569310683/1000000000000000)⟩ (by decide +kernel))
private def w137 := EndpointWitness.lens (2927/2048) (786949754551523/1000000000000000) (837594663229837/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2184 ⟨(2927/2048),(786949754551523/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2927/2048),(837594663229837/1000000000000000)⟩ (by decide +kernel))
private def w138 := EndpointWitness.tail (5361/3656) (652230070744883/200000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(5361/3656),(652230070744883/200000000000000)⟩ (by decide +kernel))
private def w139 := EndpointWitness.lens (2143/2048) (112424683979507/200000000000000) (520792220936359/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1404 ⟨(2143/2048),(112424683979507/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2143/2048),(520792220936359/1000000000000000)⟩ (by decide +kernel))
private def w140 := EndpointWitness.tail (5361/4048) (98195611366017/40000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(5361/4048),(98195611366017/40000000000000)⟩ (by decide +kernel))
private def w141 := EndpointWitness.lens (1115/1024) (586263871703533/1000000000000000) (274928393481921/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1488 ⟨(1115/1024),(586263871703533/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(1115/1024),(274928393481921/500000000000000)⟩ (by decide +kernel))
private def w142 := EndpointWitness.tail (21505/14624) (3288470138523691/1000000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(21505/14624),(3288470138523691/1000000000000000)⟩ (by decide +kernel))
private def w143 := EndpointWitness.lens (2149/2048) (563782879865959/1000000000000000) (522759961003501/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1404 ⟨(2149/2048),(563782879865959/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2149/2048),(522759961003501/1000000000000000)⟩ (by decide +kernel))
private def w144 := EndpointWitness.tail (85/64) (2473456720976949/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(85/64),(2473456720976949/1000000000000000)⟩ (by decide +kernel))
private def w145 := EndpointWitness.lens (559/512) (587935053271967/1000000000000000) (551904642922881/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1500 ⟨(559/512),(587935053271967/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(559/512),(551904642922881/1000000000000000)⟩ (by decide +kernel))
private def w146 := EndpointWitness.tail (1787/1480) (971498395980857/500000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(1787/1480),(971498395980857/500000000000000)⟩ (by decide +kernel))
private def w147 := EndpointWitness.lens (581/512) (306271689142763/500000000000000) (582623826564589/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1584 ⟨(581/512),(306271689142763/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(581/512),(582623826564589/1000000000000000)⟩ (by decide +kernel))
private def w148 := EndpointWitness.tail (5361/4832) (1597314222874417/1000000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(5361/4832),(1597314222874417/1000000000000000)⟩ (by decide +kernel))
private def w149 := EndpointWitness.lens (2425/2048) (641022585105263/1000000000000000) (619568654515097/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1680 ⟨(2425/2048),(641022585105263/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2425/2048),(619568654515097/1000000000000000)⟩ (by decide +kernel))
private def w150 := EndpointWitness.tail (4301/3552) (489097475764089/250000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(4301/3552),(489097475764089/250000000000000)⟩ (by decide +kernel))
private def w151 := EndpointWitness.lens (1165/1024) (61422802957289/100000000000000) (292383279839629/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1584 ⟨(1165/1024),(61422802957289/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(1165/1024),(292383279839629/500000000000000)⟩ (by decide +kernel))
private def w152 := EndpointWitness.tail (21505/19328) (100464280953997/62500000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(21505/19328),(100464280953997/62500000000000)⟩ (by decide +kernel))
private def w153 := EndpointWitness.lens (19/16) (160751534746397/250000000000000) (19443769751449/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1692 ⟨(19/16),(160751534746397/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(19/16),(19443769751449/31250000000000)⟩ (by decide +kernel))
private def w154 := EndpointWitness.tail (10783/7312) (3316018790612261/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(10783/7312),(3316018790612261/1000000000000000)⟩ (by decide +kernel))
private def w155 := EndpointWitness.lens (1077/1024) (565166363573909/1000000000000000) (524403793793691/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1416 ⟨(1077/1024),(565166363573909/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(1077/1024),(524403793793691/1000000000000000)⟩ (by decide +kernel))
private def w156 := EndpointWitness.tail (10783/8096) (498432715306731/200000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(10783/8096),(498432715306731/200000000000000)⟩ (by decide +kernel))
private def w157 := EndpointWitness.lens (1121/1024) (73700883646811/125000000000000) (553958287831457/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1500 ⟨(1121/1024),(73700883646811/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1121/1024),(553958287831457/1000000000000000)⟩ (by decide +kernel))
private def w158 := EndpointWitness.tail (21627/14624) (3343798227290621/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(21627/14624),(3343798227290621/1000000000000000)⟩ (by decide +kernel))
private def w159 := EndpointWitness.lens (135/128) (566827267314111/1000000000000000) (263190640077599/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1416 ⟨(135/128),(566827267314111/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(135/128),(263190640077599/500000000000000)⟩ (by decide +kernel))
private def w160 := EndpointWitness.tail (21627/16192) (2511011912813211/1000000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(21627/16192),(2511011912813211/1000000000000000)⟩ (by decide +kernel))
private def w161 := EndpointWitness.lens (281/256) (591279922823629/1000000000000000) (22240710279353/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1512 ⟨(281/256),(591279922823629/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(281/256),(22240710279353/40000000000000)⟩ (by decide +kernel))
private def w162 := EndpointWitness.tail (10783/8880) (1969875333101571/1000000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(10783/8880),(1969875333101571/1000000000000000)⟩ (by decide +kernel))
private def w163 := EndpointWitness.lens (73/64) (307956785039789/500000000000000) (5869156632887/10000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1596 ⟨(73/64),(307956785039789/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(73/64),(5869156632887/10000000000000)⟩ (by decide +kernel))
private def w164 := EndpointWitness.tail (10783/9664) (808803405862391/500000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(10783/9664),(808803405862391/500000000000000)⟩ (by decide +kernel))
private def w165 := EndpointWitness.lens (1219/1024) (80588419951861/125000000000000) (624464277444621/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1692 ⟨(1219/1024),(80588419951861/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1219/1024),(624464277444621/1000000000000000)⟩ (by decide +kernel))
private def w166 := EndpointWitness.tail (7209/5920) (7747866087709/3906250000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(7209/5920),(7747866087709/3906250000000)⟩ (by decide +kernel))
private def w167 := EndpointWitness.lens (1171/1024) (61760000341547/100000000000000) (58907117668509/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1596 ⟨(1171/1024),(61760000341547/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(1171/1024),(58907117668509/100000000000000)⟩ (by decide +kernel))
private def w168 := EndpointWitness.tail (21627/19328) (813924788893561/500000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(21627/19328),(813924788893561/500000000000000)⟩ (by decide +kernel))
private def w169 := EndpointWitness.lens (2445/2048) (646693325938813/1000000000000000) (627114201400171/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1704 ⟨(2445/2048),(646693325938813/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2445/2048),(627114201400171/1000000000000000)⟩ (by decide +kernel))
private def w170 := EndpointWitness.tail (5361/5224) (1352313574004073/1000000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(5361/5224),(1352313574004073/1000000000000000)⟩ (by decide +kernel))
private def w171 := EndpointWitness.lens (317/256) (134526433104411/200000000000000) (41404902047863/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1800 ⟨(317/256),(134526433104411/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(317/256),(41404902047863/62500000000000)⟩ (by decide +kernel))
private def w172 := EndpointWitness.tail (1787/1872) (292954001874847/250000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(1787/1872),(292954001874847/250000000000000)⟩ (by decide +kernel))
private def w173 := EndpointWitness.lens (2657/2048) (88436092086973/125000000000000) (356173379838901/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1920 ⟨(2657/2048),(88436092086973/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2657/2048),(356173379838901/500000000000000)⟩ (by decide +kernel))
private def w174 := EndpointWitness.tail (21505/20896) (1360232066253041/1000000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(21505/20896),(1360232066253041/1000000000000000)⟩ (by decide +kernel))
private def w175 := EndpointWitness.lens (2543/2048) (674637011548781/1000000000000000) (665271794332757/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1800 ⟨(2543/2048),(674637011548781/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2543/2048),(665271794332757/1000000000000000)⟩ (by decide +kernel))
private def w176 := EndpointWitness.tail (21505/22464) (1178197349309591/1000000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(21505/22464),(1178197349309591/1000000000000000)⟩ (by decide +kernel))
private def w177 := EndpointWitness.lens (333/256) (354759335998437/500000000000000) (715339077314317/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1920 ⟨(333/256),(354759335998437/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(333/256),(715339077314317/1000000000000000)⟩ (by decide +kernel))
private def w178 := EndpointWitness.tail (5361/6008) (1034571323208793/1000000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(5361/6008),(1034571323208793/1000000000000000)⟩ (by decide +kernel))
private def w179 := EndpointWitness.lens (2789/2048) (373014716159627/500000000000000) (385469982871439/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2052 ⟨(2789/2048),(373014716159627/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2789/2048),(385469982871439/500000000000000)⟩ (by decide +kernel))
private def w180 := EndpointWitness.lens (1547/1024) (837416940181283/1000000000000000) (463483820901607/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2352 ⟨(1547/1024),(837416940181283/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1547/1024),(463483820901607/500000000000000)⟩ (by decide +kernel))
private def w181 := EndpointWitness.lens (1467/1024) (789043619783357/1000000000000000) (13142791072283/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2184 ⟨(1467/1024),(789043619783357/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1467/1024),(13142791072283/15625000000000)⟩ (by decide +kernel))
private def w182 := EndpointWitness.tail (21505/24032) (259959186290851/250000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(21505/24032),(259959186290851/250000000000000)⟩ (by decide +kernel))
private def w183 := EndpointWitness.lens (699/512) (149617833362577/200000000000000) (193545320448893/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2052 ⟨(699/512),(149617833362577/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(699/512),(193545320448893/250000000000000)⟩ (by decide +kernel))
private def w184 := EndpointWitness.lens (1551/1024) (419931248218761/500000000000000) (58219935867187/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2352 ⟨(1551/1024),(419931248218761/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1551/1024),(58219935867187/62500000000000)⟩ (by decide +kernel))
private def w185 := EndpointWitness.lens (1471/1024) (79143883540101/100000000000000) (42260463916267/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2196 ⟨(1471/1024),(79143883540101/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1471/1024),(42260463916267/50000000000000)⟩ (by decide +kernel))
private def w186 := EndpointWitness.tail (10783/10448) (342049231337791/250000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(10783/10448),(342049231337791/250000000000000)⟩ (by decide +kernel))
private def w187 := EndpointWitness.lens (1275/1024) (338321627103563/500000000000000) (334037989533093/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1812 ⟨(1275/1024),(338321627103563/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1275/1024),(334037989533093/500000000000000)⟩ (by decide +kernel))
private def w188 := EndpointWitness.tail (10783/11232) (296153360475593/250000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(10783/11232),(296153360475593/250000000000000)⟩ (by decide +kernel))
private def w189 := EndpointWitness.lens (2671/2048) (177887530502709/250000000000000) (359171858079299/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1932 ⟨(2671/2048),(177887530502709/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2671/2048),(359171858079299/500000000000000)⟩ (by decide +kernel))
private def w190 := EndpointWitness.tail (21627/20896) (1376208422800217/1000000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(21627/20896),(1376208422800217/1000000000000000)⟩ (by decide +kernel))
private def w191 := EndpointWitness.lens (639/512) (21198875229863/31250000000000) (670488241415553/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1812 ⟨(639/512),(21198875229863/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(639/512),(670488241415553/1000000000000000)⟩ (by decide +kernel))
private def w192 := EndpointWitness.tail (801/832) (148883059314947/125000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(801/832),(148883059314947/125000000000000)⟩ (by decide +kernel))
private def w193 := EndpointWitness.lens (1339/1024) (713583093875077/1000000000000000) (360680385064367/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1932 ⟨(1339/1024),(713583093875077/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1339/1024),(360680385064367/500000000000000)⟩ (by decide +kernel))
private def w194 := EndpointWitness.tail (10783/12016) (130641120667063/125000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(10783/12016),(130641120667063/125000000000000)⟩ (by decide +kernel))
private def w195 := EndpointWitness.lens (701/512) (187611294171011/250000000000000) (15558061850879/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2064 ⟨(701/512),(187611294171011/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(701/512),(15558061850879/20000000000000)⟩ (by decide +kernel))
private def w196 := EndpointWitness.lens (1555/1024) (842310718949689/1000000000000000) (2340242048353/2500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2364 ⟨(1555/1024),(842310718949689/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1555/1024),(2340242048353/2500000000000)⟩ (by decide +kernel))
private def w197 := EndpointWitness.lens (2949/2048) (793536607287631/1000000000000000) (848789101530233/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2208 ⟨(2949/2048),(793536607287631/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2949/2048),(848789101530233/1000000000000000)⟩ (by decide +kernel))
private def w198 := EndpointWitness.tail (21627/24032) (1050448120116877/1000000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(21627/24032),(1050448120116877/1000000000000000)⟩ (by decide +kernel))
private def w199 := EndpointWitness.lens (2811/2048) (752508468278433/1000000000000000) (19529376769501/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2064 ⟨(2811/2048),(752508468278433/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2811/2048),(19529376769501/25000000000000)⟩ (by decide +kernel))
private def w200 := EndpointWitness.lens (1559/1024) (844761622622403/1000000000000000) (1881402870069/2000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2376 ⟨(1559/1024),(844761622622403/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1559/1024),(1881402870069/2000000000000)⟩ (by decide +kernel))
private def w201 := EndpointWitness.lens (2957/2048) (795936310602373/1000000000000000) (852901087953169/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2208 ⟨(2957/2048),(795936310602373/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2957/2048),(852901087953169/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitM (.leaf (w4, w5)) (.leaf (w6, w7)))) (.splitT (.splitM (.splitT (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))) (.splitM (.leaf (w12, w13)) (.leaf (w14, w15)))) (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23))))) (.splitM (.splitT (.splitM (.leaf (w24, w25)) (.leaf (w26, w27))) (.splitM (.leaf (w28, w29)) (.leaf (w30, w31)))) (.splitT (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))) (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))))))) (.splitM (.splitT (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w44, w45)))) (.splitT (.splitM (.splitT (.splitM (.leaf (w46, w47)) (.leaf (w48, w49))) (.splitM (.leaf (w50, w51)) (.leaf (w52, w53)))) (.splitT (.splitM (.leaf (w54, w55)) (.leaf (w56, w57))) (.splitM (.leaf (w58, w59)) (.leaf (w60, w61))))) (.splitM (.splitT (.leaf (w62, w63)) (.leaf (w64, w65))) (.splitT (.splitM (.leaf (w66, w67)) (.leaf (w68, w69))) (.splitM (.leaf (w70, w71)) (.leaf (w72, w73)))))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w74, w75)) (.leaf (w76, w77))) (.splitM (.leaf (w78, w79)) (.leaf (w80, w81)))) (.splitT (.splitM (.leaf (w82, w83)) (.leaf (w84, w85))) (.splitM (.leaf (w86, w87)) (.leaf (w88, w89))))) (.splitM (.splitT (.splitM (.leaf (w90, w91)) (.leaf (w92, w93))) (.splitM (.leaf (w94, w95)) (.leaf (w96, w97)))) (.splitT (.splitM (.leaf (w98, w99)) (.leaf (w100, w101))) (.splitM (.leaf (w102, w103)) (.leaf (w104, w105)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w106, w107)) (.leaf (w108, w109))) (.splitM (.leaf (w110, w111)) (.leaf (w112, w113)))) (.splitT (.splitM (.leaf (w114, w115)) (.leaf (w116, w117))) (.splitM (.leaf (w118, w119)) (.leaf (w120, w121))))) (.splitM (.splitT (.splitM (.leaf (w122, w123)) (.leaf (w124, w125))) (.splitM (.leaf (w126, w127)) (.leaf (w128, w129)))) (.splitT (.splitM (.leaf (w130, w131)) (.leaf (w132, w133))) (.splitM (.leaf (w134, w135)) (.leaf (w136, w137))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w138, w139)) (.leaf (w140, w141))) (.splitM (.leaf (w142, w143)) (.leaf (w144, w145)))) (.splitT (.splitM (.leaf (w146, w147)) (.leaf (w148, w149))) (.splitM (.leaf (w150, w151)) (.leaf (w152, w153))))) (.splitM (.splitT (.splitM (.leaf (w154, w155)) (.leaf (w156, w157))) (.splitM (.leaf (w158, w159)) (.leaf (w160, w161)))) (.splitT (.splitM (.leaf (w162, w163)) (.leaf (w164, w165))) (.splitM (.leaf (w166, w167)) (.leaf (w168, w169)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w170, w171)) (.leaf (w172, w173))) (.splitM (.leaf (w174, w175)) (.leaf (w176, w177)))) (.splitT (.splitM (.leaf (w178, w179)) (.leaf (w180, w181))) (.splitM (.leaf (w182, w183)) (.leaf (w184, w185))))) (.splitM (.splitT (.splitM (.leaf (w186, w187)) (.leaf (w188, w189))) (.splitM (.leaf (w190, w191)) (.leaf (w192, w193)))) (.splitT (.splitM (.leaf (w194, w195)) (.leaf (w196, w197))) (.splitM (.leaf (w198, w199)) (.leaf (w200, w201))))))))

private theorem verified_witnesses : tree_Lemma22Part0252.checkWitness ⟨(53/128),(2711/6400),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0252 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0252.AllLeaves (TimeAreaData Y) ⟨(53/128),(2711/6400),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0252 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0252
