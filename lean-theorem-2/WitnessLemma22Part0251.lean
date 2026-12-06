import WitnessEndpoint
import Lemma22Part0251
import DenseClockReplay0840
import DenseClockReplay0852
import DenseClockReplay0864
import DenseClockReplay0936
import DenseClockReplay0948
import DenseClockReplay0960
import DenseClockReplay1056
import DenseClockReplay1068
import DenseClockReplay1080
import DenseClockReplay1116
import DenseClockReplay1128
import DenseClockReplay1140
import DenseClockReplay1152
import DenseClockReplay1176
import DenseClockReplay1188
import DenseClockReplay1200
import DenseClockReplay1212
import DenseClockReplay1224
import DenseClockReplay1248
import DenseClockReplay1260
import DenseClockReplay1272
import DenseClockReplay1284
import DenseClockReplay1296
import DenseClockReplay1332
import DenseClockReplay1344
import DenseClockReplay1356
import DenseClockReplay1368
import DenseClockReplay1416
import DenseClockReplay1428
import DenseClockReplay1440
import DenseClockReplay1452
import DenseClockReplay1464
import DenseClockReplay1512
import DenseClockReplay1524
import DenseClockReplay1536
import DenseClockReplay1548
import DenseClockReplay1608
import DenseClockReplay1620
import DenseClockReplay1632
import DenseClockReplay1644
import DenseClockReplay1656
import DenseClockReplay1716
import DenseClockReplay1728
import DenseClockReplay1740
import DenseClockReplay1752
import DenseClockReplay1764
import DenseClockReplay1836
import DenseClockReplay1848
import DenseClockReplay1860
import DenseClockReplay1872
import DenseClockReplay1884
import DenseClockReplay1956
import DenseClockReplay1968
import DenseClockReplay1980
import DenseClockReplay1992
import DenseClockReplay2004
import DenseClockReplay2016
import DenseClockReplay2100
import DenseClockReplay2112
import DenseClockReplay2124
import DenseClockReplay2136
import DenseClockReplay2148
import DenseClockReplay2256
import DenseClockReplay2268
import DenseClockReplay2280
import DenseClockReplay2292
import DenseClockReplay2304
import DenseClockReplay2424
import DenseClockReplay2436
import DenseClockReplay2448
import DenseClockReplay2460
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
import LensAreaReplay2433
import LensAreaReplay2497
import LensAreaReplay2561
import LensAreaReplay2689
import LensAreaReplay2753
import LensAreaReplay2817
import LensAreaReplay2881
import LensAreaReplay2945
import LensAreaReplay3009
import LensAreaReplay3137
import LensAreaReplay3201
import TailReplay0000
import TailReplay0384
import TailReplay0448
import TailReplay0512
import TailReplay0832
import TailReplay0896
import TailReplay0960
import TailReplay1280
import TailReplay1344
import TailReplay1408
import TailReplay1664
import TailReplay1728
import TailReplay1920
import TailReplay1984
import TailReplay2112
import TailReplay2176
import TailReplay2304
import TailReplay2368
import TailReplay2560
import TailReplay2752
import TailReplay3008
import TailReplay3200
import TailReplay3456

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (863/152) (14833298220839683527/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(863/152),(14833298220839683527/1000000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (197/256) (408415403903267/1000000000000000) (70950837423947/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(197/256),(408415403903267/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(197/256),(70950837423947/200000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (2589/848) (38952834769221873/500000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(2589/848),(38952834769221873/500000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (1677/2048) (217696663739053/500000000000000) (381866097706819/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0936 ⟨(1677/2048),(217696663739053/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1677/2048),(381866097706819/1000000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (10417/1824) (12687496068942999/800000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(10417/1824),(12687496068942999/800000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (1585/2048) (410813244738279/1000000000000000) (22320897020931/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(1585/2048),(410813244738279/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1585/2048),(22320897020931/62500000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (10417/3392) (2523709412403269/31250000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(10417/3392),(2523709412403269/31250000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (1687/2048) (438072849175363/1000000000000000) (24037502218031/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0948 ⟨(1687/2048),(438072849175363/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1687/2048),(24037502218031/62500000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (863/348) (2475770538866361/100000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(863/348),(2475770538866361/100000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (7/8) (116576200728633/250000000000000) (413886123185591/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(7/8),(116576200728633/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(7/8),(413886123185591/1000000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (2589/1240) (18086697716983/1600000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(2589/1240),(18086697716983/1600000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (1855/2048) (483332823856443/1000000000000000) (43199697687671/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(1855/2048),(483332823856443/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1855/2048),(43199697687671/100000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (20773/8352) (25122002331956143/1000000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(20773/8352),(25122002331956143/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (1797/2048) (467653732654597/1000000000000000) (415308177755713/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(1797/2048),(467653732654597/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1797/2048),(415308177755713/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (20773/9920) (11444067725519041/1000000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(20773/9920),(11444067725519041/1000000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (465/512) (484687230969297/1000000000000000) (27090792492569/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(465/512),(484687230969297/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(465/512),(27090792492569/62500000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (2589/1436) (1598270129833653/250000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(2589/1436),(1598270129833653/250000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (961/1024) (50151940829553/100000000000000) (11293430725939/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(961/1024),(50151940829553/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(961/1024),(11293430725939/25000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (863/544) (2073034739807031/500000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(863/544),(2073034739807031/500000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (1995/2048) (260715004941599/500000000000000) (47384699424219/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(1995/2048),(260715004941599/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1995/2048),(47384699424219/100000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (20773/11488) (3230667697054561/500000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(20773/11488),(3230667697054561/500000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (241/256) (503152079719509/1000000000000000) (453530229254623/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(241/256),(503152079719509/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(241/256),(453530229254623/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (20773/13056) (836998686668531/200000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(20773/13056),(836998686668531/200000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (2001/2048) (523071075813969/1000000000000000) (3716355604359/7812500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(2001/2048),(523071075813969/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2001/2048),(3716355604359/7812500000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (10417/4176) (25491659718020181/1000000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(10417/4176),(25491659718020181/1000000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (901/1024) (234501543976409/500000000000000) (416732826642673/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(901/1024),(234501543976409/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(901/1024),(416732826642673/1000000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (10417/4960) (231713606374109/20000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(10417/4960),(231713606374109/20000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (1865/2048) (243021041817713/500000000000000) (86982228914333/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(1865/2048),(243021041817713/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1865/2048),(86982228914333/200000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (6965/2784) (12933378211511659/500000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(6965/2784),(12933378211511659/500000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (1807/2048) (47035287037419/100000000000000) (418160082759567/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(1807/2048),(47035287037419/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1807/2048),(418160082759567/1000000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (4179/1984) (11729045271894533/1000000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(4179/1984),(11729045271894533/1000000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (935/1024) (487397383467993/1000000000000000) (87274476935653/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(935/1024),(487397383467993/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(935/1024),(87274476935653/200000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (10417/5744) (6530318982985779/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(10417/5744),(6530318982985779/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (1933/2048) (504513153739137/1000000000000000) (455027644852669/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(1933/2048),(504513153739137/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1933/2048),(455027644852669/1000000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (10417/6528) (264017675705223/62500000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(10417/6528),(264017675705223/62500000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (1003/1024) (524439172523423/1000000000000000) (477235779652989/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(1003/1024),(524439172523423/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1003/1024),(477235779652989/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (20895/11488) (6600039065983861/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(20895/11488),(6600039065983861/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (1939/2048) (253073531229329/500000000000000) (22841423202659/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(1939/2048),(253073531229329/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1939/2048),(22841423202659/50000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (6965/4352) (266496315256057/62500000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(6965/4352),(266496315256057/62500000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (503/512) (21043261651501/40000000000000) (239545354867031/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(503/512),(21043261651501/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(503/512),(239545354867031/500000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (5239/912) (16956418982867683057/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(5239/912),(16956418982867683057/1000000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (797/1024) (82642451934601/200000000000000) (359521317682769/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(797/1024),(82642451934601/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(797/1024),(359521317682769/1000000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (5239/1696) (2616131734077679/31250000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(5239/1696),(2616131734077679/31250000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (53/64) (55060719888923/125000000000000) (387068528967181/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(53/64),(55060719888923/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(53/64),(387068528967181/1000000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (3513/608) (18129354643985439961/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(3513/608),(18129354643985439961/1000000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (1603/2048) (207806228508713/500000000000000) (361915145225651/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(1603/2048),(207806228508713/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1603/2048),(361915145225651/1000000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (10539/3392) (86782038742324173/1000000000000000) (fun _ h ht => soundTailReplay3200 h ht ⟨(10539/3392),(86782038742324173/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (853/1024) (6924504225547/15625000000000) (97455054487553/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(853/1024),(6924504225547/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(853/1024),(97455054487553/250000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (5239/2088) (524947449675109/20000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(5239/2088),(524947449675109/20000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (453/512) (471703081487417/1000000000000000) (209794979540897/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(453/512),(471703081487417/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(453/512),(209794979540897/500000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (169/80) (11874184269355247/1000000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(169/80),(11874184269355247/1000000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (469/512) (244512167901979/500000000000000) (219064777893697/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(469/512),(244512167901979/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(469/512),(219064777893697/500000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (21017/8352) (6658397278676679/250000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(21017/8352),(6658397278676679/250000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (1817/2048) (59131715358117/125000000000000) (421022468647477/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(1817/2048),(59131715358117/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1817/2048),(421022468647477/1000000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (21017/9920) (46957497123769/3906250000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(21017/9920),(46957497123769/3906250000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (1881/2048) (122595156275139/250000000000000) (219798475236807/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(1881/2048),(122595156275139/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1881/2048),(219798475236807/500000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (5239/2872) (3335251753092497/500000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(5239/2872),(3335251753092497/500000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (243/256) (507509171601659/1000000000000000) (458332431126503/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(243/256),(507509171601659/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(243/256),(458332431126503/1000000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (5239/3264) (1075992898662593/250000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(5239/3264),(1075992898662593/250000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (2017/2048) (131862681972637/250000000000000) (96128003251997/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(2017/2048),(131862681972637/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2017/2048),(96128003251997/200000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (21017/11488) (6741720250619973/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(21017/11488),(6741720250619973/1000000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (1949/2048) (101774350787491/200000000000000) (28739962491803/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(1949/2048),(101774350787491/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1949/2048),(28739962491803/62500000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (21017/13056) (1086094489580391/250000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(21017/13056),(1086094489580391/250000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (2023/2048) (529094409580941/1000000000000000) (15078232681323/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(2023/2048),(529094409580941/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2023/2048),(15078232681323/31250000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (1171/464) (105568315333581/3906250000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(1171/464),(105568315333581/3906250000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (911/1024) (474404796082933/1000000000000000) (42245762455789/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(911/1024),(474404796082933/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(911/1024),(42245762455789/100000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (10539/4960) (3042468119782317/250000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(10539/4960),(3042468119782317/250000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (943/1024) (491737366752403/1000000000000000) (220533582484943/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(943/1024),(491737366752403/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(943/1024),(220533582484943/500000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (21139/8352) (856973591811223/31250000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(21139/8352),(856973591811223/31250000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (1827/2048) (118939075680341/250000000000000) (423895439977887/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(1827/2048),(118939075680341/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1827/2048),(423895439977887/1000000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (21139/9920) (98563731319553/8000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(21139/9920),(98563731319553/8000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (1891/2048) (98618912477883/200000000000000) (442540213294303/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(1891/2048),(98618912477883/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1891/2048),(442540213294303/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (10539/5744) (6813697331164979/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(10539/5744),(6813697331164979/1000000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (1955/2048) (510507479723943/1000000000000000) (28853234099723/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(1955/2048),(510507479723943/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1955/2048),(28853234099723/62500000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (3513/2176) (2192581831651633/500000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(3513/2176),(2192581831651633/500000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (2029/2048) (66342351461/125000000000) (484371550780929/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(2029/2048),(66342351461/125000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2029/2048),(484371550780929/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (21139/11488) (6886442865447501/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(21139/11488),(6886442865447501/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (245/256) (255935554505903/500000000000000) (9263307413713/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(245/256),(255935554505903/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(245/256),(9263307413713/20000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (21139/13056) (885266454182299/200000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(21139/13056),(885266454182299/200000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (1017/1024) (26605484964059/50000000000000) (242965948323539/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1296 ⟨(1017/1024),(26605484964059/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1017/1024),(242965948323539/500000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (2589/1828) (1475244018861891/500000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(2589/1828),(1475244018861891/500000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (2073/2048) (542820062704611/1000000000000000) (498216537461767/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(2073/2048),(542820062704611/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2073/2048),(498216537461767/1000000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (2589/2024) (2242669841631583/1000000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(2589/2024),(2242669841631583/1000000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (2157/2048) (282998358316409/500000000000000) (4203134950217/8000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1416 ⟨(2157/2048),(282998358316409/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2157/2048),(4203134950217/8000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (20773/14624) (2975205296819609/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(20773/14624),(2975205296819609/1000000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (2079/2048) (272235293522473/500000000000000) (31257794421691/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(2079/2048),(272235293522473/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2079/2048),(31257794421691/62500000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (20773/16192) (225963124646757/100000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(20773/16192),(225963124646757/100000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (541/512) (283967488169553/500000000000000) (527702581137807/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1428 ⟨(541/512),(283967488169553/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(541/512),(527702581137807/1000000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (863/740) (178925456125167/100000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(863/740),(178925456125167/100000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (2249/2048) (591558813453023/1000000000000000) (556361570579971/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1512 ⟨(2249/2048),(591558813453023/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2249/2048),(556361570579971/1000000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (2589/2416) (1480794214091759/1000000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(2589/2416),(1480794214091759/1000000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (587/512) (619287333203707/1000000000000000) (591233139435057/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1608 ⟨(587/512),(619287333203707/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(587/512),(591233139435057/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (20773/17760) (1801587924443301/1000000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(20773/17760),(1801587924443301/1000000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (2255/2048) (593232648802339/1000000000000000) (111685575922109/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1512 ⟨(2255/2048),(593232648802339/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2255/2048),(111685575922109/200000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (20773/19328) (1490170676042507/1000000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(20773/19328),(1490170676042507/1000000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (1177/1024) (31048778154039/50000000000000) (593401591382131/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1608 ⟨(1177/1024),(31048778154039/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(1177/1024),(593401591382131/1000000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (10417/7312) (375016202618313/125000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(10417/7312),(375016202618313/125000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (2085/2048) (273060930231861/500000000000000) (100407565583291/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1344 ⟨(2085/2048),(273060930231861/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2085/2048),(100407565583291/200000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (947/736) (2276720931110361/1000000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(947/736),(2276720931110361/1000000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (1085/1024) (569597202092067/1000000000000000) (5296890217263/10000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1428 ⟨(1085/1024),(569597202092067/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(1085/1024),(5296890217263/10000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (20895/14624) (302526274475987/100000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(20895/14624),(302526274475987/100000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (2091/2048) (1069870871257/1953125000000) (503955918688109/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1344 ⟨(2091/2048),(1069870871257/1953125000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2091/2048),(503955918688109/1000000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (20895/16192) (1146969932872721/500000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(20895/16192),(1146969932872721/500000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (17/16) (571260225414459/1000000000000000) (531680878229193/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1440 ⟨(17/16),(571260225414459/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(17/16),(531680878229193/1000000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.tail (10417/8880) (226750787715569/125000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(10417/8880),(226750787715569/125000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (2261/2048) (594907329333471/1000000000000000) (140125022544709/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1524 ⟨(2261/2048),(594907329333471/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(2261/2048),(140125022544709/250000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.tail (10417/9664) (749803255106243/500000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(10417/9664),(749803255106243/500000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (2361/2048) (311473153543217/500000000000000) (595939707154991/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1620 ⟨(2361/2048),(311473153543217/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2361/2048),(595939707154991/1000000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.tail (1393/1184) (228313784887379/125000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(1393/1184),(228313784887379/125000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (567/512) (596862196106893/1000000000000000) (140731294045687/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1524 ⟨(567/512),(596862196106893/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(567/512),(140731294045687/250000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.tail (20895/19328) (1509102092549513/1000000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(20895/19328),(1509102092549513/1000000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (2367/2048) (624636499695267/1000000000000000) (598122357049203/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1620 ⟨(2367/2048),(624636499695267/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2367/2048),(598122357049203/1000000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.tail (2589/2612) (1260811584660769/1000000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(2589/2612),(1260811584660769/1000000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (307/256) (649816774742193/1000000000000000) (15782453085659/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1716 ⟨(307/256),(649816774742193/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(307/256),(15782453085659/25000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.tail (863/936) (1097882965349437/1000000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(863/936),(1097882965349437/1000000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.lens (2573/2048) (683245109519929/1000000000000000) (84670867213529/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1836 ⟨(2573/2048),(683245109519929/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2573/2048),(84670867213529/125000000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.tail (20773/20896) (317048571412499/250000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(20773/20896),(317048571412499/250000000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.lens (1231/1024) (651521843786889/1000000000000000) (633590525190441/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1716 ⟨(1231/1024),(651521843786889/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(1231/1024),(633590525190441/1000000000000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.tail (20773/22464) (13798271138009/12500000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(20773/22464),(13798271138009/12500000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.lens (645/512) (137051482508627/200000000000000) (340109214576027/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1836 ⟨(645/512),(137051482508627/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(645/512),(340109214576027/500000000000000)⟩ (by decide +kernel))
private def w120 := EndpointWitness.lens (3173/2048) (861685378797351/1000000000000000) (973104030016397/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2424 ⟨(3173/2048),(861685378797351/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3173/2048),(973104030016397/1000000000000000)⟩ (by decide +kernel))
private def w121 := EndpointWitness.lens (1351/1024) (720564935593221/1000000000000000) (365900258943747/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1956 ⟨(1351/1024),(720564935593221/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(1351/1024),(365900258943747/500000000000000)⟩ (by decide +kernel))
private def w122 := EndpointWitness.lens (375/256) (808876378920271/1000000000000000) (875391038860689/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2256 ⟨(375/256),(808876378920271/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(375/256),(875391038860689/1000000000000000)⟩ (by decide +kernel))
private def w123 := EndpointWitness.lens (711/512) (190564518226949/250000000000000) (99599642456443/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2100 ⟨(711/512),(190564518226949/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(711/512),(99599642456443/125000000000000)⟩ (by decide +kernel))
private def w124 := EndpointWitness.lens (3181/2048) (864157929134547/1000000000000000) (977928797481781/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2436 ⟨(3181/2048),(864157929134547/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3181/2048),(977928797481781/1000000000000000)⟩ (by decide +kernel))
private def w125 := EndpointWitness.lens (2709/2048) (722604733786769/1000000000000000) (367436852102799/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1968 ⟨(2709/2048),(722604733786769/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2709/2048),(367436852102799/500000000000000)⟩ (by decide +kernel))
private def w126 := EndpointWitness.lens (47/32) (811291690048199/1000000000000000) (439824539747579/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2268 ⟨(47/32),(811291690048199/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(47/32),(439824539747579/500000000000000)⟩ (by decide +kernel))
private def w127 := EndpointWitness.lens (2851/2048) (764331028465293/1000000000000000) (800153447688937/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2112 ⟨(2851/2048),(764331028465293/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2851/2048),(800153447688937/1000000000000000)⟩ (by decide +kernel))
private def w128 := EndpointWitness.tail (10417/10448) (637810108077343/500000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(10417/10448),(637810108077343/500000000000000)⟩ (by decide +kernel))
private def w129 := EndpointWitness.lens (2469/2048) (653512319569939/1000000000000000) (636274226416399/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1728 ⟨(2469/2048),(653512319569939/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2469/2048),(636274226416399/1000000000000000)⟩ (by decide +kernel))
private def w130 := EndpointWitness.tail (10417/11232) (221974594998739/200000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(10417/11232),(221974594998739/200000000000000)⟩ (by decide +kernel))
private def w131 := EndpointWitness.lens (2587/2048) (343635573638913/500000000000000) (683081177860117/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1848 ⟨(2587/2048),(343635573638913/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2587/2048),(683081177860117/1000000000000000)⟩ (by decide +kernel))
private def w132 := EndpointWitness.tail (20895/20896) (160386203663239/125000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(20895/20896),(160386203663239/125000000000000)⟩ (by decide +kernel))
private def w133 := EndpointWitness.lens (619/512) (655504124356241/1000000000000000) (319483969936103/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1740 ⟨(619/512),(655504124356241/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(619/512),(319483969936103/500000000000000)⟩ (by decide +kernel))
private def w134 := EndpointWitness.tail (6965/7488) (139489624313803/125000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(6965/7488),(139489624313803/125000000000000)⟩ (by decide +kernel))
private def w135 := EndpointWitness.lens (1297/1024) (344643160229867/500000000000000) (85744408530007/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1848 ⟨(1297/1024),(344643160229867/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(1297/1024),(85744408530007/125000000000000)⟩ (by decide +kernel))
private def w136 := EndpointWitness.lens (3189/2048) (433316648700057/500000000000000) (98278275399613/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2436 ⟨(3189/2048),(433316648700057/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3189/2048),(98278275399613/100000000000000)⟩ (by decide +kernel))
private def w137 := EndpointWitness.lens (2717/2048) (724937843845781/1000000000000000) (738401767921059/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1980 ⟨(2717/2048),(724937843845781/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2717/2048),(738401767921059/1000000000000000)⟩ (by decide +kernel))
private def w138 := EndpointWitness.lens (377/256) (813709499456607/1000000000000000) (883930830646119/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2268 ⟨(377/256),(813709499456607/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(377/256),(883930830646119/1000000000000000)⟩ (by decide +kernel))
private def w139 := EndpointWitness.lens (2859/2048) (766702225025179/1000000000000000) (20100194719663/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2112 ⟨(2859/2048),(766702225025179/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2859/2048),(20100194719663/25000000000000)⟩ (by decide +kernel))
private def w140 := EndpointWitness.lens (1599/1024) (869421474848781/1000000000000000) (494139352610139/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2448 ⟨(1599/1024),(869421474848781/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(1599/1024),(494139352610139/500000000000000)⟩ (by decide +kernel))
private def w141 := EndpointWitness.lens (681/512) (726980996529063/1000000000000000) (370751402465681/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1980 ⟨(681/512),(726980996529063/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(681/512),(370751402465681/500000000000000)⟩ (by decide +kernel))
private def w142 := EndpointWitness.lens (189/128) (408064910473511/500000000000000) (888236516273441/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2280 ⟨(189/128),(408064910473511/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(189/128),(888236516273441/1000000000000000)⟩ (by decide +kernel))
private def w143 := EndpointWitness.lens (2867/2048) (769075678084783/1000000000000000) (807882100071681/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2124 ⟨(2867/2048),(769075678084783/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2867/2048),(807882100071681/1000000000000000)⟩ (by decide +kernel))
private def w144 := EndpointWitness.tail (5239/3656) (3050606417446941/1000000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(5239/3656),(3050606417446941/1000000000000000)⟩ (by decide +kernel))
private def w145 := EndpointWitness.lens (131/128) (549151150958103/1000000000000000) (505558148516161/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1356 ⟨(131/128),(549151150958103/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(131/128),(505558148516161/1000000000000000)⟩ (by decide +kernel))
private def w146 := EndpointWitness.tail (5239/4048) (1155644513947929/500000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(5239/4048),(1155644513947929/500000000000000)⟩ (by decide +kernel))
private def w147 := EndpointWitness.lens (1091/1024) (572924049591257/1000000000000000) (533678183443163/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1440 ⟨(1091/1024),(572924049591257/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(1091/1024),(533678183443163/1000000000000000)⟩ (by decide +kernel))
private def w148 := EndpointWitness.tail (21017/14624) (3076162402848451/1000000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(21017/14624),(3076162402848451/1000000000000000)⟩ (by decide +kernel))
private def w149 := EndpointWitness.lens (1051/1024) (110160912751507/200000000000000) (507485435378141/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1356 ⟨(1051/1024),(110160912751507/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1051/1024),(507485435378141/1000000000000000)⟩ (by decide +kernel))
private def w150 := EndpointWitness.tail (21017/16192) (1164384701238849/500000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(21017/16192),(1164384701238849/500000000000000)⟩ (by decide +kernel))
private def w151 := EndpointWitness.lens (547/512) (574588677918679/1000000000000000) (33480060648891/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1452 ⟨(547/512),(574588677918679/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(547/512),(33480060648891/62500000000000)⟩ (by decide +kernel))
private def w152 := EndpointWitness.tail (5239/4440) (57471888956553/31250000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(5239/4440),(57471888956553/31250000000000)⟩ (by decide +kernel))
private def w153 := EndpointWitness.lens (1137/1024) (598538719720131/1000000000000000) (141252574361309/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1536 ⟨(1137/1024),(598538719720131/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1137/1024),(141252574361309/250000000000000)⟩ (by decide +kernel))
private def w154 := EndpointWitness.tail (5239/4832) (189832225172741/125000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(5239/4832),(189832225172741/125000000000000)⟩ (by decide +kernel))
private def w155 := EndpointWitness.lens (1187/1024) (78326192951311/125000000000000) (300338574118607/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1632 ⟨(1187/1024),(78326192951311/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(1187/1024),(300338574118607/500000000000000)⟩ (by decide +kernel))
private def w156 := EndpointWitness.tail (21017/17760) (185177739836667/100000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(21017/17760),(185177739836667/100000000000000)⟩ (by decide +kernel))
private def w157 := EndpointWitness.lens (285/256) (300108049742597/500000000000000) (567101435277203/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1536 ⟨(285/256),(300108049742597/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(285/256),(567101435277203/1000000000000000)⟩ (by decide +kernel))
private def w158 := EndpointWitness.tail (21017/19328) (1528274017433663/1000000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(21017/19328),(1528274017433663/1000000000000000)⟩ (by decide +kernel))
private def w159 := EndpointWitness.lens (595/512) (62830171622351/100000000000000) (75359273414893/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1644 ⟨(595/512),(62830171622351/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(595/512),(75359273414893/125000000000000)⟩ (by decide +kernel))
private def w160 := EndpointWitness.tail (10539/7312) (775483119895371/250000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(10539/7312),(775483119895371/250000000000000)⟩ (by decide +kernel))
private def w161 := EndpointWitness.lens (527/512) (552458737661393/1000000000000000) (254708890543137/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1368 ⟨(527/512),(552458737661393/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(527/512),(254708890543137/500000000000000)⟩ (by decide +kernel))
private def w162 := EndpointWitness.tail (10539/8096) (2346381981856013/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(10539/8096),(2346381981856013/1000000000000000)⟩ (by decide +kernel))
private def w163 := EndpointWitness.lens (1097/1024) (288127056852127/500000000000000) (268844636139883/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1452 ⟨(1097/1024),(288127056852127/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(1097/1024),(268844636139883/500000000000000)⟩ (by decide +kernel))
private def w164 := EndpointWitness.tail (21139/14624) (390989805145399/125000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(21139/14624),(390989805145399/125000000000000)⟩ (by decide +kernel))
private def w165 := EndpointWitness.lens (1057/1024) (277056837915969/500000000000000) (102271043219927/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1368 ⟨(1057/1024),(277056837915969/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(1057/1024),(102271043219927/200000000000000)⟩ (by decide +kernel))
private def w166 := EndpointWitness.tail (21139/16192) (295515970737643/125000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(21139/16192),(295515970737643/125000000000000)⟩ (by decide +kernel))
private def w167 := EndpointWitness.lens (275/256) (144480090066723/250000000000000) (67462890323767/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1464 ⟨(275/256),(144480090066723/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(275/256),(67462890323767/125000000000000)⟩ (by decide +kernel))
private def w168 := EndpointWitness.tail (3513/2960) (233067716571911/125000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(3513/2960),(233067716571911/125000000000000)⟩ (by decide +kernel))
private def w169 := EndpointWitness.lens (1143/1024) (300947169446043/500000000000000) (113839725304619/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1548 ⟨(1143/1024),(300947169446043/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(1143/1024),(113839725304619/200000000000000)⟩ (by decide +kernel))
private def w170 := EndpointWitness.tail (10539/9664) (384487780959853/250000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(10539/9664),(384487780959853/250000000000000)⟩ (by decide +kernel))
private def w171 := EndpointWitness.lens (2387/2048) (315138540140389/500000000000000) (605445878742381/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1644 ⟨(2387/2048),(315138540140389/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2387/2048),(605445878742381/1000000000000000)⟩ (by decide +kernel))
private def w172 := EndpointWitness.tail (21139/17760) (1877394051564331/1000000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(21139/17760),(1877394051564331/1000000000000000)⟩ (by decide +kernel))
private def w173 := EndpointWitness.lens (573/512) (301786720721663/500000000000000) (285650954140043/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1548 ⟨(573/512),(301786720721663/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2241 ⟨(573/512),(285650954140043/500000000000000)⟩ (by decide +kernel))
private def w174 := EndpointWitness.tail (21139/19328) (15476895061599/10000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(21139/19328),(15476895061599/10000000000000)⟩ (by decide +kernel))
private def w175 := EndpointWitness.lens (2393/2048) (631971250310277/1000000000000000) (607657501191177/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1656 ⟨(2393/2048),(631971250310277/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(2393/2048),(607657501191177/1000000000000000)⟩ (by decide +kernel))
private def w176 := EndpointWitness.tail (5239/5224) (322650694929239/250000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(5239/5224),(322650694929239/250000000000000)⟩ (by decide +kernel))
private def w177 := EndpointWitness.lens (2483/2048) (657497264403833/1000000000000000) (641671739169889/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1740 ⟨(2483/2048),(657497264403833/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2483/2048),(641671739169889/1000000000000000)⟩ (by decide +kernel))
private def w178 := EndpointWitness.tail (403/432) (560996963929251/500000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(403/432),(560996963929251/500000000000000)⟩ (by decide +kernel))
private def w179 := EndpointWitness.lens (2601/2048) (691302938856679/1000000000000000) (688840785444771/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1860 ⟨(2601/2048),(691302938856679/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2601/2048),(688840785444771/1000000000000000)⟩ (by decide +kernel))
private def w180 := EndpointWitness.tail (21017/20896) (649079961745997/500000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(21017/20896),(649079961745997/500000000000000)⟩ (by decide +kernel))
private def w181 := EndpointWitness.lens (2489/2048) (82400842210301/125000000000000) (64399736518967/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1752 ⟨(2489/2048),(82400842210301/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2489/2048),(64399736518967/100000000000000)⟩ (by decide +kernel))
private def w182 := EndpointWitness.tail (21017/22464) (225620790855263/200000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(21017/22464),(225620790855263/200000000000000)⟩ (by decide +kernel))
private def w183 := EndpointWitness.lens (163/128) (693321009268809/1000000000000000) (43233613461291/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1872 ⟨(163/128),(693321009268809/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(163/128),(43233613461291/62500000000000)⟩ (by decide +kernel))
private def w184 := EndpointWitness.lens (1603/1024) (435951442128769/500000000000000) (198639130559561/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2460 ⟨(1603/1024),(435951442128769/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3201 ⟨(1603/1024),(198639130559561/200000000000000)⟩ (by decide +kernel))
private def w185 := EndpointWitness.lens (2731/2048) (45564107891501/62500000000000) (744616996482379/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1992 ⟨(2731/2048),(45564107891501/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2731/2048),(744616996482379/1000000000000000)⟩ (by decide +kernel))
private def w186 := EndpointWitness.lens (379/256) (818552668410073/1000000000000000) (446283181463199/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2280 ⟨(379/256),(818552668410073/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(379/256),(446283181463199/500000000000000)⟩ (by decide +kernel))
private def w187 := EndpointWitness.lens (1437/1024) (192788577551007/250000000000000) (162257729413857/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2136 ⟨(1437/1024),(192788577551007/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(1437/1024),(162257729413857/200000000000000)⟩ (by decide +kernel))
private def w188 := EndpointWitness.lens (1607/1024) (437193580878769/500000000000000) (499071352347587/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2460 ⟨(1607/1024),(437193580878769/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3201 ⟨(1607/1024),(499071352347587/500000000000000)⟩ (by decide +kernel))
private def w189 := EndpointWitness.lens (2739/2048) (731364500886419/1000000000000000) (149638462086977/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1992 ⟨(2739/2048),(731364500886419/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2739/2048),(149638462086977/200000000000000)⟩ (by decide +kernel))
private def w190 := EndpointWitness.lens (3039/2048) (410337371507771/500000000000000) (448187489218071/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2292 ⟨(3039/2048),(410337371507771/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3039/2048),(448187489218071/500000000000000)⟩ (by decide +kernel))
private def w191 := EndpointWitness.lens (1441/1024) (773532027375983/1000000000000000) (81520089389709/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2136 ⟨(1441/1024),(773532027375983/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1441/1024),(81520089389709/100000000000000)⟩ (by decide +kernel))
private def w192 := EndpointWitness.tail (10539/10448) (1305761318234823/1000000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(10539/10448),(1305761318234823/1000000000000000)⟩ (by decide +kernel))
private def w193 := EndpointWitness.lens (39/32) (66120237420121/100000000000000) (161680023194897/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1752 ⟨(39/32),(66120237420121/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(39/32),(161680023194897/250000000000000)⟩ (by decide +kernel))
private def w194 := EndpointWitness.tail (1171/1248) (1134247253978323/1000000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(1171/1248),(1134247253978323/1000000000000000)⟩ (by decide +kernel))
private def w195 := EndpointWitness.lens (2615/2048) (43458783658053/62500000000000) (347323222357969/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1872 ⟨(2615/2048),(43458783658053/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2615/2048),(347323222357969/500000000000000)⟩ (by decide +kernel))
private def w196 := EndpointWitness.tail (21139/20896) (328351805764411/250000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(21139/20896),(328351805764411/250000000000000)⟩ (by decide +kernel))
private def w197 := EndpointWitness.lens (2503/2048) (663199364019043/1000000000000000) (649453120012913/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1764 ⟨(2503/2048),(663199364019043/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2503/2048),(649453120012913/1000000000000000)⟩ (by decide +kernel))
private def w198 := EndpointWitness.tail (21139/22464) (1140424008160377/1000000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(21139/22464),(1140424008160377/1000000000000000)⟩ (by decide +kernel))
private def w199 := EndpointWitness.lens (1311/1024) (13947230670047/20000000000000) (697566760889123/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1884 ⟨(1311/1024),(13947230670047/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(1311/1024),(697566760889123/1000000000000000)⟩ (by decide +kernel))
private def w200 := EndpointWitness.tail (10539/12016) (4014136011511/4000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(10539/12016),(4014136011511/4000000000000)⟩ (by decide +kernel))
private def w201 := EndpointWitness.lens (1373/1024) (91676579393229/125000000000000) (751335033398443/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2004 ⟨(1373/1024),(91676579393229/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(1373/1024),(751335033398443/1000000000000000)⟩ (by decide +kernel))
private def w202 := EndpointWitness.lens (3047/2048) (823102364430711/1000000000000000) (450375373402147/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2304 ⟨(3047/2048),(823102364430711/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3047/2048),(450375373402147/500000000000000)⟩ (by decide +kernel))
private def w203 := EndpointWitness.lens (2889/2048) (387807204826311/500000000000000) (818640918355429/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2148 ⟨(2889/2048),(387807204826311/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2889/2048),(818640918355429/1000000000000000)⟩ (by decide +kernel))
private def w204 := EndpointWitness.tail (21139/24032) (252160365313597/250000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(21139/24032),(252160365313597/250000000000000)⟩ (by decide +kernel))
private def w205 := EndpointWitness.lens (2753/2048) (73546236999169/100000000000000) (754491233188251/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2016 ⟨(2753/2048),(73546236999169/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2753/2048),(754491233188251/1000000000000000)⟩ (by decide +kernel))
private def w206 := EndpointWitness.lens (3055/2048) (825532552258183/1000000000000000) (181030268457159/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2304 ⟨(3055/2048),(825532552258183/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3009 ⟨(3055/2048),(181030268457159/200000000000000)⟩ (by decide +kernel))
private def w207 := EndpointWitness.lens (2897/2048) (777996434628219/1000000000000000) (164518350597963/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2148 ⟨(2897/2048),(777996434628219/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2897/2048),(164518350597963/200000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitM (.leaf (w4, w5)) (.leaf (w6, w7)))) (.splitT (.splitM (.splitT (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))) (.splitM (.leaf (w12, w13)) (.leaf (w14, w15)))) (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23))))) (.splitM (.splitT (.splitM (.leaf (w24, w25)) (.leaf (w26, w27))) (.splitM (.leaf (w28, w29)) (.leaf (w30, w31)))) (.splitT (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))) (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))))))) (.splitM (.splitT (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitM (.leaf (w44, w45)) (.leaf (w46, w47)))) (.splitT (.splitM (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitM (.leaf (w52, w53)) (.leaf (w54, w55)))) (.splitT (.splitM (.leaf (w56, w57)) (.leaf (w58, w59))) (.splitM (.leaf (w60, w61)) (.leaf (w62, w63))))) (.splitM (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71)))) (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79)))))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87)))) (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95))))) (.splitM (.splitT (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))) (.splitM (.leaf (w100, w101)) (.leaf (w102, w103)))) (.splitT (.splitM (.leaf (w104, w105)) (.leaf (w106, w107))) (.splitM (.leaf (w108, w109)) (.leaf (w110, w111)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w112, w113)) (.leaf (w114, w115))) (.splitM (.leaf (w116, w117)) (.leaf (w118, w119)))) (.splitT (.splitM (.leaf (w120, w121)) (.leaf (w122, w123))) (.splitM (.leaf (w124, w125)) (.leaf (w126, w127))))) (.splitM (.splitT (.splitM (.leaf (w128, w129)) (.leaf (w130, w131))) (.splitM (.leaf (w132, w133)) (.leaf (w134, w135)))) (.splitT (.splitM (.leaf (w136, w137)) (.leaf (w138, w139))) (.splitM (.leaf (w140, w141)) (.leaf (w142, w143))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w144, w145)) (.leaf (w146, w147))) (.splitM (.leaf (w148, w149)) (.leaf (w150, w151)))) (.splitT (.splitM (.leaf (w152, w153)) (.leaf (w154, w155))) (.splitM (.leaf (w156, w157)) (.leaf (w158, w159))))) (.splitM (.splitT (.splitM (.leaf (w160, w161)) (.leaf (w162, w163))) (.splitM (.leaf (w164, w165)) (.leaf (w166, w167)))) (.splitT (.splitM (.leaf (w168, w169)) (.leaf (w170, w171))) (.splitM (.leaf (w172, w173)) (.leaf (w174, w175)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w176, w177)) (.leaf (w178, w179))) (.splitM (.leaf (w180, w181)) (.leaf (w182, w183)))) (.splitT (.splitM (.leaf (w184, w185)) (.leaf (w186, w187))) (.splitM (.leaf (w188, w189)) (.leaf (w190, w191))))) (.splitM (.splitT (.splitM (.leaf (w192, w193)) (.leaf (w194, w195))) (.splitM (.leaf (w196, w197)) (.leaf (w198, w199)))) (.splitT (.splitM (.leaf (w200, w201)) (.leaf (w202, w203))) (.splitM (.leaf (w204, w205)) (.leaf (w206, w207))))))))

private theorem verified_witnesses : tree_Lemma22Part0251.checkWitness ⟨(2589/6400),(53/128),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0251 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0251.AllLeaves (TimeAreaData Y) ⟨(2589/6400),(53/128),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0251 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0251
