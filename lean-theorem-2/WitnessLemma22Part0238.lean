import WitnessEndpoint
import Lemma22Part0238
import DenseClockReplay0648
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
import DenseClockReplay0864
import DenseClockReplay0876
import DenseClockReplay0888
import DenseClockReplay0900
import DenseClockReplay0912
import DenseClockReplay0924
import DenseClockReplay0936
import DenseClockReplay0948
import DenseClockReplay0960
import DenseClockReplay0984
import DenseClockReplay0996
import DenseClockReplay1008
import DenseClockReplay1020
import LensAreaReplay1345
import LensAreaReplay1409
import LensAreaReplay1473
import LensAreaReplay1537
import LensAreaReplay1601
import LensAreaReplay1665
import LensAreaReplay1729
import TailReplay2048
import TailReplay2112
import TailReplay2304
import TailReplay2496
import TailReplay2560
import TailReplay2752
import TailReplay2816
import TailReplay3072
import TailReplay3264
import TailReplay3328
import TailReplay3392

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (2223/652) (158917477707867279/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(2223/652),(158917477707867279/1000000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (723/1024) (186952944231031/500000000000000) (80273961915167/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0708 ⟨(723/1024),(186952944231031/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(723/1024),(80273961915167/250000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (2223/848) (6572230485048051/200000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(2223/848),(6572230485048051/200000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (747/1024) (19331054446371/50000000000000) (333371123105713/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0756 ⟨(747/1024),(19331054446371/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(747/1024),(333371123105713/1000000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (17845/5216) (162678299819933973/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(17845/5216),(162678299819933973/1000000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (1451/2048) (3001831800419/8000000000000) (322366547113647/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0708 ⟨(1451/2048),(3001831800419/8000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1451/2048),(322366547113647/1000000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (17845/6784) (33457456392654733/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(17845/6784),(33457456392654733/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (1499/2048) (6061677409269/15625000000000) (334659790652639/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0756 ⟨(1499/2048),(6061677409269/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1499/2048),(334659790652639/1000000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (8953/2608) (20816015341742637/125000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(8953/2608),(20816015341742637/125000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (91/128) (376552386925583/1000000000000000) (32363907706257/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0720 ⟨(91/128),(376552386925583/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(91/128),(32363907706257/100000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (8953/3392) (34064580991584421/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(8953/3392),(34064580991584421/1000000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (47/64) (194636978900439/500000000000000) (167975190657709/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(47/64),(194636978900439/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(47/64),(167975190657709/500000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (17967/5216) (8523452633813721/50000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(17967/5216),(8523452633813721/50000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (365/512) (188805675767121/500000000000000) (8116460633641/25000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0720 ⟨(365/512),(188805675767121/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(365/512),(8116460633641/25000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (339/128) (8670680643754547/250000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(339/128),(8670680643754547/250000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (1509/2048) (390600901124947/1000000000000000) (10538840779933/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(1509/2048),(390600901124947/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1509/2048),(10538840779933/31250000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (247/116) (2456037875227041/200000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(247/116),(2456037875227041/200000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1545/2048) (390786178279/976562500000) (173303519710863/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0804 ⟨(1545/2048),(390786178279/976562500000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1545/2048),(173303519710863/500000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (2223/1240) (1252839547427967/200000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(2223/1240),(1252839547427967/200000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (25/32) (10370306483571/25000000000000) (7222328727879/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(25/32),(10370306483571/25000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(25/32),(7222328727879/20000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (17845/8352) (1557610758453977/125000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(17845/8352),(1557610758453977/125000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (1551/2048) (401760826253159/1000000000000000) (34817778405541/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0804 ⟨(1551/2048),(401760826253159/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1551/2048),(34817778405541/100000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (3569/1984) (99089264761911/15625000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(3569/1984),(99089264761911/15625000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (803/1024) (208206393498721/500000000000000) (362714623470113/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(803/1024),(208206393498721/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(803/1024),(362714623470113/1000000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (2223/1436) (23999869594103/6250000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(2223/1436),(23999869594103/6250000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (1659/2048) (215287051132667/500000000000000) (376968152795557/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(1659/2048),(215287051132667/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1659/2048),(376968152795557/1000000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (741/544) (2647541200300527/1000000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(741/544),(2647541200300527/1000000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (1723/2048) (447732197034391/1000000000000000) (394519894074601/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(1723/2048),(447732197034391/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1723/2048),(394519894074601/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (17845/11488) (776195232421799/200000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(17845/11488),(776195232421799/200000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (1665/2048) (43217995466743/100000000000000) (378597519143451/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0924 ⟨(1665/2048),(43217995466743/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1665/2048),(378597519143451/1000000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (17845/13056) (2672396734362779/1000000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(17845/13056),(2672396734362779/1000000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (1729/2048) (449344103385179/1000000000000000) (99046307822533/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(1729/2048),(449344103385179/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1729/2048),(99046307822533/250000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (8953/4176) (12644241618313547/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(8953/4176),(12644241618313547/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (389/512) (201545515306779/500000000000000) (43686120965279/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(389/512),(201545515306779/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(389/512),(43686120965279/125000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (8953/4960) (6420187350619693/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(8953/4960),(6420187350619693/1000000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (1611/2048) (417746965150957/1000000000000000) (364048803346137/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(1611/2048),(417746965150957/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1611/2048),(364048803346137/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (5989/2784) (12830295151930293/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(5989/2784),(12830295151930293/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (1561/2048) (404421589150683/1000000000000000) (350802189482359/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(1561/2048),(404421589150683/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1561/2048),(350802189482359/1000000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (17967/9920) (1624908206035261/250000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(17967/9920),(1624908206035261/250000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (101/128) (8381630262329/20000000000000) (73077027554863/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(101/128),(8381630262329/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(101/128),(73077027554863/200000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (8953/5744) (784482177694787/200000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(8953/5744),(784482177694787/200000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (835/1024) (86703717793983/200000000000000) (189978912811837/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0924 ⟨(835/1024),(86703717793983/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(835/1024),(189978912811837/500000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (8953/6528) (33718570201203/12500000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(8953/6528),(33718570201203/12500000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (867/1024) (450687803663153/1000000000000000) (198787839278669/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0996 ⟨(867/1024),(450687803663153/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(867/1024),(198787839278669/500000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (17967/11488) (3964287987189861/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(17967/11488),(3964287987189861/1000000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (419/512) (87025092219621/200000000000000) (381593211900103/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0936 ⟨(419/512),(87025092219621/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(419/512),(381593211900103/1000000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (5989/4352) (2722810036205627/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(5989/4352),(2722810036205627/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (435/512) (452300780247923/1000000000000000) (399247432894193/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0996 ⟨(435/512),(452300780247923/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(435/512),(399247432894193/1000000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (4507/1304) (174503245717686357/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(4507/1304),(174503245717686357/1000000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (1465/2048) (378935352317773/1000000000000000) (13037370963769/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0720 ⟨(1465/2048),(378935352317773/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1465/2048),(13037370963769/40000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (4507/1696) (8828020264749833/250000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(4507/1696),(8828020264749833/250000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (757/1024) (195964092771353/500000000000000) (338537371485553/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(757/1024),(195964092771353/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(757/1024),(338537371485553/1000000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (18089/5216) (178632908952897389/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(18089/5216),(178632908952897389/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (735/1024) (380259682167843/1000000000000000) (163605989985879/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0732 ⟨(735/1024),(380259682167843/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(735/1024),(163605989985879/500000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (18089/6784) (35952859987281073/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(18089/6784),(35952859987281073/1000000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (1519/2048) (39325581243419/100000000000000) (16991689542309/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0780 ⟨(1519/2048),(39325581243419/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1519/2048),(16991689542309/50000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (3025/608) (1820519845407236279/500000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(3025/608),(1820519845407236279/500000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (693/1024) (358053733923349/1000000000000000) (305986835877243/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0648 ⟨(693/1024),(358053733923349/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(693/1024),(305986835877243/1000000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (18211/3648) (752973187211575373/200000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(18211/3648),(752973187211575373/200000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (695/1024) (359109139208983/1000000000000000) (9593320799391/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0648 ⟨(695/1024),(359109139208983/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(695/1024),(9593320799391/31250000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (9075/2608) (91430150854035587/500000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(9075/2608),(91430150854035587/500000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (1475/2048) (190792171220369/500000000000000) (41061444070639/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0732 ⟨(1475/2048),(190792171220369/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1475/2048),(41061444070639/125000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (9075/3392) (1830263329857771/50000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(9075/3392),(1830263329857771/50000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (381/512) (394583783182203/1000000000000000) (341132173029763/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0780 ⟨(381/512),(394583783182203/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(381/512),(341132173029763/1000000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (18211/5216) (187187736776900949/1000000000000000) (fun _ h ht => soundTailReplay3328 h ht ⟨(18211/5216),(187187736776900949/1000000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (185/256) (95727333623847/250000000000000) (82443250375277/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(185/256),(95727333623847/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(185/256),(82443250375277/250000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (18211/6784) (37269511886477223/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(18211/6784),(37269511886477223/1000000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (1529/2048) (98978024793083/250000000000000) (2140203300431/6250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(1529/2048),(98978024793083/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1529/2048),(2140203300431/6250000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (4507/2088) (2603817273583579/200000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(4507/2088),(2603817273583579/200000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (783/1024) (81150500654233/200000000000000) (88029364923233/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0828 ⟨(783/1024),(81150500654233/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(783/1024),(88029364923233/250000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (4507/2480) (6580061381631483/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(4507/2480),(6580061381631483/1000000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (811/1024) (210341730426893/500000000000000) (91747899601349/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(811/1024),(210341730426893/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(811/1024),(91747899601349/250000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (18089/8352) (13210655549869073/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(18089/8352),(13210655549869073/1000000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (1571/2048) (407083774384541/1000000000000000) (44179348594523/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0828 ⟨(1571/2048),(407083774384541/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1571/2048),(44179348594523/125000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (18089/9920) (6661485188089833/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(18089/9920),(6661485188089833/1000000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (1627/2048) (422018827476753/1000000000000000) (368332711179183/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(1627/2048),(422018827476753/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1627/2048),(368332711179183/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (4507/2872) (4006612181186393/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(4507/2872),(4006612181186393/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (1681/2048) (436464948742341/1000000000000000) (23934910166931/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0936 ⟨(1681/2048),(436464948742341/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1681/2048),(23934910166931/62500000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (4507/3264) (274837220596233/100000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(4507/3264),(274837220596233/100000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (873/1024) (9078286886303/20000000000000) (25057669826381/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1008 ⟨(873/1024),(9078286886303/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(873/1024),(25057669826381/62500000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (18089/11488) (1012347060954227/250000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(18089/11488),(1012347060954227/250000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (1687/2048) (438072849175363/1000000000000000) (24037502218031/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0948 ⟨(1687/2048),(438072849175363/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1687/2048),(24037502218031/62500000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (18089/13056) (693543589349379/250000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(18089/13056),(693543589349379/250000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (1751/2048) (227629715854631/500000000000000) (100580374817239/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1008 ⟨(1751/2048),(227629715854631/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1751/2048),(100580374817239/250000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (3025/1392) (1340504357412877/100000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(3025/1392),(1340504357412877/100000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (197/256) (408415403903267/1000000000000000) (70950837423947/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(197/256),(408415403903267/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(197/256),(70950837423947/200000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (1815/992) (1685979139762131/250000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(1815/992),(1685979139762131/250000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (51/64) (105838642132179/250000000000000) (369676013460491/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(51/64),(105838642132179/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(51/64),(369676013460491/1000000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (18211/8352) (13602291918516743/1000000000000000) (fun _ h ht => soundTailReplay2816 h ht ⟨(18211/8352),(13602291918516743/1000000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (1581/2048) (409747393242739/1000000000000000) (356075665276899/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(1581/2048),(409747393242739/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1581/2048),(356075665276899/1000000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (18211/9920) (6827367962436361/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(18211/9920),(6827367962436361/1000000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (819/1024) (212478977039107/500000000000000) (371290881876713/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0900 ⟨(819/1024),(212478977039107/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(819/1024),(371290881876713/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (9075/5744) (511577624924603/125000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(9075/5744),(511577624924603/125000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (423/512) (109853299331923/250000000000000) (96492621585043/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0948 ⟨(423/512),(109853299331923/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(423/512),(96492621585043/250000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (3025/2176) (2800218743497003/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(3025/2176),(2800218743497003/1000000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (1757/2048) (456874079674061/1000000000000000) (202001655128019/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1020 ⟨(1757/2048),(456874079674061/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1757/2048),(202001655128019/500000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (18211/11488) (2068157661873877/500000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(18211/11488),(2068157661873877/500000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (849/1024) (441022134686147/1000000000000000) (193809056492809/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(849/1024),(441022134686147/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(849/1024),(193809056492809/500000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (18211/13056) (2826507638397989/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(18211/13056),(2826507638397989/1000000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (1763/2048) (458489322603321/1000000000000000) (405688711461441/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1020 ⟨(1763/2048),(458489322603321/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1763/2048),(405688711461441/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitM (.leaf (w4, w5)) (.leaf (w6, w7))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))) (.splitM (.leaf (w12, w13)) (.leaf (w14, w15)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23)))) (.splitT (.splitM (.leaf (w24, w25)) (.leaf (w26, w27))) (.splitM (.leaf (w28, w29)) (.leaf (w30, w31))))) (.splitM (.splitT (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))) (.splitM (.leaf (w36, w37)) (.leaf (w38, w39)))) (.splitT (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitM (.leaf (w44, w45)) (.leaf (w46, w47))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitM (.leaf (w52, w53)) (.leaf (w54, w55))))) (.splitM (.splitT (.leaf (w56, w57)) (.leaf (w58, w59))) (.splitT (.splitM (.leaf (w60, w61)) (.leaf (w62, w63))) (.splitM (.leaf (w64, w65)) (.leaf (w66, w67)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w68, w69)) (.leaf (w70, w71))) (.splitM (.leaf (w72, w73)) (.leaf (w74, w75)))) (.splitT (.splitM (.leaf (w76, w77)) (.leaf (w78, w79))) (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))))) (.splitM (.splitT (.splitM (.leaf (w84, w85)) (.leaf (w86, w87))) (.splitM (.leaf (w88, w89)) (.leaf (w90, w91)))) (.splitT (.splitM (.leaf (w92, w93)) (.leaf (w94, w95))) (.splitM (.leaf (w96, w97)) (.leaf (w98, w99)))))))

private theorem verified_witnesses : tree_Lemma22Part0238.checkWitness ⟨(2223/6400),(571/1600),(1/100),(51/200)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0238 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0238.AllLeaves (TimeAreaData Y) ⟨(2223/6400),(571/1600),(1/100),(51/200)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0238 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0238
