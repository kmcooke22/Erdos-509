import WitnessEndpoint
import Lemma22Part0225
import DenseClockReplay0588
import DenseClockReplay0624
import DenseClockReplay0636
import DenseClockReplay0648
import DenseClockReplay0660
import DenseClockReplay0672
import DenseClockReplay0684
import DenseClockReplay0696
import DenseClockReplay0708
import DenseClockReplay0720
import DenseClockReplay0732
import DenseClockReplay0744
import DenseClockReplay0756
import DenseClockReplay0768
import DenseClockReplay0780
import DenseClockReplay0792
import DenseClockReplay0804
import DenseClockReplay0816
import DenseClockReplay0828
import DenseClockReplay0840
import DenseClockReplay0852
import DenseClockReplay0864
import DenseClockReplay0888
import DenseClockReplay0900
import DenseClockReplay0912
import DenseClockReplay0924
import LensAreaReplay1281
import LensAreaReplay1345
import LensAreaReplay1409
import LensAreaReplay1473
import LensAreaReplay1537
import LensAreaReplay1601
import LensAreaReplay1665
import TailReplay1920
import TailReplay1984
import TailReplay2176
import TailReplay2240
import TailReplay2432
import TailReplay2496
import TailReplay2688
import TailReplay2752
import TailReplay3008
import TailReplay3264
import TailReplay3392

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (2101/456) (1744597126919948929/1000000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(2101/456),(1744597126919948929/1000000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (1325/2048) (341982831841233/1000000000000000) (145439262143997/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0588 ⟨(1325/2048),(341982831841233/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1325/2048),(145439262143997/500000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (2101/652) (437224280727231/4000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(2101/652),(437224280727231/4000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (171/256) (44163354951817/125000000000000) (60300577058053/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0624 ⟨(171/256),(44163354951817/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(171/256),(60300577058053/200000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (2101/848) (12322269491830251/500000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(2101/848),(12322269491830251/500000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (707/1024) (365445747943653/1000000000000000) (78251523751177/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0672 ⟨(707/1024),(365445747943653/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(707/1024),(78251523751177/250000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (16869/5216) (111892825846773097/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(16869/5216),(111892825846773097/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (1373/2048) (177312512261013/500000000000000) (151373113568287/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0636 ⟨(1373/2048),(177312512261013/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1373/2048),(151373113568287/500000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (16869/6784) (6272935727366507/250000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(16869/6784),(6272935727366507/250000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (1419/2048) (366766784495977/1000000000000000) (78566325281623/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(1419/2048),(366766784495977/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1419/2048),(78566325281623/250000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (8465/2608) (114540797735678321/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(8465/2608),(114540797735678321/1000000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (689/1024) (355943513995997/1000000000000000) (151995628264831/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0636 ⟨(689/1024),(355943513995997/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(689/1024),(151995628264831/500000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (8465/3392) (12773530936248459/500000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(8465/3392),(12773530936248459/500000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (89/128) (92022034439677/250000000000000) (315526278006297/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(89/128),(92022034439677/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(89/128),(315526278006297/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (16991/5216) (117251434545872573/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(16991/5216),(117251434545872573/1000000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (1383/2048) (357262309346473/1000000000000000) (305237982367013/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0648 ⟨(1383/2048),(357262309346473/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1383/2048),(305237982367013/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (16991/6784) (13005321564787917/500000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(16991/6784),(13005321564787917/500000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1429/2048) (184704904532221/500000000000000) (39598629359467/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(1429/2048),(184704904532221/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1429/2048),(39598629359467/125000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (2101/1044) (9720828670583613/1000000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(2101/1044),(9720828670583613/1000000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (1463/2048) (378405712592239/1000000000000000) (162711856137423/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0720 ⟨(1463/2048),(378405712592239/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1463/2048),(162711856137423/500000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (2101/1240) (5145262209194789/1000000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(2101/1240),(5145262209194789/1000000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (1515/2048) (78438736695779/200000000000000) (13551859952479/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(1515/2048),(78438736695779/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1515/2048),(13551859952479/40000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (5623/2784) (4931932840649427/500000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(5623/2784),(4931932840649427/500000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (367/512) (379729910653087/1000000000000000) (326700674152603/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0732 ⟨(367/512),(379729910653087/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(367/512),(326700674152603/1000000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (16869/9920) (41671450775301/8000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(16869/9920),(41671450775301/8000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (95/128) (393521379030971/1000000000000000) (340093309936631/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0780 ⟨(95/128),(393521379030971/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(95/128),(340093309936631/1000000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (2101/1436) (12655961044167/3906250000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(2101/1436),(12655961044167/3906250000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (1571/2048) (407083774384541/1000000000000000) (44179348594523/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0828 ⟨(1571/2048),(407083774384541/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1571/2048),(44179348594523/125000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (2101/1632) (1139938570986673/500000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(2101/1632),(1139938570986673/500000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (1631/2048) (423087390294481/1000000000000000) (369407177315069/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(1631/2048),(423087390294481/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1631/2048),(369407177315069/1000000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (16869/11488) (409314583384743/125000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(16869/11488),(409314583384743/125000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (197/256) (408415403903267/1000000000000000) (70950837423947/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(197/256),(408415403903267/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(197/256),(70950837423947/200000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (5623/4352) (2301280987909203/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(5623/4352),(2301280987909203/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (1637/2048) (424690685458999/1000000000000000) (46377689534471/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0900 ⟨(1637/2048),(424690685458999/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1637/2048),(46377689534471/125000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (8465/4176) (10009007408301981/1000000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(8465/4176),(10009007408301981/1000000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (1473/2048) (381054438593929/1000000000000000) (327979498906653/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0732 ⟨(1473/2048),(381054438593929/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1473/2048),(327979498906653/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (1693/992) (5273388347120849/1000000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(1693/992),(5273388347120849/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (763/1024) (197557534035757/500000000000000) (683304155479/2000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0780 ⟨(763/1024),(197557534035757/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(763/1024),(683304155479/2000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (16991/8352) (5078142410707077/500000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(16991/8352),(5078142410707077/500000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (739/1024) (76475859554527/200000000000000) (329260196147807/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(739/1024),(76475859554527/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(739/1024),(329260196147807/1000000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (16991/9920) (2669321479542271/500000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(16991/9920),(2669321479542271/500000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (1531/2048) (9911088063677/25000000000000) (85738306184923/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(1531/2048),(9911088063677/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1531/2048),(85738306184923/250000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (8465/5744) (3309476609218919/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(8465/5744),(3309476609218919/1000000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (791/1024) (102503458603471/250000000000000) (89085052852553/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(791/1024),(102503458603471/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(791/1024),(89085052852553/250000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (8465/6528) (2322885776524129/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(8465/6528),(2322885776524129/1000000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (1643/2048) (213147261989993/500000000000000) (186319519978741/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0900 ⟨(1643/2048),(213147261989993/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1643/2048),(186319519978741/500000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (16991/11488) (3344809796537343/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(16991/11488),(3344809796537343/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (1587/2048) (102836564352681/250000000000000) (178832099617837/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(1587/2048),(102836564352681/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1587/2048),(178832099617837/500000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (16991/13056) (293086674287457/125000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(16991/13056),(293086674287457/125000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (103/128) (42763147295961/100000000000000) (74797884601071/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(103/128),(42763147295961/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(103/128),(74797884601071/200000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (4263/1304) (60013109629245309/500000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(4263/1304),(60013109629245309/500000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (347/512) (179290705942939/500000000000000) (306486413581441/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0648 ⟨(347/512),(179290705942939/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(347/512),(306486413581441/1000000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (4263/1696) (26482636609672317/1000000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(4263/1696),(26482636609672317/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (717/1024) (370731799748291/1000000000000000) (39756697625499/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(717/1024),(370731799748291/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(717/1024),(39756697625499/125000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (17113/5216) (7679166871861991/62500000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(17113/5216),(7679166871861991/62500000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (87/128) (359636915976921/1000000000000000) (153743196225017/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0648 ⟨(87/128),(359636915976921/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(87/128),(153743196225017/500000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (17113/6784) (26963194962392027/1000000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(17113/6784),(26963194962392027/1000000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (1439/2048) (2906672743343/7812500000000) (79829981424517/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(1439/2048),(2906672743343/7812500000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1439/2048),(79829981424517/250000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (8587/2608) (31443585155422327/250000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(8587/2608),(31443585155422327/250000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (1397/2048) (360956574771421/1000000000000000) (30873791596759/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0660 ⟨(1397/2048),(360956574771421/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1397/2048),(30873791596759/100000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (8587/3392) (2745247360734599/100000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(8587/3392),(2745247360734599/100000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (361/512) (14935069784139/40000000000000) (1001837744697/3125000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0708 ⟨(361/512),(14935069784139/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(361/512),(1001837744697/3125000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (17235/5216) (128750822051945277/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(17235/5216),(128750822051945277/1000000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (701/1024) (362276544442517/1000000000000000) (309991170064099/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0660 ⟨(701/1024),(362276544442517/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(701/1024),(309991170064099/1000000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (17235/6784) (1746914424025957/62500000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(17235/6784),(1746914424025957/62500000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (1449/2048) (374699701457757/1000000000000000) (321858048202311/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0708 ⟨(1449/2048),(374699701457757/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1449/2048),(321858048202311/1000000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (49/24) (2576432336540441/250000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(49/24),(2576432336540441/250000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (1483/2048) (383704489549729/1000000000000000) (330542775526977/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(1483/2048),(383704489549729/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1483/2048),(330542775526977/1000000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (4263/2480) (5404705052709409/1000000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(4263/2480),(5404705052709409/1000000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (3/4) (397772324209287/1000000000000000) (344256358713393/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(3/4),(397772324209287/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(3/4),(344256358713393/1000000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (17113/8352) (10457372870481429/1000000000000000) (fun _ h ht => soundTailReplay2688 h ht ⟨(17113/8352),(10457372870481429/1000000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (93/128) (385030015288399/1000000000000000) (331827246735447/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(93/128),(385030015288399/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(93/128),(331827246735447/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (17113/9920) (2735792310017267/500000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(17113/9920),(2735792310017267/500000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (771/1024) (39936734645089/100000000000000) (172911378280817/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0804 ⟨(771/1024),(39936734645089/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(771/1024),(172911378280817/500000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (4263/2872) (3380520213935783/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(4263/2872),(3380520213935783/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (1593/2048) (412945644219693/1000000000000000) (359255761576319/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(1593/2048),(412945644219693/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1593/2048),(359255761576319/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (1421/1088) (29583821817849/12500000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(1421/1088),(29583821817849/12500000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (827/1024) (429236314172951/1000000000000000) (375612835373167/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(827/1024),(429236314172951/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(827/1024),(375612835373167/1000000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (17113/11488) (3416611888861061/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(17113/11488),(3416611888861061/1000000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (1599/2048) (207272778066187/500000000000000) (90212592673909/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(1599/2048),(207272778066187/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1599/2048),(90212592673909/250000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (17113/13056) (1194462375988949/500000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(17113/13056),(1194462375988949/500000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (415/512) (215420852943959/500000000000000) (37723948723061/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0924 ⟨(415/512),(215420852943959/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(415/512),(37723948723061/100000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (8587/4176) (1061124775152477/100000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(8587/4176),(1061124775152477/100000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (747/1024) (19331054446371/50000000000000) (333371123105713/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0756 ⟨(747/1024),(19331054446371/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(747/1024),(333371123105713/1000000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (277/160) (2769645888371861/500000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(277/160),(2769645888371861/500000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (1547/2048) (400696916828673/1000000000000000) (86782574404433/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0804 ⟨(1547/2048),(400696916828673/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1547/2048),(86782574404433/250000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (1915/928) (2153477364512409/200000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(1915/928),(2153477364512409/200000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (1499/2048) (6061677409269/15625000000000) (334659790652639/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0756 ⟨(1499/2048),(6061677409269/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1499/2048),(334659790652639/1000000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (3447/1984) (1121567352739103/200000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(3447/1984),(1121567352739103/200000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (97/128) (201013419429261/500000000000000) (174219929118473/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(97/128),(201013419429261/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(97/128),(174219929118473/500000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (8587/5744) (1726544445879249/500000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(8587/5744),(1726544445879249/500000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (401/512) (415879218961541/1000000000000000) (181090776184301/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(401/512),(415879218961541/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(401/512),(181090776184301/500000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (8587/6528) (120567617703163/50000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(8587/6528),(120567617703163/50000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (833/1024) (54055956329873/125000000000000) (378869398109681/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0924 ⟨(833/1024),(54055956329873/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(833/1024),(378869398109681/1000000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (17235/11488) (54530552133297/15625000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(17235/11488),(54530552133297/15625000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (805/1024) (52185012497663/125000000000000) (363781795353751/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(805/1024),(52185012497663/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(805/1024),(363781795353751/1000000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (5745/4352) (608497627502943/250000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(5745/4352),(608497627502943/250000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (1671/2048) (216893181111389/500000000000000) (380230160871111/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0924 ⟨(1671/2048),(216893181111389/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1671/2048),(380230160871111/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (w0, w1))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w2, w3)) (.leaf (w4, w5))) (.splitM (.leaf (w6, w7)) (.leaf (w8, w9))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w10, w11)) (.leaf (w12, w13))) (.splitM (.leaf (w14, w15)) (.leaf (w16, w17)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w18, w19)) (.leaf (w20, w21))) (.splitM (.leaf (w22, w23)) (.leaf (w24, w25)))) (.splitT (.splitM (.leaf (w26, w27)) (.leaf (w28, w29))) (.splitM (.leaf (w30, w31)) (.leaf (w32, w33))))) (.splitM (.splitT (.splitM (.leaf (w34, w35)) (.leaf (w36, w37))) (.splitM (.leaf (w38, w39)) (.leaf (w40, w41)))) (.splitT (.splitM (.leaf (w42, w43)) (.leaf (w44, w45))) (.splitM (.leaf (w46, w47)) (.leaf (w48, w49))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w50, w51)) (.leaf (w52, w53))) (.splitM (.leaf (w54, w55)) (.leaf (w56, w57))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w58, w59)) (.leaf (w60, w61))) (.splitM (.leaf (w62, w63)) (.leaf (w64, w65)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w66, w67)) (.leaf (w68, w69))) (.splitM (.leaf (w70, w71)) (.leaf (w72, w73)))) (.splitT (.splitM (.leaf (w74, w75)) (.leaf (w76, w77))) (.splitM (.leaf (w78, w79)) (.leaf (w80, w81))))) (.splitM (.splitT (.splitM (.leaf (w82, w83)) (.leaf (w84, w85))) (.splitM (.leaf (w86, w87)) (.leaf (w88, w89)))) (.splitT (.splitM (.leaf (w90, w91)) (.leaf (w92, w93))) (.splitM (.leaf (w94, w95)) (.leaf (w96, w97)))))))

private theorem verified_witnesses : tree_Lemma22Part0225.checkWitness ⟨(2101/6400),(1081/3200),(1/100),(51/200)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0225 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0225.AllLeaves (TimeAreaData Y) ⟨(2101/6400),(1081/3200),(1/100),(51/200)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0225 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0225
