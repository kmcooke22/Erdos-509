import WitnessEndpoint
import Lemma22Part0245
import DenseClockReplay1140
import DenseClockReplay1152
import DenseClockReplay1164
import DenseClockReplay1224
import DenseClockReplay1236
import DenseClockReplay1308
import DenseClockReplay1320
import DenseClockReplay1392
import DenseClockReplay1404
import DenseClockReplay1416
import DenseClockReplay1500
import DenseClockReplay1512
import DenseClockReplay1524
import DenseClockReplay1548
import DenseClockReplay1560
import DenseClockReplay1572
import DenseClockReplay1608
import DenseClockReplay1620
import DenseClockReplay1632
import DenseClockReplay1668
import DenseClockReplay1680
import DenseClockReplay1692
import DenseClockReplay1728
import DenseClockReplay1740
import DenseClockReplay1752
import DenseClockReplay1788
import DenseClockReplay1800
import DenseClockReplay1812
import DenseClockReplay1860
import DenseClockReplay1872
import DenseClockReplay1884
import DenseClockReplay1932
import DenseClockReplay1944
import DenseClockReplay1956
import DenseClockReplay2004
import DenseClockReplay2016
import DenseClockReplay2028
import DenseClockReplay2076
import DenseClockReplay2088
import DenseClockReplay2100
import DenseClockReplay2112
import DenseClockReplay2160
import DenseClockReplay2172
import DenseClockReplay2184
import DenseClockReplay2196
import DenseClockReplay2244
import DenseClockReplay2256
import DenseClockReplay2268
import DenseClockReplay2280
import DenseClockReplay2340
import DenseClockReplay2352
import DenseClockReplay2364
import DenseClockReplay2376
import DenseClockReplay2436
import DenseClockReplay2448
import DenseClockReplay2460
import DenseClockReplay2472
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
import LensAreaReplay2561
import LensAreaReplay2625
import LensAreaReplay2689
import LensAreaReplay2753
import LensAreaReplay2817
import LensAreaReplay2881
import LensAreaReplay2945
import LensAreaReplay3009
import LensAreaReplay3073
import LensAreaReplay3137
import LensAreaReplay3201
import TailReplay0192
import TailReplay0256
import TailReplay0448
import TailReplay0512
import TailReplay0704
import TailReplay0768
import TailReplay1216
import TailReplay1280
import TailReplay1600
import TailReplay1664
import TailReplay1920
import TailReplay1984

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (2345/1828) (225920316369713/100000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(2345/1828),(225920316369713/100000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (943/1024) (491737366752403/1000000000000000) (220533582484943/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(943/1024),(491737366752403/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(943/1024),(220533582484943/500000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (2345/2024) (704878098161/400000000000) (fun _ h ht => soundTailReplay1600 h ht ⟨(2345/2024),(704878098161/400000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (1963/2048) (512689516199977/1000000000000000) (464075008639141/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(1963/2048),(512689516199977/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1963/2048),(464075008639141/1000000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (18821/14624) (2278129290233907/1000000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(18821/14624),(2278129290233907/1000000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (473/512) (493366056138753/1000000000000000) (110708791064267/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(473/512),(493366056138753/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(473/512),(110708791064267/250000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (1711/1472) (1775522800980443/1000000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(1711/1472),(1775522800980443/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (1969/2048) (257163424460101/500000000000000) (116474397839861/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(1969/2048),(257163424460101/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1969/2048),(116474397839861/250000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (469/444) (1436169165652467/1000000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(469/444),(1436169165652467/1000000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (2047/2048) (267838185428631/500000000000000) (30625262458249/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨(2047/2048),(267838185428631/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2047/2048),(30625262458249/62500000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (2345/2416) (1209965467587137/1000000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(2345/2416),(1209965467587137/1000000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (1069/1024) (280370567397343/500000000000000) (51915646532737/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1392 ⟨(1069/1024),(280370567397343/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(1069/1024),(51915646532737/100000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (37581/38656) (1213790203027571/1000000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(37581/38656),(1213790203027571/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (1071/1024) (561846919440987/1000000000000000) (520464777570767/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1404 ⟨(1071/1024),(561846919440987/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(1071/1024),(520464777570767/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (18821/17760) (1446068704995949/1000000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(18821/17760),(1446068704995949/1000000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (1027/1024) (537598308829303/1000000000000000) (492206270277843/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨(1027/1024),(537598308829303/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1027/1024),(492206270277843/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (18821/19328) (608813514283047/500000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(18821/19328),(608813514283047/500000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (2145/2048) (56267648606921/100000000000000) (521447547060637/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1404 ⟨(2145/2048),(56267648606921/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2145/2048),(521447547060637/1000000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (37703/38656) (610737991209927/500000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(37703/38656),(610737991209927/500000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (537/512) (563506248697647/1000000000000000) (104486327387473/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1404 ⟨(537/512),(563506248697647/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(537/512),(104486327387473/200000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (9441/7312) (2297213967480707/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(9441/7312),(2297213967480707/1000000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (949/1024) (494995402088129/1000000000000000) (222303634308297/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(949/1024),(494995402088129/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(949/1024),(222303634308297/500000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (9441/8096) (111809447088303/62500000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(9441/8096),(111809447088303/62500000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (247/256) (103247589446619/200000000000000) (468029540064537/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(247/256),(103247589446619/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(247/256),(468029540064537/1000000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (18943/14624) (579114630917919/250000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(18943/14624),(579114630917919/250000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (1903/2048) (496353693963807/1000000000000000) (111521793935343/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(1903/2048),(496353693963807/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1903/2048),(111521793935343/250000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (18943/16192) (360496213006099/200000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(18943/16192),(360496213006099/200000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (991/1024) (51787678641829/100000000000000) (234930878428667/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(991/1024),(51787678641829/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(991/1024),(234930878428667/500000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (3147/2960) (1456036482038413/1000000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(3147/2960),(1456036482038413/1000000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (515/512) (539246481573349/1000000000000000) (494098981845629/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(515/512),(539246481573349/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(515/512),(494098981845629/1000000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (9441/9664) (612668551463401/500000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(9441/9664),(612668551463401/500000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (269/256) (564612904457379/1000000000000000) (523745817593/1000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1416 ⟨(269/256),(564612904457379/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(269/256),(523745817593/1000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (18943/17760) (9162956044647/6250000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(18943/17760),(9162956044647/6250000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (1033/1024) (540895393574357/1000000000000000) (495996544431743/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(1033/1024),(540895393574357/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1033/1024),(495996544431743/1000000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (18943/19328) (77068499866149/62500000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(18943/19328),(77068499866149/62500000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (1079/1024) (35392096555111/62500000000000) (525721523882543/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1416 ⟨(1079/1024),(35392096555111/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(1079/1024),(525721523882543/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (2345/2514) (1121783195675461/1000000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(2345/2514),(1121783195675461/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (1119/1024) (3678076868963/6250000000000) (69073568283887/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1500 ⟨(1119/1024),(3678076868963/6250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(1119/1024),(69073568283887/125000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (2345/2612) (522975026019933/500000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(2345/2612),(522975026019933/500000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (2291/2048) (603293530928521/1000000000000000) (14273773419661/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1548 ⟨(2291/2048),(603293530928521/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2291/2048),(14273773419661/25000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (12527/13408) (225038149205547/200000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(12527/13408),(225038149205547/200000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (2241/2048) (29466417088643/50000000000000) (110723122034953/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1500 ⟨(2241/2048),(29466417088643/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2241/2048),(110723122034953/200000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (37581/41792) (131125983792841/125000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(37581/41792),(131125983792841/125000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (2295/2048) (302206658748027/500000000000000) (114471168952553/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1548 ⟨(2295/2048),(302206658748027/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2295/2048),(114471168952553/200000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.lens (199/128) (865085861154673/1000000000000000) (489872797565653/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2436 ⟨(199/128),(865085861154673/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(199/128),(489872797565653/500000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (2347/2048) (619006049164539/1000000000000000) (590872362750841/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1608 ⟨(2347/2048),(619006049164539/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2347/2048),(590872362750841/1000000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.lens (1543/1024) (834974035375201/1000000000000000) (922442569310683/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2340 ⟨(1543/1024),(834974035375201/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1543/1024),(922442569310683/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (2405/2048) (25414495100483/40000000000000) (61210117970081/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1668 ⟨(2405/2048),(25414495100483/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2405/2048),(61210117970081/100000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.lens (3189/2048) (433316648700057/500000000000000) (98278275399613/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2436 ⟨(3189/2048),(433316648700057/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3189/2048),(98278275399613/100000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (1175/1024) (154962494076557/250000000000000) (295977616876621/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1608 ⟨(1175/1024),(154962494076557/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(1175/1024),(295977616876621/500000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.lens (1545/1024) (836195157268499/1000000000000000) (462350919428153/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2340 ⟨(1545/1024),(836195157268499/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1545/1024),(462350919428153/500000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (2409/2048) (159123395787563/250000000000000) (306794253183001/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1668 ⟨(2409/2048),(159123395787563/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2409/2048),(306794253183001/500000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (18821/20112) (1128608647220927/1000000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(18821/20112),(1128608647220927/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (2245/2048) (590443391066979/1000000000000000) (554987292161961/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1500 ⟨(2245/2048),(590443391066979/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2245/2048),(554987292161961/1000000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (18821/20896) (1052074628128651/1000000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(18821/20896),(1052074628128651/1000000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (1149/1024) (605253410654023/1000000000000000) (57341131790031/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1560 ⟨(1149/1024),(605253410654023/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1149/1024),(57341131790031/100000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (37703/40224) (1132036930696953/1000000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(37703/40224),(1132036930696953/1000000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (281/256) (591279922823629/1000000000000000) (22240710279353/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1512 ⟨(281/256),(591279922823629/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(281/256),(22240710279353/40000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (37703/41792) (131893793941509/125000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(37703/41792),(131893793941509/125000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (1151/1024) (303186936673443/500000000000000) (574821013910783/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1560 ⟨(1151/1024),(303186936673443/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1151/1024),(574821013910783/1000000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.lens (3193/2048) (433936021615679/500000000000000) (98522076835533/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2448 ⟨(3193/2048),(433936021615679/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3193/2048),(98522076835533/100000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (1177/1024) (31048778154039/50000000000000) (593401591382131/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1608 ⟨(1177/1024),(31048778154039/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(1177/1024),(593401591382131/1000000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.lens (3095/2048) (209430622352361/250000000000000) (46376755853251/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2352 ⟨(3095/2048),(209430622352361/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3095/2048),(46376755853251/50000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (603/512) (637342260853139/1000000000000000) (614706016248437/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1668 ⟨(603/512),(637342260853139/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(603/512),(614706016248437/1000000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.lens (1599/1024) (869421474848781/1000000000000000) (494139352610139/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2448 ⟨(1599/1024),(869421474848781/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(1599/1024),(494139352610139/500000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (2357/2048) (310910008346351/500000000000000) (594488263332011/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1620 ⟨(2357/2048),(310910008346351/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2357/2048),(594488263332011/1000000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.lens (3099/2048) (6554258603023/7812500000000) (232452282751927/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2352 ⟨(3099/2048),(6554258603023/7812500000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3099/2048),(232452282751927/250000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (151/128) (638474196656173/1000000000000000) (616198726163353/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1680 ⟨(151/128),(638474196656173/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(151/128),(616198726163353/1000000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.lens (2993/2048) (806765020271433/1000000000000000) (871684529221581/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2244 ⟨(2993/2048),(806765020271433/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2993/2048),(871684529221581/1000000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (1233/1024) (326329548074433/500000000000000) (39695177939437/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1728 ⟨(1233/1024),(326329548074433/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1233/1024),(39695177939437/62500000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.lens (2905/2048) (195095193784403/250000000000000) (413281719591577/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2160 ⟨(2905/2048),(195095193784403/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2905/2048),(413281719591577/500000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (1265/1024) (67091483271743/100000000000000) (132018535324009/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1788 ⟨(1265/1024),(67091483271743/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1265/1024),(132018535324009/200000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.lens (2997/2048) (807971278533537/1000000000000000) (218450085305053/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2256 ⟨(2997/2048),(807971278533537/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2997/2048),(218450085305053/250000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (1235/1024) (653796781597641/1000000000000000) (159164606980141/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1728 ⟨(1235/1024),(653796781597641/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1235/1024),(159164606980141/250000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.lens (1455/1024) (6254977355439/8000000000000) (165811283348641/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2160 ⟨(1455/1024),(6254977355439/8000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1455/1024),(165811283348641/200000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (1267/1024) (336029803989911/500000000000000) (661682306190167/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1788 ⟨(1267/1024),(336029803989911/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1267/1024),(661682306190167/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.lens (1411/1024) (755754165550647/1000000000000000) (786346061991051/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2076 ⟨(1411/1024),(755754165550647/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(1411/1024),(786346061991051/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (1299/1024) (172609624107223/250000000000000) (85950341314809/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1860 ⟨(1299/1024),(172609624107223/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(1299/1024),(85950341314809/125000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.lens (2743/2048) (146506933554013/200000000000000) (374993253982523/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2004 ⟨(2743/2048),(146506933554013/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2743/2048),(374993253982523/500000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (2669/2048) (177742388185769/250000000000000) (717483985190877/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1932 ⟨(2669/2048),(177742388185769/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2669/2048),(717483985190877/1000000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.lens (1413/1024) (9461693112759/12500000000000) (394117688914429/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2088 ⟨(1413/1024),(9461693112759/12500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(1413/1024),(394117688914429/500000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (1301/1024) (691591145571941/1000000000000000) (172313484997491/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1860 ⟨(1301/1024),(691591145571941/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(1301/1024),(172313484997491/250000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.lens (687/512) (733998110017869/1000000000000000) (94029428128483/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2004 ⟨(687/512),(733998110017869/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(687/512),(94029428128483/125000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (2673/2048) (712130815511051/1000000000000000) (359602230300331/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1932 ⟨(2673/2048),(712130815511051/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2673/2048),(359602230300331/500000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.lens (1501/1024) (809479973239903/1000000000000000) (27389166822183/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2256 ⟨(1501/1024),(809479973239903/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(1501/1024),(27389166822183/31250000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (1237/1024) (81866862662187/125000000000000) (638197281519613/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1728 ⟨(1237/1024),(81866862662187/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1237/1024),(638197281519613/1000000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.lens (1457/1024) (39153297087447/50000000000000) (415528374408723/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2172 ⟨(1457/1024),(39153297087447/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1457/1024),(415528374408723/500000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (1269/1024) (673204836541003/1000000000000000) (165818859084517/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1800 ⟨(1269/1024),(673204836541003/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1269/1024),(165818859084517/250000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.lens (1503/1024) (405343814294799/500000000000000) (878582355167673/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2256 ⟨(1503/1024),(405343814294799/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(1503/1024),(878582355167673/1000000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (2477/2048) (163947194187937/250000000000000) (1278707155379/2000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1740 ⟨(2477/2048),(163947194187937/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2477/2048),(1278707155379/2000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.lens (1459/1024) (196065074923263/250000000000000) (104132799515901/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2172 ⟨(1459/1024),(196065074923263/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1459/1024),(104132799515901/125000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (1271/1024) (168587629904583/250000000000000) (166218020477167/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1800 ⟨(1271/1024),(168587629904583/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1271/1024),(166218020477167/250000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.lens (2831/2048) (189603207321847/250000000000000) (790603789566217/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2088 ⟨(2831/2048),(189603207321847/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2831/2048),(790603789566217/1000000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (1303/1024) (346372134579937/500000000000000) (86363614091771/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1860 ⟨(1303/1024),(346372134579937/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(1303/1024),(86363614091771/125000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.lens (43/32) (183792363111631/250000000000000) (754039518441253/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2016 ⟨(43/32),(183792363111631/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(43/32),(754039518441253/1000000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (2677/2048) (713292575877071/1000000000000000) (360464499363201/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1932 ⟨(2677/2048),(713292575877071/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2677/2048),(360464499363201/500000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.lens (2835/2048) (759595356067803/1000000000000000) (198125989731357/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2088 ⟨(2835/2048),(759595356067803/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2835/2048),(198125989731357/250000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (2609/2048) (346804711985911/500000000000000) (692152621658813/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1872 ⟨(2609/2048),(346804711985911/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2609/2048),(692152621658813/1000000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.lens (689/512) (736341319632081/1000000000000000) (755848041667279/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2016 ⟨(689/512),(736341319632081/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(689/512),(755848041667279/1000000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (2681/2048) (28578193407197/40000000000000) (72265761726229/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1944 ⟨(2681/2048),(28578193407197/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2681/2048),(72265761726229/100000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (3147/3352) (227095125598647/200000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(3147/3352),(227095125598647/200000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (563/512) (296197812847579/500000000000000) (139348497411791/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1512 ⟨(563/512),(296197812847579/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(563/512),(139348497411791/250000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (9441/10448) (105823506676383/100000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(9441/10448),(105823506676383/100000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (2305/2048) (607214474801563/1000000000000000) (143970022729509/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1560 ⟨(2305/2048),(607214474801563/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2305/2048),(143970022729509/250000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.tail (37825/40224) (227784954148599/200000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(37825/40224),(227784954148599/200000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (2255/2048) (593232648802339/1000000000000000) (111685575922109/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1512 ⟨(2255/2048),(593232648802339/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2255/2048),(111685575922109/200000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.tail (37825/41792) (1061328800111393/1000000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(37825/41792),(1061328800111393/1000000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (2309/2048) (24333424673221/40000000000000) (577294609285741/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1572 ⟨(2309/2048),(24333424673221/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2309/2048),(577294609285741/1000000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.lens (1601/1024) (870661822054997/1000000000000000) (990733434596883/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2448 ⟨(1601/1024),(870661822054997/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3201 ⟨(1601/1024),(990733434596883/1000000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (2361/2048) (311473153543217/500000000000000) (595939707154991/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1620 ⟨(2361/2048),(311473153543217/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2361/2048),(595939707154991/1000000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.lens (97/64) (168094860304711/200000000000000) (932660939630193/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2352 ⟨(97/64),(168094860304711/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(97/64),(932660939630193/1000000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (605/512) (639606551241871/1000000000000000) (77211816225637/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1680 ⟨(605/512),(639606551241871/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(605/512),(77211816225637/125000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.lens (3207/2048) (218053315440867/250000000000000) (993812381831049/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2460 ⟨(3207/2048),(218053315440867/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3201 ⟨(3207/2048),(993812381831049/1000000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (2365/2048) (624073001041699/1000000000000000) (597394073855009/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1620 ⟨(2365/2048),(624073001041699/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2365/2048),(597394073855009/1000000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.lens (777/512) (210424603136689/250000000000000) (934949858350361/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2364 ⟨(777/512),(210424603136689/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(777/512),(934949858350361/1000000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (2423/2048) (640456092685501/1000000000000000) (61881842053127/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1680 ⟨(2423/2048),(640456092685501/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2423/2048),(61881842053127/100000000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.tail (18943/20112) (228476878135109/200000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(18943/20112),(228476878135109/200000000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (1129/1024) (37129367700299/62500000000000) (139865811238637/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1512 ⟨(1129/1024),(37129367700299/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1129/1024),(139865811238637/250000000000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.tail (18943/20896) (1064431577939077/1000000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(18943/20896),(1064431577939077/1000000000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.lens (289/256) (121835345799013/200000000000000) (289178658004293/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1572 ⟨(289/256),(121835345799013/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(289/256),(289178658004293/500000000000000)⟩ (by decide +kernel))
private def w120 := EndpointWitness.tail (12649/13408) (1145854519616579/1000000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(12649/13408),(1145854519616579/1000000000000000)⟩ (by decide +kernel))
private def w121 := EndpointWitness.lens (1131/1024) (595186525167909/1000000000000000) (112169206979161/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1524 ⟨(1131/1024),(595186525167909/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1131/1024),(112169206979161/200000000000000)⟩ (by decide +kernel))
private def w122 := EndpointWitness.tail (37947/41792) (1067543426688277/1000000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(37947/41792),(1067543426688277/1000000000000000)⟩ (by decide +kernel))
private def w123 := EndpointWitness.lens (579/512) (152574638396117/250000000000000) (579776691333543/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1572 ⟨(579/512),(152574638396117/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(579/512),(579776691333543/1000000000000000)⟩ (by decide +kernel))
private def w124 := EndpointWitness.lens (3211/2048) (873455220559513/1000000000000000) (498142006699807/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2460 ⟨(3211/2048),(873455220559513/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3201 ⟨(3211/2048),(498142006699807/500000000000000)⟩ (by decide +kernel))
private def w125 := EndpointWitness.lens (37/32) (624918287000699/1000000000000000) (149621693567099/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1632 ⟨(37/32),(624918287000699/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(37/32),(149621693567099/250000000000000)⟩ (by decide +kernel))
private def w126 := EndpointWitness.lens (3113/2048) (843229492824741/1000000000000000) (937820399198307/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2364 ⟨(3113/2048),(843229492824741/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3113/2048),(937820399198307/1000000000000000)⟩ (by decide +kernel))
private def w127 := EndpointWitness.lens (2427/2048) (320794591427973/500000000000000) (310159834593849/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1680 ⟨(2427/2048),(320794591427973/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2427/2048),(310159834593849/500000000000000)⟩ (by decide +kernel))
private def w128 := EndpointWitness.lens (201/128) (875008681177397/1000000000000000) (499692103292101/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2472 ⟨(201/128),(875008681177397/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3201 ⟨(201/128),(499692103292101/500000000000000)⟩ (by decide +kernel))
private def w129 := EndpointWitness.lens (593/512) (125209137962371/200000000000000) (119989257009407/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1632 ⟨(593/512),(125209137962371/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(593/512),(119989257009407/200000000000000)⟩ (by decide +kernel))
private def w130 := EndpointWitness.lens (3117/2048) (105556889065683/125000000000000) (470062192611311/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2376 ⟨(3117/2048),(105556889065683/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3117/2048),(470062192611311/500000000000000)⟩ (by decide +kernel))
private def w131 := EndpointWitness.lens (2431/2048) (642722694916937/1000000000000000) (155456011774277/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1692 ⟨(2431/2048),(642722694916937/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2431/2048),(155456011774277/250000000000000)⟩ (by decide +kernel))
private def w132 := EndpointWitness.lens (3011/2048) (3248792300279/4000000000000) (881251945627607/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2268 ⟨(3011/2048),(3248792300279/4000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3011/2048),(881251945627607/1000000000000000)⟩ (by decide +kernel))
private def w133 := EndpointWitness.lens (2481/2048) (65692765920163/100000000000000) (640898191600287/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1740 ⟨(2481/2048),(65692765920163/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2481/2048),(640898191600287/1000000000000000)⟩ (by decide +kernel))
private def w134 := EndpointWitness.lens (1461/1024) (785455244861653/1000000000000000) (835073383115023/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2172 ⟨(1461/1024),(785455244861653/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1461/1024),(835073383115023/1000000000000000)⟩ (by decide +kernel))
private def w135 := EndpointWitness.lens (1273/1024) (675496658432419/1000000000000000) (83309032227563/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1800 ⟨(1273/1024),(675496658432419/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1273/1024),(83309032227563/125000000000000)⟩ (by decide +kernel))
private def w136 := EndpointWitness.lens (3015/2048) (813407136184963/1000000000000000) (220848576863311/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2268 ⟨(3015/2048),(813407136184963/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3015/2048),(220848576863311/250000000000000)⟩ (by decide +kernel))
private def w137 := EndpointWitness.lens (2485/2048) (329033489559981/500000000000000) (642446116129939/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1740 ⟨(2485/2048),(329033489559981/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2485/2048),(642446116129939/1000000000000000)⟩ (by decide +kernel))
private def w138 := EndpointWitness.lens (2927/2048) (786949754551523/1000000000000000) (837594663229837/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2184 ⟨(2927/2048),(786949754551523/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2927/2048),(837594663229837/1000000000000000)⟩ (by decide +kernel))
private def w139 := EndpointWitness.lens (2549/2048) (338178281178169/500000000000000) (667674715557011/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1812 ⟨(2549/2048),(338178281178169/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2549/2048),(667674715557011/1000000000000000)⟩ (by decide +kernel))
private def w140 := EndpointWitness.lens (2839/2048) (380389218933757/500000000000000) (39720449371527/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2100 ⟨(2839/2048),(380389218933757/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2839/2048),(39720449371527/50000000000000)⟩ (by decide +kernel))
private def w141 := EndpointWitness.lens (2613/2048) (6947633809071/10000000000000) (138762843813377/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1872 ⟨(2613/2048),(6947633809071/10000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2613/2048),(138762843813377/200000000000000)⟩ (by decide +kernel))
private def w142 := EndpointWitness.lens (345/256) (737513712991087/1000000000000000) (757661014324431/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2016 ⟨(345/256),(737513712991087/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(345/256),(757661014324431/1000000000000000)⟩ (by decide +kernel))
private def w143 := EndpointWitness.lens (2685/2048) (715617594762181/1000000000000000) (724390333994167/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1944 ⟨(2685/2048),(715617594762181/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2685/2048),(724390333994167/1000000000000000)⟩ (by decide +kernel))
private def w144 := EndpointWitness.lens (2843/2048) (761962076192541/1000000000000000) (159263779401699/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2100 ⟨(2843/2048),(761962076192541/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2843/2048),(159263779401699/200000000000000)⟩ (by decide +kernel))
private def w145 := EndpointWitness.lens (2617/2048) (695917815800469/1000000000000000) (695479624387709/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1872 ⟨(2617/2048),(695917815800469/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2617/2048),(695479624387709/1000000000000000)⟩ (by decide +kernel))
private def w146 := EndpointWitness.lens (691/512) (738686633944211/1000000000000000) (379739228067679/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2028 ⟨(691/512),(738686633944211/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(691/512),(379739228067679/500000000000000)⟩ (by decide +kernel))
private def w147 := EndpointWitness.lens (2689/2048) (716780855970197/1000000000000000) (45382947925007/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1944 ⟨(2689/2048),(716780855970197/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2689/2048),(45382947925007/62500000000000)⟩ (by decide +kernel))
private def w148 := EndpointWitness.lens (3019/2048) (814616824886777/1000000000000000) (885542645823621/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2268 ⟨(3019/2048),(814616824886777/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3019/2048),(885542645823621/1000000000000000)⟩ (by decide +kernel))
private def w149 := EndpointWitness.lens (2489/2048) (82400842210301/125000000000000) (64399736518967/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1752 ⟨(2489/2048),(82400842210301/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2489/2048),(64399736518967/100000000000000)⟩ (by decide +kernel))
private def w150 := EndpointWitness.lens (2931/2048) (157629205369783/200000000000000) (419808877285063/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2184 ⟨(2931/2048),(157629205369783/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2931/2048),(419808877285063/500000000000000)⟩ (by decide +kernel))
private def w151 := EndpointWitness.lens (2553/2048) (338751750828321/500000000000000) (669281105686801/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1812 ⟨(2553/2048),(338751750828321/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2553/2048),(669281105686801/1000000000000000)⟩ (by decide +kernel))
private def w152 := EndpointWitness.lens (189/128) (408064910473511/500000000000000) (888236516273441/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2280 ⟨(189/128),(408064910473511/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(189/128),(888236516273441/1000000000000000)⟩ (by decide +kernel))
private def w153 := EndpointWitness.lens (623/512) (660061845173403/1000000000000000) (645162992114051/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1752 ⟨(623/512),(660061845173403/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(623/512),(645162992114051/1000000000000000)⟩ (by decide +kernel))
private def w154 := EndpointWitness.lens (2935/2048) (789342891603363/1000000000000000) (33665850638987/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2196 ⟨(2935/2048),(789342891603363/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2935/2048),(33665850638987/40000000000000)⟩ (by decide +kernel))
private def w155 := EndpointWitness.lens (2557/2048) (135730180013443/200000000000000) (335445533783569/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1812 ⟨(2557/2048),(135730180013443/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2557/2048),(335445533783569/500000000000000)⟩ (by decide +kernel))
private def w156 := EndpointWitness.lens (2847/2048) (381573136276717/500000000000000) (798233709705721/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2100 ⟨(2847/2048),(381573136276717/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2847/2048),(798233709705721/1000000000000000)⟩ (by decide +kernel))
private def w157 := EndpointWitness.lens (2621/2048) (174268182484011/250000000000000) (697148854008667/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1884 ⟨(2621/2048),(174268182484011/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2621/2048),(697148854008667/1000000000000000)⟩ (by decide +kernel))
private def w158 := EndpointWitness.lens (173/128) (369930041958131/500000000000000) (15226007738551/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2028 ⟨(173/128),(369930041958131/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(173/128),(15226007738551/20000000000000)⟩ (by decide +kernel))
private def w159 := EndpointWitness.lens (2693/2048) (717944620154139/1000000000000000) (727868133651037/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1956 ⟨(2693/2048),(717944620154139/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2693/2048),(727868133651037/1000000000000000)⟩ (by decide +kernel))
private def w160 := EndpointWitness.lens (2851/2048) (764331028465293/1000000000000000) (800153447688937/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2112 ⟨(2851/2048),(764331028465293/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2851/2048),(800153447688937/1000000000000000)⟩ (by decide +kernel))
private def w161 := EndpointWitness.lens (2625/2048) (698228124601469/1000000000000000) (698821924400443/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1884 ⟨(2625/2048),(698228124601469/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(2625/2048),(698821924400443/1000000000000000)⟩ (by decide +kernel))
private def w162 := EndpointWitness.lens (693/512) (74103406433621/100000000000000) (763126826634031/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2028 ⟨(693/512),(74103406433621/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(693/512),(763126826634031/1000000000000000)⟩ (by decide +kernel))
private def w163 := EndpointWitness.lens (2697/2048) (719108888668001/1000000000000000) (729613252611287/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1956 ⟨(2697/2048),(719108888668001/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2697/2048),(729613252611287/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitM (.leaf (w4, w5)) (.leaf (w6, w7)))) (.splitT (.splitM (.leaf (w8, w9)) (.splitT (.leaf (w10, w11)) (.leaf (w12, w13)))) (.splitM (.leaf (w14, w15)) (.splitT (.leaf (w16, w17)) (.leaf (w18, w19)))))) (.splitM (.splitT (.splitM (.leaf (w20, w21)) (.leaf (w22, w23))) (.splitM (.leaf (w24, w25)) (.leaf (w26, w27)))) (.splitT (.splitM (.leaf (w28, w29)) (.leaf (w30, w31))) (.splitM (.leaf (w32, w33)) (.leaf (w34, w35)))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))) (.splitM (.leaf (w40, w41)) (.leaf (w42, w43)))) (.splitT (.splitM (.leaf (w44, w45)) (.leaf (w46, w47))) (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))))) (.splitM (.splitT (.splitM (.leaf (w52, w53)) (.leaf (w54, w55))) (.splitM (.leaf (w56, w57)) (.leaf (w58, w59)))) (.splitT (.splitM (.leaf (w60, w61)) (.leaf (w62, w63))) (.splitM (.leaf (w64, w65)) (.leaf (w66, w67)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w68, w69)) (.leaf (w70, w71))) (.splitM (.leaf (w72, w73)) (.leaf (w74, w75)))) (.splitT (.splitM (.leaf (w76, w77)) (.leaf (w78, w79))) (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))))) (.splitM (.splitT (.splitM (.leaf (w84, w85)) (.leaf (w86, w87))) (.splitM (.leaf (w88, w89)) (.leaf (w90, w91)))) (.splitT (.splitM (.leaf (w92, w93)) (.leaf (w94, w95))) (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w100, w101)) (.leaf (w102, w103))) (.splitM (.leaf (w104, w105)) (.leaf (w106, w107)))) (.splitT (.splitM (.leaf (w108, w109)) (.leaf (w110, w111))) (.splitM (.leaf (w112, w113)) (.leaf (w114, w115))))) (.splitM (.splitT (.splitM (.leaf (w116, w117)) (.leaf (w118, w119))) (.splitM (.leaf (w120, w121)) (.leaf (w122, w123)))) (.splitT (.splitM (.leaf (w124, w125)) (.leaf (w126, w127))) (.splitM (.leaf (w128, w129)) (.leaf (w130, w131)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w132, w133)) (.leaf (w134, w135))) (.splitM (.leaf (w136, w137)) (.leaf (w138, w139)))) (.splitT (.splitM (.leaf (w140, w141)) (.leaf (w142, w143))) (.splitM (.leaf (w144, w145)) (.leaf (w146, w147))))) (.splitM (.splitT (.splitM (.leaf (w148, w149)) (.leaf (w150, w151))) (.splitM (.leaf (w152, w153)) (.leaf (w154, w155)))) (.splitT (.splitM (.leaf (w156, w157)) (.leaf (w158, w159))) (.splitM (.leaf (w160, w161)) (.leaf (w162, w163))))))))

private theorem verified_witnesses : tree_Lemma22Part0245.checkWitness ⟨(469/1280),(4751/12800),(51/200),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0245 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0245.AllLeaves (TimeAreaData Y) ⟨(469/1280),(4751/12800),(51/200),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0245 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0245
