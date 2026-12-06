import WitnessEndpoint
import Lemma22Part0229
import DenseClockReplay0984
import DenseClockReplay0996
import DenseClockReplay1044
import DenseClockReplay1056
import DenseClockReplay1068
import DenseClockReplay1092
import DenseClockReplay1104
import DenseClockReplay1128
import DenseClockReplay1140
import DenseClockReplay1152
import DenseClockReplay1164
import DenseClockReplay1176
import DenseClockReplay1188
import DenseClockReplay1212
import DenseClockReplay1224
import DenseClockReplay1236
import DenseClockReplay1260
import DenseClockReplay1272
import DenseClockReplay1284
import LensAreaReplay1665
import LensAreaReplay1729
import LensAreaReplay1793
import LensAreaReplay1857
import LensAreaReplay1921
import LensAreaReplay1985
import TailReplay0064
import TailReplay0128
import TailReplay0384
import TailReplay0448
import TailReplay0640
import TailReplay0704
import TailReplay0960
import TailReplay1024
import TailReplay1216
import TailReplay1280
import TailReplay1472
import TailReplay1664

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (4263/3656) (111786421960459/62500000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(4263/3656),(111786421960459/62500000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (215/256) (446926461544009/1000000000000000) (196844264141077/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(215/256),(446926461544009/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(215/256),(196844264141077/500000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (1421/1284) (79422785531309/50000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(1421/1284),(79422785531309/50000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (1791/2048) (466035067896039/1000000000000000) (82720404491519/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1044 ⟨(1791/2048),(466035067896039/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1791/2048),(82720404491519/200000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (4263/4048) (285405026623879/200000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(4263/4048),(285405026623879/200000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (1829/2048) (7442141048267/15625000000000) (212235656884837/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(1829/2048),(7442141048267/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1829/2048),(212235656884837/500000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (34165/30816) (1594756843550193/1000000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(34165/30816),(1594756843550193/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (897/1024) (93368864768717/200000000000000) (207227317259739/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(897/1024),(93368864768717/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(897/1024),(207227317259739/500000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (34165/32384) (1432411293437011/1000000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(34165/32384),(1432411293437011/1000000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (229/256) (119277061090993/250000000000000) (26583495508521/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(229/256),(119277061090993/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(229/256),(26583495508521/62500000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (17113/14624) (901783163942873/500000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(17113/14624),(901783163942873/500000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (863/1024) (224269038769643/500000000000000) (395352127544623/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(863/1024),(224269038769643/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(863/1024),(395352127544623/1000000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (17113/15408) (800541485996991/500000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(17113/15408),(800541485996991/500000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (1797/2048) (467653732654597/1000000000000000) (415308177755713/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(1797/2048),(467653732654597/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1797/2048),(415308177755713/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (17113/16192) (718908891632753/500000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(17113/16192),(718908891632753/500000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (1835/2048) (119479904702951/250000000000000) (426201509473189/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(1835/2048),(119479904702951/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1835/2048),(426201509473189/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (11429/10272) (1607434195110509/1000000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(11429/10272),(1607434195110509/1000000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (225/256) (234231647333237/500000000000000) (416162654944821/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(225/256),(234231647333237/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(225/256),(416162654944821/1000000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (3117/2944) (1443244679336537/1000000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(3117/2944),(1443244679336537/1000000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (919/1024) (95746230155231/200000000000000) (427068060662789/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(919/1024),(95746230155231/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(919/1024),(427068060662789/1000000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (4263/4244) (2071605894303/1600000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(4263/4244),(2071605894303/1600000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (467/512) (243427604885793/500000000000000) (43578755470417/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(467/512),(243427604885793/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(467/512),(43578755470417/100000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (1421/1480) (1184874574551161/1000000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(1421/1480),(1184874574551161/1000000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (1909/2048) (31124015685943/62500000000000) (223933434905319/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1164 ⟨(1909/2048),(31124015685943/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1909/2048),(223933434905319/500000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (34165/33952) (1299414501831199/1000000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(34165/33952),(1299414501831199/1000000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (117/128) (121984907242431/250000000000000) (436957660925801/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(117/128),(121984907242431/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(117/128),(436957660925801/1000000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (6833/7104) (1188951242131773/1000000000000000) (fun _ h ht => soundTailReplay0640 h ht ⟨(6833/7104),(1188951242131773/1000000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (1913/2048) (124767914508667/250000000000000) (449055650365071/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(1913/2048),(124767914508667/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1913/2048),(449055650365071/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (4263/4636) (546240945943533/500000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(4263/4636),(546240945943533/500000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (61/64) (10193790623423/20000000000000) (115186257031219/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(61/64),(10193790623423/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(61/64),(115186257031219/250000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (4263/4832) (1013949812553771/1000000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(4263/4832),(1013949812553771/1000000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (1997/2048) (130494238305911/250000000000000) (94892399076861/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(1997/2048),(130494238305911/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1997/2048),(94892399076861/200000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (34165/37088) (1096081499482297/1000000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(34165/37088),(1096081499482297/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (489/512) (127695041843867/250000000000000) (461954227361413/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(489/512),(127695041843867/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(489/512),(461954227361413/1000000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (34165/38656) (1017154936903831/1000000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(34165/38656),(1017154936903831/1000000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (2001/2048) (523071075813969/1000000000000000) (3716355604359/7812500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(2001/2048),(523071075813969/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2001/2048),(3716355604359/7812500000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (17113/16976) (163011512200521/125000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(17113/16976),(163011512200521/125000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (1875/2048) (12218828302103/25000000000000) (218918206999327/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(1875/2048),(12218828302103/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1875/2048),(218918206999327/500000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (17113/17760) (596520967926993/500000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(17113/17760),(596520967926993/500000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (479/512) (31242962980183/62500000000000) (44994845788839/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(479/512),(31242962980183/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(479/512),(44994845788839/100000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (34287/33952) (52351461266193/40000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(34287/33952),(52351461266193/40000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (939/1024) (97913359468823/200000000000000) (219358088089471/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(939/1024),(97913359468823/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(939/1024),(219358088089471/500000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (11429/11840) (1197146703976003/1000000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(11429/11840),(1197146703976003/1000000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (1919/2048) (500703324317187/1000000000000000) (450842316401697/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(1919/2048),(500703324317187/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1919/2048),(450842316401697/1000000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (17113/18544) (549846483694191/500000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(17113/18544),(549846483694191/500000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (1959/2048) (127899586230279/250000000000000) (462862402173823/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1212 ⟨(1959/2048),(127899586230279/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1959/2048),(462862402173823/1000000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (17113/19328) (1020370192743607/1000000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(17113/19328),(1020370192743607/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (501/512) (104778374922629/200000000000000) (95323698507843/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(501/512),(104778374922629/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(501/512),(95323698507843/200000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (34287/37088) (1103316334683739/1000000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(34287/37088),(1103316334683739/1000000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (981/1024) (512416694637677/1000000000000000) (463771673797057/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(981/1024),(512416694637677/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(981/1024),(463771673797057/1000000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (34287/38656) (102359561209903/100000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(34287/38656),(102359561209903/100000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (2007/2048) (524712851133419/1000000000000000) (238772307344091/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(2007/2048),(524712851133419/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2007/2048),(238772307344091/500000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (8587/7312) (227334428376079/125000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(8587/7312),(227334428376079/125000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (433/512) (450150274898999/1000000000000000) (397019207916329/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0996 ⟨(433/512),(450150274898999/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(433/512),(397019207916329/1000000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (8587/7704) (1613810612446063/1000000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(8587/7704),(1613810612446063/1000000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (1803/2048) (58659126277137/125000000000000) (3257953663073/7812500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(1803/2048),(58659126277137/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1803/2048),(3257953663073/7812500000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (8587/8096) (1448692058671379/1000000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(8587/8096),(1448692058671379/1000000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (921/1024) (119953359753937/250000000000000) (428224975906759/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(921/1024),(119953359753937/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(921/1024),(428224975906759/1000000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (34409/30816) (810106161970907/500000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(34409/30816),(810106161970907/500000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (1807/2048) (47035287037419/100000000000000) (418160082759567/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(1807/2048),(47035287037419/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1807/2048),(418160082759567/1000000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (34409/32384) (727079999291007/500000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(34409/32384),(727079999291007/500000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (1845/2048) (240312669928777/500000000000000) (85818760268707/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(1845/2048),(240312669928777/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1845/2048),(85818760268707/200000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (17235/14624) (458477775070571/250000000000000) (fun _ h ht => soundTailReplay1664 h ht ⟨(17235/14624),(458477775070571/250000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (869/1024) (112940764060093/250000000000000) (79737958053639/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0996 ⟨(869/1024),(112940764060093/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(869/1024),(79737958053639/200000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (1915/1712) (1626639429935381/1000000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(1915/1712),(1626639429935381/1000000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (905/1024) (58895368187319/125000000000000) (419017693295233/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(905/1024),(58895368187319/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(905/1024),(419017693295233/1000000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (17235/16192) (1459648576672231/1000000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(17235/16192),(1459648576672231/1000000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (231/256) (6017967492059/12500000000000) (13436362696961/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(231/256),(6017967492059/12500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(231/256),(13436362696961/31250000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (34531/30816) (1633092031162409/1000000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(34531/30816),(1633092031162409/1000000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (1813/2048) (235986587645697/500000000000000) (209938124958563/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(1813/2048),(235986587645697/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1813/2048),(209938124958563/500000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (34531/32384) (1465157870838727/1000000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(34531/32384),(1465157870838727/1000000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (1851/2048) (241124808941491/500000000000000) (3365893700811/7812500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(1851/2048),(241124808941491/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1851/2048),(3365893700811/7812500000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (8587/8488) (131349786459713/100000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(8587/8488),(131349786459713/100000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (1881/2048) (122595156275139/250000000000000) (219798475236807/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(1881/2048),(122595156275139/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1881/2048),(219798475236807/500000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (8587/8880) (1201265594922063/1000000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(8587/8880),(1201265594922063/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (1923/2048) (250895736768927/500000000000000) (226017884020883/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1176 ⟨(1923/2048),(250895736768927/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1923/2048),(226017884020883/500000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (34409/33952) (659113078631619/500000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(34409/33952),(659113078631619/500000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (471/512) (49119461570481/100000000000000) (440478739898573/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1140 ⟨(471/512),(49119461570481/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(471/512),(440478739898573/1000000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (34409/35520) (1205398657283013/1000000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(34409/35520),(1205398657283013/1000000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (963/1024) (125651945299899/250000000000000) (45293209106363/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(963/1024),(125651945299899/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(963/1024),(45293209106363/100000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (8587/9272) (1106951640575547/1000000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(8587/9272),(1106951640575547/1000000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (983/1024) (513508096047191/1000000000000000) (58123218471069/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(983/1024),(513508096047191/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(983/1024),(58123218471069/125000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (8587/9664) (1026831227097261/1000000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(8587/9664),(1026831227097261/1000000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (2011/2048) (1643149261239/3125000000000) (239390617158777/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(2011/2048),(1643149261239/3125000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2011/2048),(239390617158777/500000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (1811/1952) (1110598924400167/1000000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(1811/1952),(1110598924400167/1000000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (1969/2048) (257163424460101/500000000000000) (116474397839861/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1224 ⟨(1969/2048),(257163424460101/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1969/2048),(116474397839861/250000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (34409/38656) (51503853498351/50000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(34409/38656),(51503853498351/50000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (1007/1024) (526629156257371/1000000000000000) (59963755758969/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(1007/1024),(526629156257371/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1007/1024),(59963755758969/125000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (17235/16976) (264594294140857/200000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(17235/16976),(264594294140857/200000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (59/64) (246140095218789/500000000000000) (11041401086323/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(59/64),(246140095218789/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(59/64),(11041401086323/25000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (1149/1184) (1209545939816879/1000000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(1149/1184),(1209545939816879/1000000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (1929/2048) (503424257043059/1000000000000000) (453829475554277/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(1929/2048),(503424257043059/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1929/2048),(453829475554277/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (34531/33952) (663866933095589/500000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(34531/33952),(663866933095589/500000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (1891/2048) (98618912477883/200000000000000) (442540213294303/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1152 ⟨(1891/2048),(98618912477883/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1891/2048),(442540213294303/1000000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (34531/35520) (151713436431181/125000000000000) (fun _ h ht => soundTailReplay0704 h ht ⟨(34531/35520),(151713436431181/125000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (483/512) (63030112678517/125000000000000) (227363962339001/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1188 ⟨(483/512),(63030112678517/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(483/512),(227363962339001/500000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (17235/18544) (69641139101473/62500000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(17235/18544),(69641139101473/62500000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (493/512) (16098305474573/31250000000000) (233405271353741/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(493/512),(16098305474573/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(493/512),(233405271353741/500000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (17235/19328) (1033333173038901/1000000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(17235/19328),(1033333173038901/1000000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (1009/1024) (527724624938309/1000000000000000) (240475132175393/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(1009/1024),(527724624938309/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1009/1024),(240475132175393/500000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (34531/37088) (1117929583841759/1000000000000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(34531/37088),(1117929583841759/1000000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (247/256) (103247589446619/200000000000000) (468029540064537/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(247/256),(103247589446619/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(247/256),(468029540064537/1000000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (34531/38656) (32393736523303/31250000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(34531/38656),(32393736523303/31250000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (2021/2048) (528546435787197/1000000000000000) (481881784506857/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1284 ⟨(2021/2048),(528546435787197/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(2021/2048),(481881784506857/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.splitT (.splitM (.leaf (w2, w3)) (.leaf (w4, w5))) (.splitM (.leaf (w6, w7)) (.leaf (w8, w9))))) (.splitM (.leaf (w10, w11)) (.splitT (.splitM (.leaf (w12, w13)) (.leaf (w14, w15))) (.splitM (.leaf (w16, w17)) (.leaf (w18, w19)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w20, w21)) (.leaf (w22, w23))) (.splitM (.leaf (w24, w25)) (.leaf (w26, w27)))) (.splitT (.splitM (.leaf (w28, w29)) (.leaf (w30, w31))) (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))))) (.splitM (.splitT (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))) (.splitM (.leaf (w40, w41)) (.leaf (w42, w43)))) (.splitT (.splitM (.leaf (w44, w45)) (.leaf (w46, w47))) (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))))))) (.splitM (.splitT (.splitM (.leaf (w52, w53)) (.splitT (.splitM (.leaf (w54, w55)) (.leaf (w56, w57))) (.splitM (.leaf (w58, w59)) (.leaf (w60, w61))))) (.splitM (.leaf (w62, w63)) (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79)))) (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87))))) (.splitM (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95)))) (.splitT (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))) (.splitM (.leaf (w100, w101)) (.leaf (w102, w103)))))))

private theorem verified_witnesses : tree_Lemma22Part0229.checkWitness ⟨(4263/12800),(1081/3200),(51/200),(151/400)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0229 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0229.AllLeaves (TimeAreaData Y) ⟨(4263/12800),(1081/3200),(51/200),(151/400)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0229 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0229
