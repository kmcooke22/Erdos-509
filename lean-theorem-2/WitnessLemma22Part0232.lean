import WitnessEndpoint
import Lemma22Part0232
import DenseClockReplay0672
import DenseClockReplay0684
import DenseClockReplay0696
import DenseClockReplay0720
import DenseClockReplay0732
import DenseClockReplay0744
import DenseClockReplay0768
import DenseClockReplay0780
import DenseClockReplay0792
import DenseClockReplay0804
import DenseClockReplay0816
import DenseClockReplay0828
import DenseClockReplay0840
import DenseClockReplay0852
import DenseClockReplay0876
import DenseClockReplay0888
import DenseClockReplay0900
import DenseClockReplay0912
import DenseClockReplay0936
import DenseClockReplay0948
import DenseClockReplay0960
import DenseClockReplay0972
import LensAreaReplay1345
import LensAreaReplay1409
import LensAreaReplay1473
import LensAreaReplay1537
import LensAreaReplay1601
import LensAreaReplay1665
import TailReplay1984
import TailReplay2048
import TailReplay2240
import TailReplay2304
import TailReplay2496
import TailReplay2752
import TailReplay3072
import TailReplay3264

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (1081/326) (13179774266447787/100000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(1081/326),(13179774266447787/100000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (1407/2048) (363596826311873/1000000000000000) (155623081904407/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0672 ⟨(1407/2048),(363596826311873/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(1407/2048),(155623081904407/500000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (1081/424) (2845782760492873/100000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(1081/424),(2845782760492873/100000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (727/1024) (188011491528039/500000000000000) (323129844817871/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0720 ⟨(727/1024),(188011491528039/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(727/1024),(323129844817871/1000000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (17357/5216) (3372919235506627/25000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(17357/5216),(3372919235506627/25000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (353/512) (182458710851807/500000000000000) (31250290630747/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0672 ⟨(353/512),(182458710851807/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(353/512),(31250290630747/100000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (17357/6784) (28974228103767741/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(17357/6784),(28974228103767741/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (1459/2048) (377346590746353/1000000000000000) (324403477610547/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0720 ⟨(1459/2048),(377346590746353/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1459/2048),(324403477610547/1000000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (8709/2608) (138109608729336821/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(8709/2608),(138109608729336821/1000000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (1417/2048) (366238331944339/1000000000000000) (313761406702529/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0672 ⟨(1417/2048),(366238331944339/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1417/2048),(313761406702529/1000000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (8709/3392) (7374999823104599/250000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(8709/3392),(7374999823104599/250000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (183/256) (189335262939549/500000000000000) (20354934755017/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0720 ⟨(183/256),(189335262939549/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(183/256),(20354934755017/62500000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (17479/5216) (141378007384349093/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(17479/5216),(141378007384349093/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (711/1024) (367559558363137/1000000000000000) (78755418543357/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(711/1024),(367559558363137/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(711/1024),(78755418543357/250000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (17479/6784) (30035311212985373/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(17479/6784),(30035311212985373/1000000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (1469/2048) (189997394903721/500000000000000) (326956289766339/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0732 ⟨(1469/2048),(189997394903721/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1469/2048),(326956289766339/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (1081/522) (341431981249633/31250000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(1081/522),(341431981249633/31250000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (47/64) (194636978900439/500000000000000) (167975190657709/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(47/64),(194636978900439/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(47/64),(167975190657709/500000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (1081/620) (1135445989694431/200000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(1081/620),(1135445989694431/200000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (779/1024) (201811605724247/500000000000000) (350014011276093/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(779/1024),(201811605724247/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(779/1024),(350014011276093/1000000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (17357/8352) (1385823911304033/125000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(17357/8352),(1385823911304033/125000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (1509/2048) (390600901124947/1000000000000000) (10538840779933/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(1509/2048),(390600901124947/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1509/2048),(10538840779933/31250000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (17357/9920) (718435228368461/125000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(17357/9920),(718435228368461/125000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (1563/2048) (101238478012501/250000000000000) (351328051171023/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0816 ⟨(1563/2048),(101238478012501/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1563/2048),(351328051171023/1000000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (1081/718) (3527215381003029/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(1081/718),(3527215381003029/1000000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (1615/2048) (83762914773869/200000000000000) (182558849001721/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(1615/2048),(83762914773869/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1615/2048),(182558849001721/500000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (1081/816) (1228420598268143/500000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(1081/816),(1228420598268143/500000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (1677/2048) (217696663739053/500000000000000) (381866097706819/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0936 ⟨(1677/2048),(217696663739053/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1677/2048),(381866097706819/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (17357/11488) (1782436613694727/500000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(17357/11488),(1782436613694727/500000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (1621/2048) (420416432333351/1000000000000000) (91680909406171/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(1621/2048),(420416432333351/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1621/2048),(91680909406171/250000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (1021/768) (2479906408907341/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(1021/768),(2479906408907341/1000000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (1683/2048) (87400170597377/200000000000000) (383505349487149/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0936 ⟨(1683/2048),(87400170597377/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1683/2048),(383505349487149/1000000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (2903/1392) (2249944959593993/200000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(2903/1392),(2249944959593993/200000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (757/1024) (195964092771353/500000000000000) (338537371485553/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(757/1024),(195964092771353/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(757/1024),(338537371485553/1000000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (8709/4960) (35513934478/6103515625) (fun _ h ht => soundTailReplay2496 h ht ⟨(8709/4960),(35513934478/6103515625)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (49/64) (3174101318737/7812500000000) (70528828734373/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0828 ⟨(49/64),(3174101318737/7812500000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(49/64),(70528828734373/200000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (17479/8352) (11415258731444251/1000000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(17479/8352),(11415258731444251/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (95/128) (393521379030971/1000000000000000) (340093309936631/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0780 ⟨(95/128),(393521379030971/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(95/128),(340093309936631/1000000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (17479/9920) (5890604299495547/1000000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(17479/9920),(5890604299495547/1000000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (787/1024) (81576541799323/200000000000000) (354226178787733/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0828 ⟨(787/1024),(81576541799323/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(787/1024),(354226178787733/1000000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (8709/5744) (1801466561384781/500000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(8709/5744),(1801466561384781/500000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (813/1024) (105437931061041/250000000000000) (184032156907901/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(813/1024),(105437931061041/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(813/1024),(184032156907901/500000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (2903/2176) (2503188161127403/1000000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(2903/2176),(2503188161127403/1000000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (211/256) (438340887395811/1000000000000000) (96218484818337/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0948 ⟨(211/256),(438340887395811/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(211/256),(96218484818337/250000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (17479/11488) (910349839891509/250000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(17479/11488),(910349839891509/250000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (51/64) (105838642132179/250000000000000) (369676013460491/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(51/64),(105838642132179/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(51/64),(369676013460491/1000000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (17479/13056) (1263344243053347/500000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(17479/13056),(1263344243053347/500000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (847/1024) (219974723345193/500000000000000) (15460772813401/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0948 ⟨(847/1024),(219974723345193/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(847/1024),(15460772813401/40000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (4385/1304) (144723753516239239/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(4385/1304),(144723753516239239/1000000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (713/1024) (92154192010283/250000000000000) (316031166637087/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(713/1024),(92154192010283/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(713/1024),(316031166637087/1000000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (4385/1696) (6116067398637053/200000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(4385/1696),(6116067398637053/200000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (737/1024) (381319383887143/1000000000000000) (164117744123833/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0732 ⟨(737/1024),(381319383887143/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(737/1024),(164117744123833/500000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (17601/5216) (74074338786260339/500000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(17601/5216),(74074338786260339/500000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (1431/2048) (92484641734439/250000000000000) (158647319047819/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(1431/2048),(92484641734439/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1431/2048),(158647319047819/500000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (17601/6784) (15567626451169761/500000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(17601/6784),(15567626451169761/500000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (1479/2048) (1913221547383/5000000000000) (164758280571531/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(1479/2048),(1913221547383/5000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1479/2048),(164758280571531/500000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (8831/2608) (37913663329675563/250000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(8831/2608),(37913663329675563/250000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (359/512) (371260685747251/1000000000000000) (39819987816407/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(359/512),(371260685747251/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(359/512),(39819987816407/125000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (8831/3392) (31700238408382153/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(8831/3392),(31700238408382153/1000000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (371/512) (95992391984217/250000000000000) (82699879527873/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(371/512),(95992391984217/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(371/512),(82699879527873/250000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (17723/5216) (155243598863428101/1000000000000000) (fun _ h ht => soundTailReplay3264 h ht ⟨(17723/5216),(155243598863428101/1000000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (1441/2048) (372583125808281/1000000000000000) (15991348463307/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(1441/2048),(372583125808281/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1441/2048),(15991348463307/50000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (17723/6784) (6455095247180487/200000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(17723/6784),(6455095247180487/200000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (1489/2048) (48161895078959/125000000000000) (83021092213087/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(1489/2048),(48161895078959/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1489/2048),(83021092213087/250000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (4385/2088) (5791614205946063/500000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(4385/2088),(5791614205946063/500000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (1525/2048) (49356177339559/125000000000000) (170696042943677/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0780 ⟨(1525/2048),(49356177339559/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1525/2048),(170696042943677/500000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (877/496) (1490874135290303/250000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(877/496),(1490874135290303/250000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (1579/2048) (409214554237753/1000000000000000) (355546823765317/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(1579/2048),(409214554237753/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1579/2048),(355546823765317/1000000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (5867/2784) (11753669680081901/1000000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(5867/2784),(11753669680081901/1000000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (765/1024) (396177803921541/1000000000000000) (68538567341073/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(765/1024),(396177803921541/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(765/1024),(68538567341073/200000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (17601/9920) (150932269374669/25000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(17601/9920),(150932269374669/25000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (99/128) (410546760150287/1000000000000000) (356869554854563/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(99/128),(410546760150287/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(99/128),(356869554854563/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (4385/2872) (920069069007253/250000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(4385/2872),(920069069007253/250000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (1637/2048) (424690685458999/1000000000000000) (46377689534471/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0900 ⟨(1637/2048),(424690685458999/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1637/2048),(46377689534471/125000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (4385/3264) (1275204717920367/500000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(4385/3264),(1275204717920367/500000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (425/512) (220779286755109/500000000000000) (388168073140697/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(425/512),(220779286755109/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(425/512),(388168073140697/1000000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (17601/11488) (29059127005667/7812500000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(17601/11488),(29059127005667/7812500000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (1643/2048) (213147261989993/500000000000000) (186319519978741/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0900 ⟨(1643/2048),(213147261989993/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1643/2048),(186319519978741/500000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (5867/4352) (643588270397373/250000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(5867/4352),(643588270397373/250000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (853/1024) (6924504225547/15625000000000) (97455054487553/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0960 ⟨(853/1024),(6924504225547/15625000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(853/1024),(97455054487553/250000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (8831/4176) (1192661890415999/100000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(8831/4176),(1192661890415999/100000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (1535/2048) (397506536035123/1000000000000000) (343995572474863/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(1535/2048),(397506536035123/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1535/2048),(343995572474863/1000000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (8831/4960) (6111998162514723/1000000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(8831/4960),(6111998162514723/1000000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (795/1024) (412145885331311/1000000000000000) (17922980035537/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(795/1024),(412145885331311/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(795/1024),(17922980035537/50000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (17723/8352) (6051056493705851/500000000000000) (fun _ h ht => soundTailReplay2752 h ht ⟨(17723/8352),(6051056493705851/500000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (385/512) (398835616448979/1000000000000000) (345300303323311/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0804 ⟨(385/512),(398835616448979/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(385/512),(345300303323311/1000000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (17723/9920) (3093815001702087/500000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(17723/9920),(3093815001702087/500000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (1595/2048) (82695777944787/200000000000000) (179893479253587/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0852 ⟨(1595/2048),(82695777944787/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1595/2048),(179893479253587/500000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (8831/5744) (150371189321331/40000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(8831/5744),(150371189321331/40000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (103/128) (42763147295961/100000000000000) (74797884601071/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(103/128),(42763147295961/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(103/128),(74797884601071/200000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (8831/6528) (324815189257281/125000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(8831/6528),(324815189257281/125000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (1711/2048) (444510121901767/1000000000000000) (391199611099817/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(1711/2048),(444510121901767/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1711/2048),(391199611099817/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (17723/11488) (3799415183641881/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(17723/11488),(3799415183641881/1000000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (827/1024) (429236314172951/1000000000000000) (375612835373167/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0912 ⟨(827/1024),(429236314172951/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(827/1024),(375612835373167/1000000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (17723/13056) (2622916843580159/1000000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(17723/13056),(2622916843580159/1000000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (1717/2048) (223060435371051/500000000000000) (392858027576627/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(1717/2048),(223060435371051/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1717/2048),(392858027576627/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitM (.leaf (w4, w5)) (.leaf (w6, w7))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))) (.splitM (.leaf (w12, w13)) (.leaf (w14, w15)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23)))) (.splitT (.splitM (.leaf (w24, w25)) (.leaf (w26, w27))) (.splitM (.leaf (w28, w29)) (.leaf (w30, w31))))) (.splitM (.splitT (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))) (.splitM (.leaf (w36, w37)) (.leaf (w38, w39)))) (.splitT (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitM (.leaf (w44, w45)) (.leaf (w46, w47))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitM (.leaf (w52, w53)) (.leaf (w54, w55))))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.splitT (.splitM (.leaf (w56, w57)) (.leaf (w58, w59))) (.splitM (.leaf (w60, w61)) (.leaf (w62, w63)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71)))) (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79))))) (.splitM (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87)))) (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95)))))))

private theorem verified_witnesses : tree_Lemma22Part0232.checkWitness ⟨(1081/3200),(2223/6400),(1/100),(51/200)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0232 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0232.AllLeaves (TimeAreaData Y) ⟨(1081/3200),(2223/6400),(1/100),(51/200)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0232 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0232
