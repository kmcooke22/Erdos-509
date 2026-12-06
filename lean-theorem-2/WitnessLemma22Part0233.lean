import WitnessEndpoint
import Lemma22Part0233
import DenseClockReplay1008
import DenseClockReplay1020
import DenseClockReplay1080
import DenseClockReplay1092
import DenseClockReplay1116
import DenseClockReplay1128
import DenseClockReplay1140
import DenseClockReplay1152
import DenseClockReplay1164
import DenseClockReplay1176
import DenseClockReplay1200
import DenseClockReplay1212
import DenseClockReplay1236
import DenseClockReplay1248
import DenseClockReplay1260
import DenseClockReplay1284
import DenseClockReplay1296
import DenseClockReplay1308
import LensAreaReplay1729
import LensAreaReplay1793
import LensAreaReplay1857
import LensAreaReplay1921
import LensAreaReplay1985
import TailReplay0128
import TailReplay0192
import TailReplay0256
import TailReplay0448
import TailReplay0512
import TailReplay0768
import TailReplay0832
import TailReplay1024
import TailReplay1088
import TailReplay1280
import TailReplay1344
import TailReplay1536
import TailReplay1728

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (1081/914) (1849274408062157/1000000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(1081/914),(1849274408062157/1000000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (109/128) (453376424187801/1000000000000000) (200181947794337/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1008 ⟨(109/128),(453376424187801/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(109/128),(200181947794337/500000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (1081/963) (819785114379069/500000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(1081/963),(819785114379069/500000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (227/256) (236391780046343/500000000000000) (105183938861729/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(227/256),(236391780046343/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(227/256),(105183938861729/250000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (47/44) (1470687959272211/1000000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(47/44),(1470687959272211/1000000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (927/1024) (483061995758583/1000000000000000) (215853083237347/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(927/1024),(483061995758583/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(927/1024),(215853083237347/500000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (11551/10272) (1646074124259001/1000000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(11551/10272),(1646074124259001/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (1819/2048) (94718820048577/200000000000000) (52699526589309/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(1819/2048),(94718820048577/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1819/2048),(52699526589309/125000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (34653/32384) (1476238920458517/1000000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(34653/32384),(1476238920458517/1000000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (1857/2048) (48387453333827/100000000000000) (43257892755203/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(1857/2048),(48387453333827/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1857/2048),(43257892755203/100000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (17357/14624) (1864766419586667/1000000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(17357/14624),(1864766419586667/1000000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (875/1024) (454990381372899/1000000000000000) (402041544984707/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1008 ⟨(875/1024),(454990381372899/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(875/1024),(402041544984707/1000000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (17357/15408) (826301909802101/500000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(17357/15408),(826301909802101/500000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (911/1024) (474404796082933/1000000000000000) (42245762455789/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(911/1024),(474404796082933/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(911/1024),(42245762455789/100000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (17357/16192) (740905416589857/500000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(17357/16192),(740905416589857/500000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (465/512) (484687230969297/1000000000000000) (27090792492569/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(465/512),(484687230969297/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(465/512),(27090792492569/62500000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (325/288) (1659159417137327/1000000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(325/288),(1659159417137327/1000000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1825/2048) (95043129590853/200000000000000) (423319993823529/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1080 ⟨(1825/2048),(95043129590853/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1825/2048),(423319993823529/1000000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (34775/32384) (59496151060609/40000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(34775/32384),(59496151060609/40000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (233/256) (485771077380563/1000000000000000) (2173096150203/5000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(233/256),(485771077380563/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(233/256),(2173096150203/5000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (1081/1061) (266502681043077/200000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(1081/1061),(266502681043077/200000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (947/1024) (493909098364057/1000000000000000) (443425408384127/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(947/1024),(493909098364057/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(947/1024),(443425408384127/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (1081/1110) (304470840318709/250000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(1081/1110),(304470840318709/250000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (121/128) (505330023407149/1000000000000000) (227963759213001/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(121/128),(505330023407149/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(121/128),(227963759213001/500000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (34653/33952) (133731014948973/100000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(34653/33952),(133731014948973/100000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (1897/2048) (494723798715139/1000000000000000) (111077907944381/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(1897/2048),(494723798715139/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1897/2048),(111077907944381/250000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (11551/11840) (611036799278037/500000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(11551/11840),(611036799278037/500000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (1939/2048) (253073531229329/500000000000000) (22841423202659/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(1939/2048),(253073531229329/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1939/2048),(22841423202659/50000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (1081/1159) (140201629847651/125000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(1081/1159),(140201629847651/125000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (1979/2048) (32316079969679/62500000000000) (234472544526409/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(1979/2048),(32316079969679/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1979/2048),(234472544526409/500000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (1081/1208) (1039876289622719/1000000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(1081/1208),(1039876289622719/1000000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (253/256) (529368426488141/1000000000000000) (120703617798681/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(253/256),(529368426488141/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(253/256),(120703617798681/250000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (34653/37088) (562654315149641/500000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(34653/37088),(562654315149641/500000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (991/1024) (51787678641829/100000000000000) (234930878428667/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(991/1024),(51787678641829/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(991/1024),(234930878428667/500000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (34653/38656) (32598855259629/31250000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(34653/38656),(32598855259629/31250000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (507/512) (106092938902551/200000000000000) (242029937040757/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(507/512),(106092938902551/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(507/512),(242029937040757/500000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (17357/16976) (1342124160949187/1000000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(17357/16976),(1342124160949187/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (475/512) (19821546551873/40000000000000) (445198886538781/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(475/512),(19821546551873/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(475/512),(445198886538781/1000000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (17357/17760) (1226278252725687/1000000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(17357/17760),(1226278252725687/1000000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (971/1024) (506964271255391/1000000000000000) (228865242465331/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(971/1024),(506964271255391/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(971/1024),(228865242465331/500000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (34775/33952) (269391100350337/200000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(34775/33952),(269391100350337/200000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (119/128) (496625407433137/1000000000000000) (223191751275317/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(119/128),(496625407433137/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(119/128),(223191751275317/500000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (6955/7104) (1230497373386277/1000000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(6955/7104),(1230497373386277/1000000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (1945/2048) (507781650159621/1000000000000000) (458633584264647/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(1945/2048),(507781650159621/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1945/2048),(458633584264647/1000000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (17357/18544) (1129016398384671/1000000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(17357/18544),(1129016398384671/1000000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (993/1024) (16217804205077/31250000000000) (471085726751741/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(993/1024),(16217804205077/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(993/1024),(471085726751741/1000000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (17357/19328) (4185843350173/4000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(17357/19328),(4185843350173/4000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (2031/2048) (265643553169849/500000000000000) (484995296262693/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(2031/2048),(265643553169849/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2031/2048),(484995296262693/1000000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (34775/37088) (45309455326313/40000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(34775/37088),(45309455326313/40000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (1989/2048) (519789650355547/1000000000000000) (472005018134037/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(1989/2048),(519789650355547/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1989/2048),(472005018134037/1000000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (34775/38656) (65610545635807/62500000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(34775/38656),(65610545635807/62500000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (2035/2048) (66547992155211/125000000000000) (15195136225223/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1296 ⟨(2035/2048),(66547992155211/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2035/2048),(15195136225223/31250000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (8709/7312) (1880388213051613/1000000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(8709/7312),(1880388213051613/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (439/512) (228302465217269/500000000000000) (10093068992067/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1020 ⟨(439/512),(228302465217269/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(439/512),(10093068992067/25000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (2903/2568) (333148203921587/200000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(2903/2568),(333148203921587/200000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (457/512) (95205331239761/200000000000000) (84836664673209/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(457/512),(95205331239761/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(457/512),(84836664673209/200000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (8709/8096) (1493017829842953/1000000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(8709/8096),(1493017829842953/1000000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (1867/2048) (48658414981801/100000000000000) (27218456674577/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(1867/2048),(48658414981801/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1867/2048),(27218456674577/62500000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (34897/30816) (6532612227239/3906250000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(34897/30816),(6532612227239/3906250000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (1831/2048) (59604727644871/125000000000000) (212523808024211/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(1831/2048),(59604727644871/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1831/2048),(212523808024211/500000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (34897/32384) (749326536420201/500000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(34897/32384),(749326536420201/500000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (935/1024) (487397383467993/1000000000000000) (87274476935653/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(935/1024),(487397383467993/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(935/1024),(87274476935653/200000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (17479/14624) (189614087568521/100000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(17479/14624),(189614087568521/100000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (881/1024) (28638754626181/62500000000000) (405407561029399/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1020 ⟨(881/1024),(28638754626181/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(881/1024),(405407561029399/1000000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (17479/15408) (67159306095977/40000000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(17479/15408),(67159306095977/40000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (917/1024) (477649143177667/1000000000000000) (42591287474201/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(917/1024),(477649143177667/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(917/1024),(42591287474201/100000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (1589/1472) (1504309585485811/1000000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(1589/1472),(1504309585485811/1000000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (1873/2048) (488210778679981/1000000000000000) (437250466678951/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(1873/2048),(488210778679981/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1873/2048),(437250466678951/1000000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (3891/3424) (105352680641491/62500000000000) (fun _ h ht => soundTailReplay1536 h ht ⟨(3891/3424),(105352680641491/62500000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (1837/2048) (478460622598307/1000000000000000) (426779102326557/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(1837/2048),(478460622598307/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1837/2048),(426779102326557/1000000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (35019/32384) (377496862014823/250000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(35019/32384),(377496862014823/250000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (469/512) (244512167901979/500000000000000) (219064777893697/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(469/512),(244512167901979/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(469/512),(219064777893697/500000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (8709/8488) (270360846855781/200000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(8709/8488),(270360846855781/200000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (1907/2048) (49744065826651/100000000000000) (89454635161051/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(1907/2048),(49744065826651/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1907/2048),(89454635161051/200000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (2903/2960) (1234731010311107/1000000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(2903/2960),(1234731010311107/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (1949/2048) (101774350787491/200000000000000) (28739962491803/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(1949/2048),(101774350787491/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1949/2048),(28739962491803/62500000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (34897/33952) (21197975330267/15625000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(34897/33952),(21197975330267/15625000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (955/1024) (31141004688429/62500000000000) (224081945354303/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(955/1024),(31141004688429/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(955/1024),(224081945354303/500000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (34897/35520) (123897921344469/100000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(34897/35520),(123897921344469/100000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (61/64) (10193790623423/20000000000000) (115186257031219/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(61/64),(10193790623423/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(61/64),(115186257031219/250000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (8709/9272) (227293724974277/200000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(8709/9272),(227293724974277/200000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (249/256) (260304871002607/500000000000000) (472925439505999/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(249/256),(260304871002607/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(249/256),(472925439505999/1000000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (8709/9664) (526543539572881/500000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(8709/9664),(526543539572881/500000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (1019/1024) (266603386130263/500000000000000) (121795634003719/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1296 ⟨(1019/1024),(266603386130263/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1019/1024),(121795634003719/250000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (34897/37088) (1140213163910621/1000000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(34897/37088),(1140213163910621/1000000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (499/512) (4173627773883/8000000000000) (237077215798869/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(499/512),(4173627773883/8000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(499/512),(237077215798869/500000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (34897/38656) (528207958757299/500000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(34897/38656),(528207958757299/500000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (1021/1024) (133576042199889/250000000000000) (244217642310857/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1296 ⟨(1021/1024),(133576042199889/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1021/1024),(244217642310857/500000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (17479/16976) (340388531289461/250000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(17479/16976),(340388531289461/250000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (1913/2048) (124767914508667/250000000000000) (449055650365071/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(1913/2048),(124767914508667/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1913/2048),(449055650365071/1000000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (17479/17760) (621621016451689/500000000000000) (fun _ h ht => soundTailReplay0768 h ht ⟨(17479/17760),(621621016451689/500000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (1955/2048) (510507479723943/1000000000000000) (28853234099723/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(1955/2048),(510507479723943/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1955/2048),(28853234099723/62500000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (35019/33952) (1366455409398963/1000000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(35019/33952),(1366455409398963/1000000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (479/512) (31242962980183/62500000000000) (44994845788839/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(479/512),(31242962980183/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(479/512),(44994845788839/100000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (11673/11840) (623759759487977/500000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(11673/11840),(623759759487977/500000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (1959/2048) (127899586230279/250000000000000) (462862402173823/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(1959/2048),(127899586230279/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1959/2048),(462862402173823/1000000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (17479/18544) (1143970040793867/1000000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(17479/18544),(1143970040793867/1000000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (1999/2048) (52252397516371/100000000000000) (237538751376837/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(1999/2048),(52252397516371/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1999/2048),(237538751376837/500000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (17479/19328) (529877639218351/500000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(17479/19328),(529877639218351/500000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (2045/2048) (2090341519859/3906250000000) (489376235330207/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨(2045/2048),(2090341519859/3906250000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2045/2048),(489376235330207/1000000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (35019/37088) (1147739296172961/1000000000000000) (fun _ h ht => soundTailReplay0512 h ht ⟨(35019/37088),(1147739296172961/1000000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (1001/1024) (523344655690009/1000000000000000) (95200343037729/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(1001/1024),(523344655690009/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1001/1024),(95200343037729/200000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (35019/38656) (212621039034833/200000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(35019/38656),(212621039034833/200000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens 1 (535950872261601/1000000000000000) (98063676157759/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨1,(535950872261601/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨1,(98063676157759/200000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.splitT (.splitM (.leaf (w2, w3)) (.leaf (w4, w5))) (.splitM (.leaf (w6, w7)) (.leaf (w8, w9))))) (.splitM (.leaf (w10, w11)) (.splitT (.splitM (.leaf (w12, w13)) (.leaf (w14, w15))) (.splitM (.leaf (w16, w17)) (.leaf (w18, w19)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w20, w21)) (.leaf (w22, w23))) (.splitM (.leaf (w24, w25)) (.leaf (w26, w27)))) (.splitT (.splitM (.leaf (w28, w29)) (.leaf (w30, w31))) (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))))) (.splitM (.splitT (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))) (.splitM (.leaf (w40, w41)) (.leaf (w42, w43)))) (.splitT (.splitM (.leaf (w44, w45)) (.leaf (w46, w47))) (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))))))) (.splitM (.splitT (.splitM (.leaf (w52, w53)) (.splitT (.splitM (.leaf (w54, w55)) (.leaf (w56, w57))) (.splitM (.leaf (w58, w59)) (.leaf (w60, w61))))) (.splitM (.leaf (w62, w63)) (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79)))) (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87))))) (.splitM (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95)))) (.splitT (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))) (.splitM (.leaf (w100, w101)) (.leaf (w102, w103)))))))

private theorem verified_witnesses : tree_Lemma22Part0233.checkWitness ⟨(1081/3200),(877/2560),(51/200),(151/400)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0233 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0233.AllLeaves (TimeAreaData Y) ⟨(1081/3200),(877/2560),(51/200),(151/400)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0233 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0233
