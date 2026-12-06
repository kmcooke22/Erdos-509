import WitnessEndpoint
import Lemma22Part0236
import DenseClockReplay1032
import DenseClockReplay1044
import DenseClockReplay1104
import DenseClockReplay1116
import DenseClockReplay1176
import DenseClockReplay1188
import DenseClockReplay1200
import DenseClockReplay1224
import DenseClockReplay1236
import DenseClockReplay1248
import DenseClockReplay1260
import DenseClockReplay1272
import DenseClockReplay1284
import DenseClockReplay1308
import DenseClockReplay1320
import DenseClockReplay1332
import LensAreaReplay1729
import LensAreaReplay1793
import LensAreaReplay1857
import LensAreaReplay1921
import LensAreaReplay1985
import LensAreaReplay2049
import TailReplay0256
import TailReplay0320
import TailReplay0576
import TailReplay0640
import TailReplay0832
import TailReplay0896
import TailReplay1088
import TailReplay1152
import TailReplay1344
import TailReplay1408
import TailReplay1728
import TailReplay1792

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (4385/3656) (478006375955941/250000000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(4385/3656),(478006375955941/250000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (221/256) (57479476847437/125000000000000) (203547985246533/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(221/256),(57479476847437/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(221/256),(203547985246533/500000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (4385/4048) (1515686741143961/1000000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(4385/4048),(1515686741143961/1000000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (1841/2048) (59942855075137/125000000000000) (85587116919227/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(1841/2048),(59942855075137/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1841/2048),(85587116919227/200000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (35141/32384) (152140754562709/100000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(35141/32384),(152140754562709/100000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (461/512) (480354688631193/1000000000000000) (13400127630397/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(461/512),(480354688631193/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(461/512),(13400127630397/31250000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (17601/14624) (1928043202987967/1000000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(17601/14624),(1928043202987967/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (1773/2048) (115295680877281/250000000000000) (408505750152739/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(1773/2048),(115295680877281/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1773/2048),(408505750152739/1000000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (17601/16192) (1527149942701251/1000000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(17601/16192),(1527149942701251/1000000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (1847/2048) (120291673802879/250000000000000) (214836781150243/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(1847/2048),(120291673802879/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1847/2048),(214836781150243/500000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (35263/32384) (153291401386547/100000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(35263/32384),(153291401386547/100000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (925/1024) (481978860687633/1000000000000000) (215272010948011/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(925/1024),(481978860687633/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(925/1024),(215272010948011/500000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (4385/4244) (685687168572613/500000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(4385/4244),(685687168572613/500000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (15/16) (250487666849241/500000000000000) (112785125833489/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(15/16),(250487666849241/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(15/16),(112785125833489/250000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (877/888) (62590586106211/50000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(877/888),(62590586106211/50000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (981/1024) (512416694637677/1000000000000000) (463771673797057/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(981/1024),(512416694637677/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(981/1024),(463771673797057/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (35141/33952) (344077742977307/250000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(35141/33952),(344077742977307/250000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1923/2048) (250895736768927/500000000000000) (226017884020883/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(1923/2048),(250895736768927/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1923/2048),(226017884020883/500000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (35141/35520) (628059346491801/500000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(35141/35520),(628059346491801/500000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (1965/2048) (256617608445577/500000000000000) (14521313921977/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(1965/2048),(256617608445577/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1965/2048),(14521313921977/31250000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (4385/4636) (575760485416843/500000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(4385/4636),(575760485416843/500000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (1003/1024) (524439172523423/1000000000000000) (477235779652989/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(1003/1024),(524439172523423/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1003/1024),(477235779652989/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (4385/4832) (533232850547111/500000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(4385/4832),(533232850547111/500000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (513/512) (537049081661207/1000000000000000) (491576439418801/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨(513/512),(537049081661207/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(513/512),(491576439418801/1000000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (35141/37088) (577657552848103/500000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(35141/37088),(577657552848103/500000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (2009/2048) (26263013386627/50000000000000) (478162668350541/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(2009/2048),(26263013386627/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2009/2048),(478162668350541/1000000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (35141/38656) (534918414834791/500000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(35141/38656),(534918414834791/500000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (2055/2048) (268936476540107/500000000000000) (30782586659997/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1308 ⟨(2055/2048),(268936476540107/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2055/2048),(30782586659997/62500000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (17601/16976) (10791135761189/7812500000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(17601/16976),(10791135761189/7812500000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (963/1024) (125651945299899/250000000000000) (45293209106363/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(963/1024),(125651945299899/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(963/1024),(45293209106363/100000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (5867/5920) (157555060295467/125000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(5867/5920),(157555060295467/125000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (123/128) (257026956024057/500000000000000) (116398380143661/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(123/128),(257026956024057/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(123/128),(116398380143661/250000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (35263/33952) (693118808842399/500000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(35263/33952),(693118808842399/500000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (1929/2048) (503424257043059/1000000000000000) (453829475554277/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(1929/2048),(503424257043059/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1929/2048),(453829475554277/1000000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (35263/35520) (632388570624539/500000000000000) (fun _ h ht => soundTailReplay0832 h ht ⟨(35263/35520),(632388570624539/500000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (493/512) (16098305474573/31250000000000) (233405271353741/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(493/512),(16098305474573/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(493/512),(233405271353741/500000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (17601/18544) (289780435453879/250000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(17601/18544),(289780435453879/250000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (503/512) (21043261651501/40000000000000) (239545354867031/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(503/512),(21043261651501/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(503/512),(239545354867031/500000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (17601/19328) (1073218614478761/1000000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(17601/19328),(1073218614478761/1000000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (2059/2048) (269485867431019/500000000000000) (246891596912607/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(2059/2048),(269485867431019/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2059/2048),(246891596912607/500000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (35263/37088) (1162940920381881/1000000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(35263/37088),(1162940920381881/1000000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (63/64) (263588425385221/500000000000000) (480329897268791/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(63/64),(263588425385221/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(63/64),(480329897268791/1000000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (35263/38656) (53830554460321/50000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(35263/38656),(53830554460321/50000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (1031/1024) (539796036614939/1000000000000000) (24736548113561/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(1031/1024),(539796036614939/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(1031/1024),(24736548113561/50000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (8831/7312) (1944195087959837/1000000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(8831/7312),(1944195087959837/1000000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (1779/2048) (115699891502299/250000000000000) (410200830662001/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1032 ⟨(1779/2048),(115699891502299/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1779/2048),(410200830662001/1000000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (8831/8096) (76934992046319/50000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(8831/8096),(76934992046319/50000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (1853/2048) (241395592702809/500000000000000) (215707732942217/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(1853/2048),(241395592702809/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1853/2048),(215707732942217/500000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (35385/32384) (1544507505999387/1000000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(35385/32384),(1544507505999387/1000000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (29/32) (483603669712051/1000000000000000) (432287897199461/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(29/32),(483603669712051/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(29/32),(432287897199461/1000000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (17723/14624) (1960482282860313/1000000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(17723/14624),(1960482282860313/1000000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (1785/2048) (464417013244131/1000000000000000) (51487447597837/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(1785/2048),(464417013244131/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1785/2048),(51487447597837/125000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (17723/16192) (1550337091509833/1000000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(17723/16192),(1550337091509833/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (1859/2048) (15138009811063/31250000000000) (433161318783499/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(1859/2048),(15138009811063/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1859/2048),(433161318783499/1000000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (35507/32384) (311237736038833/200000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(35507/32384),(311237736038833/200000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (931/1024) (485229118479107/1000000000000000) (434035733587631/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(931/1024),(485229118479107/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(931/1024),(434035733587631/1000000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (8831/8488) (695613878434001/500000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(8831/8488),(695613878434001/500000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (1933/2048) (504513153739137/1000000000000000) (455027644852669/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(1933/2048),(504513153739137/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1933/2048),(455027644852669/1000000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (8831/8880) (634564360399749/500000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(8831/8880),(634564360399749/500000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (1975/2048) (128991218803371/250000000000000) (233862302559241/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(1975/2048),(128991218803371/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1975/2048),(233862302559241/500000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (35385/33952) (1396235859413873/1000000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(35385/33952),(1396235859413873/1000000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (121/128) (505330023407149/1000000000000000) (227963759213001/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(121/128),(505330023407149/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(121/128),(227963759213001/500000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (2359/2368) (636747636175443/500000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(2359/2368),(636747636175443/500000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (989/1024) (516784149370113/1000000000000000) (14644993184639/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(989/1024),(516784149370113/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(989/1024),(14644993184639/31250000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (8831/9272) (291693170680321/250000000000000) (fun _ h ht => soundTailReplay0576 h ht ⟨(8831/9272),(291693170680321/250000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (2019/2048) (65999817740961/125000000000000) (48126064166973/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(2019/2048),(65999817740961/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2019/2048),(48126064166973/100000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (8831/9664) (1080014287643697/1000000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(8831/9664),(1080014287643697/1000000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (2065/2048) (540620523439197/1000000000000000) (247839972945387/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1320 ⟨(2065/2048),(540620523439197/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2065/2048),(247839972945387/500000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (35385/37088) (1170617070295871/1000000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(35385/37088),(1170617070295871/1000000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (1011/1024) (264410206342647/500000000000000) (482192550282783/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(1011/1024),(264410206342647/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1011/1024),(482192550282783/1000000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (35385/38656) (33857132615267/31250000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(35385/38656),(33857132615267/31250000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (2069/2048) (135430031940411/250000000000000) (496947153950663/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(2069/2048),(135430031940411/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(2069/2048),(496947153950663/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (17723/16976) (1401261989986417/1000000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(17723/16976),(1401261989986417/1000000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (1939/2048) (253073531229329/500000000000000) (22841423202659/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(1939/2048),(253073531229329/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1939/2048),(22841423202659/50000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (479/480) (1277876847415759/1000000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(479/480),(1277876847415759/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (1981/2048) (517603598025259/1000000000000000) (234778038201811/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(1981/2048),(517603598025259/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1981/2048),(234778038201811/500000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (35507/33952) (703153106741209/500000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(35507/33952),(703153106741209/500000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (971/1024) (506964271255391/1000000000000000) (228865242465331/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1200 ⟨(971/1024),(506964271255391/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(971/1024),(228865242465331/500000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (35507/35520) (641136748841933/500000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(35507/35520),(641136748841933/500000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (1985/2048) (518696468313177/1000000000000000) (117694886704509/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(1985/2048),(518696468313177/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1985/2048),(117694886704509/250000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (17723/18544) (1174474124704403/1000000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(17723/18544),(1174474124704403/1000000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (1013/1024) (529916520393241/1000000000000000) (60429614014439/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(1013/1024),(529916520393241/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1013/1024),(60429614014439/125000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (17723/19328) (543426495673033/500000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(17723/19328),(543426495673033/500000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (259/256) (542545047922933/1000000000000000) (99579797432027/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(259/256),(542545047922933/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(259/256),(99579797432027/200000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (35507/37088) (73646492980169/62500000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(35507/37088),(73646492980169/62500000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (2029/2048) (66342351461/125000000000) (484371550780929/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(2029/2048),(66342351461/125000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2029/2048),(484371550780929/1000000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (35507/38656) (54514428236443/50000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(35507/38656),(54514428236443/50000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (519/512) (27182261571737/50000000000000) (499170007968867/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1332 ⟨(519/512),(27182261571737/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2049 ⟨(519/512),(499170007968867/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.splitT (.leaf (w2, w3)) (.leaf (w4, w5)))) (.splitM (.leaf (w6, w7)) (.splitT (.leaf (w8, w9)) (.leaf (w10, w11))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w12, w13)) (.leaf (w14, w15))) (.splitM (.leaf (w16, w17)) (.leaf (w18, w19)))) (.splitT (.splitM (.leaf (w20, w21)) (.leaf (w22, w23))) (.splitM (.leaf (w24, w25)) (.leaf (w26, w27))))) (.splitM (.splitT (.splitM (.leaf (w28, w29)) (.leaf (w30, w31))) (.splitM (.leaf (w32, w33)) (.leaf (w34, w35)))) (.splitT (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))) (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))))))) (.splitM (.splitT (.splitM (.leaf (w44, w45)) (.splitT (.leaf (w46, w47)) (.leaf (w48, w49)))) (.splitM (.leaf (w50, w51)) (.splitT (.leaf (w52, w53)) (.leaf (w54, w55))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w56, w57)) (.leaf (w58, w59))) (.splitM (.leaf (w60, w61)) (.leaf (w62, w63)))) (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71))))) (.splitM (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79)))) (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87)))))))

private theorem verified_witnesses : tree_Lemma22Part0236.checkWitness ⟨(877/2560),(2223/6400),(51/200),(151/400)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0236 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0236.AllLeaves (TimeAreaData Y) ⟨(877/2560),(2223/6400),(51/200),(151/400)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0236 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0236
