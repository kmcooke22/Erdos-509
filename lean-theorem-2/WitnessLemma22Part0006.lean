import WitnessEndpoint
import Lemma22Part0006
import DenseClockReplay0300
import DenseClockReplay0312
import DenseClockReplay0336
import DenseClockReplay0348
import DenseClockReplay0384
import DenseClockReplay0396
import DenseClockReplay0432
import DenseClockReplay0444
import DenseClockReplay0456
import DenseClockReplay0480
import DenseClockReplay0492
import DenseClockReplay0504
import DenseClockReplay0540
import DenseClockReplay0552
import DenseClockReplay0564
import DenseClockReplay0600
import DenseClockReplay0612
import DenseClockReplay0624
import DenseClockReplay0636
import DenseClockReplay0660
import DenseClockReplay0672
import DenseClockReplay0684
import DenseClockReplay0696
import DenseClockReplay0708
import DenseClockReplay0744
import DenseClockReplay0756
import DenseClockReplay0768
import DenseClockReplay0780
import DenseClockReplay0792
import DenseClockReplay0828
import DenseClockReplay0840
import DenseClockReplay0864
import DenseClockReplay0876
import DenseClockReplay0888
import DenseClockReplay0936
import DenseClockReplay0948
import DenseClockReplay0972
import DenseClockReplay0984
import DenseClockReplay0996
import DenseClockReplay1008
import DenseClockReplay1056
import DenseClockReplay1068
import DenseClockReplay1092
import DenseClockReplay1104
import DenseClockReplay1116
import DenseClockReplay1128
import DenseClockReplay1236
import DenseClockReplay1248
import DenseClockReplay1260
import DenseClockReplay1272
import DenseClockReplay1404
import DenseClockReplay1416
import DenseClockReplay1428
import DenseClockReplay1440
import DenseClockReplay1596
import DenseClockReplay1608
import DenseClockReplay1620
import DenseClockReplay1632
import DenseClockReplay1824
import DenseClockReplay1836
import DenseClockReplay1860
import DenseClockReplay1872
import LensAreaReplay0961
import LensAreaReplay1025
import LensAreaReplay1089
import LensAreaReplay1153
import LensAreaReplay1217
import LensAreaReplay1281
import LensAreaReplay1345
import LensAreaReplay1409
import LensAreaReplay1473
import LensAreaReplay1537
import LensAreaReplay1601
import LensAreaReplay1665
import LensAreaReplay1729
import LensAreaReplay1793
import LensAreaReplay1857
import LensAreaReplay1921
import LensAreaReplay1985
import LensAreaReplay2113
import LensAreaReplay2177
import LensAreaReplay2305
import LensAreaReplay2369
import LensAreaReplay2561

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.lens (2569/2048) (341047931153053/500000000000000) (675742536078067/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1824 ⟨(2569/2048),(341047931153053/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2569/2048),(675742536078067/1000000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (1017/2048) (8170470560119/31250000000000) (217937832263891/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(1017/2048),(8170470560119/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1017/2048),(217937832263891/1000000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.lens (73/64) (307956785039789/500000000000000) (5869156632887/10000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1596 ⟨(73/64),(307956785039789/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(73/64),(5869156632887/10000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (265/512) (68160452130747/250000000000000) (113912236961091/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(265/512),(68160452130747/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(265/512),(113912236961091/500000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.lens (2583/2048) (686120266011513/1000000000000000) (340721969055119/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1836 ⟨(2583/2048),(686120266011513/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2583/2048),(340721969055119/500000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (1023/2048) (263015020660009/1000000000000000) (54828059683183/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(1023/2048),(263015020660009/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1023/2048),(54828059683183/250000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.lens (1175/1024) (154962494076557/250000000000000) (295977616876621/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1608 ⟨(1175/1024),(154962494076557/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(1175/1024),(295977616876621/500000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (533/1024) (137102033541523/500000000000000) (45842182091929/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0336 ⟨(533/1024),(137102033541523/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(533/1024),(45842182091929/200000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.lens (2141/2048) (561570440717363/1000000000000000) (130034370118421/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1404 ⟨(2141/2048),(561570440717363/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2141/2048),(130034370118421/250000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (1107/2048) (56977680770849/200000000000000) (59682948659963/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0384 ⟨(1107/2048),(56977680770849/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1107/2048),(59682948659963/250000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.lens (1975/2048) (128991218803371/250000000000000) (233862302559241/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1236 ⟨(1975/2048),(128991218803371/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1921 ⟨(1975/2048),(233862302559241/500000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (579/1024) (298201087674699/1000000000000000) (250693499435161/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0432 ⟨(579/1024),(298201087674699/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(579/1024),(250693499435161/1000000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.lens (2153/2048) (282444811533367/500000000000000) (524074731746989/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1416 ⟨(2153/2048),(282444811533367/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(2153/2048),(524074731746989/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (1113/2048) (286453291995057/1000000000000000) (240132102081089/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0384 ⟨(1113/2048),(286453291995057/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1113/2048),(240132102081089/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.lens (1987/2048) (519243020310127/1000000000000000) (18855681274639/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1248 ⟨(1987/2048),(519243020310127/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1987/2048),(18855681274639/40000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (1165/2048) (60006064521271/200000000000000) (252345965571619/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0432 ⟨(1165/2048),(60006064521271/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(1165/2048),(252345965571619/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.lens (1299/1024) (172609624107223/250000000000000) (85950341314809/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1860 ⟨(1299/1024),(172609624107223/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(1299/1024),(85950341314809/125000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (1029/2048) (264575297485581/1000000000000000) (220688286614321/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(1029/2048),(264575297485581/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1029/2048),(220688286614321/1000000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.lens (2363/2048) (124701920710169/200000000000000) (74583315549149/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1620 ⟨(2363/2048),(124701920710169/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2305 ⟨(2363/2048),(74583315549149/125000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (1073/2048) (276027117614241/1000000000000000) (57707651259987/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0348 ⟨(1073/2048),(276027117614241/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1073/2048),(57707651259987/250000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.lens (653/512) (86809355864349/125000000000000) (138679692672271/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1872 ⟨(653/512),(86809355864349/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(653/512),(138679692672271/200000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (1035/2048) (26613589042437/100000000000000) (222065987895073/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0312 ⟨(1035/2048),(26613589042437/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1035/2048),(222065987895073/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.lens (297/256) (78396687398393/125000000000000) (601408751993127/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1632 ⟨(297/256),(78396687398393/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2369 ⟨(297/256),(601408751993127/1000000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (1079/2048) (277590090878991/1000000000000000) (232220801876503/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0348 ⟨(1079/2048),(277590090878991/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1025 ⟨(1079/2048),(232220801876503/1000000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.lens (1083/1024) (568488963173583/1000000000000000) (528364128247969/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1428 ⟨(1083/1024),(568488963173583/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2113 ⟨(1083/1024),(528364128247969/1000000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (35/64) (72069857693519/250000000000000) (60442025762549/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0396 ⟨(35/64),(72069857693519/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(35/64),(60442025762549/250000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.lens (999/1024) (65281306795227/125000000000000) (474769685727653/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1260 ⟨(999/1024),(65281306795227/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(999/1024),(474769685727653/1000000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (293/512) (150930025766841/500000000000000) (254001069621423/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0444 ⟨(293/512),(150930025766841/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(293/512),(254001069621423/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.lens (1089/1024) (22872589773081/40000000000000) (21293841583827/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1440 ⟨(1089/1024),(22872589773081/40000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2177 ⟨(1089/1024),(21293841583827/40000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (1127/2048) (145053021088583/500000000000000) (243406609817041/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0396 ⟨(1127/2048),(145053021088583/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1089 ⟨(1127/2048),(243406609817041/1000000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.lens (1005/1024) (32845875359341/62500000000000) (59808985904031/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(1005/1024),(32845875359341/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(1005/1024),(59808985904031/125000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (1179/2048) (151845138903929/500000000000000) (127829416253721/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0444 ⟨(1179/2048),(151845138903929/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(1179/2048),(127829416253721/500000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.lens (63/64) (263588425385221/500000000000000) (480329897268791/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1272 ⟨(63/64),(263588425385221/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1985 ⟨(63/64),(480329897268791/1000000000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (591/1024) (152237406788927/500000000000000) (256370121451963/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0456 ⟨(591/1024),(152237406788927/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(591/1024),(256370121451963/1000000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.lens (1833/2048) (59672335629079/125000000000000) (425624347665313/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1092 ⟨(1833/2048),(59672335629079/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1833/2048),(425624347665313/1000000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (607/1024) (62569797438157/200000000000000) (263988269030621/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0480 ⟨(607/1024),(62569797438157/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1153 ⟨(607/1024),(263988269030621/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.lens (1709/2048) (88794666698963/200000000000000) (97661892179593/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(1709/2048),(88794666698963/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1709/2048),(97661892179593/250000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (319/512) (329105021630789/1000000000000000) (278916012809891/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0540 ⟨(319/512),(329105021630789/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(319/512),(278916012809891/1000000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.lens (857/1024) (445315424303073/1000000000000000) (392028389374591/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(857/1024),(445315424303073/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(857/1024),(392028389374591/1000000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (5/8) (20634703043383/62500000000000) (279886960782583/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0540 ⟨(5/8),(20634703043383/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(5/8),(279886960782583/1000000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.lens (1843/2048) (6001050687769/12500000000000) (85702895145943/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(1843/2048),(6001050687769/12500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1843/2048),(85702895145943/200000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (1221/2048) (39335283542093/125000000000000) (265662430138971/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0480 ⟨(1221/2048),(39335283542093/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1221/2048),(265662430138971/1000000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.lens (1849/2048) (24085406059291/50000000000000) (6722714991643/15625000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1104 ⟨(1849/2048),(24085406059291/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1849/2048),(6722714991643/15625000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (1225/2048) (78932522817289/250000000000000) (53324070614669/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0492 ⟨(1225/2048),(78932522817289/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1225/2048),(53324070614669/200000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.lens (1719/2048) (223328957608149/500000000000000) (393411598720601/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0972 ⟨(1719/2048),(223328957608149/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1719/2048),(393411598720601/1000000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (321/512) (331205655355411/1000000000000000) (280858886807501/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0552 ⟨(321/512),(331205655355411/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(321/512),(280858886807501/1000000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.lens (431/512) (448000807740519/1000000000000000) (394797208694513/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(431/512),(448000807740519/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(431/512),(394797208694513/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (1287/2048) (165996789301431/500000000000000) (281588475722269/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0552 ⟨(1287/2048),(165996789301431/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1287/2048),(281588475722269/1000000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.lens (1601/2048) (83015795443907/200000000000000) (180691293662201/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(1601/2048),(83015795443907/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1601/2048),(180691293662201/500000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (21/32) (346983750436401/1000000000000000) (295558056494261/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0612 ⟨(21/32),(346983750436401/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(21/32),(295558056494261/1000000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.lens (1605/2048) (416145995617723/1000000000000000) (11326501409/31250000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(1605/2048),(416145995617723/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1605/2048),(11326501409/31250000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (337/512) (348037119532187/1000000000000000) (296546216646657/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0612 ⟨(337/512),(348037119532187/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(337/512),(296546216646657/1000000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.lens (1505/2048) (77907863848869/200000000000000) (336208731089157/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(1505/2048),(77907863848869/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1505/2048),(336208731089157/1000000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (355/512) (367031029769083/1000000000000000) (314517354546939/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(355/512),(367031029769083/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(355/512),(314517354546939/1000000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.lens (755/1024) (195433165338441/500000000000000) (337501642514857/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(755/1024),(195433165338441/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(755/1024),(337501642514857/1000000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (89/128) (92022034439677/250000000000000) (315526278006297/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(89/128),(92022034439677/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(89/128),(315526278006297/1000000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.lens (805/1024) (52185012497663/125000000000000) (363781795353751/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0864 ⟨(805/1024),(52185012497663/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(805/1024),(363781795353751/1000000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (169/256) (87272669845289/250000000000000) (5950708573807/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0612 ⟨(169/256),(87272669845289/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(169/256),(5950708573807/20000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.lens (1615/2048) (83762914773869/200000000000000) (182558849001721/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(1615/2048),(83762914773869/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1615/2048),(182558849001721/500000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (339/512) (350144430647873/1000000000000000) (149262848545221/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0612 ⟨(339/512),(350144430647873/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(339/512),(149262848545221/500000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.lens (757/1024) (195964092771353/500000000000000) (338537371485553/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0768 ⟨(757/1024),(195964092771353/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(757/1024),(338537371485553/1000000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (1429/2048) (184704904532221/500000000000000) (39598629359467/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0684 ⟨(1429/2048),(184704904532221/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1429/2048),(39598629359467/125000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.lens (1519/2048) (39325581243419/100000000000000) (16991689542309/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0780 ⟨(1519/2048),(39325581243419/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1519/2048),(16991689542309/50000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (1433/2048) (185233687998551/500000000000000) (158900264095723/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(1433/2048),(185233687998551/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1433/2048),(158900264095723/500000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.lens (927/1024) (483061995758583/1000000000000000) (215853083237347/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(927/1024),(483061995758583/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(927/1024),(215853083237347/500000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (1229/2048) (19798630310301/62500000000000) (66894799259233/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0492 ⟨(1229/2048),(19798630310301/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(1229/2048),(66894799259233/250000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.lens (465/512) (484687230969297/1000000000000000) (27090792492569/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1116 ⟨(465/512),(484687230969297/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(465/512),(27090792492569/62500000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (77/128) (158782096341583/500000000000000) (134149468441477/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0492 ⟨(77/128),(158782096341583/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(77/128),(134149468441477/500000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.lens (1729/2048) (449344103385179/1000000000000000) (99046307822533/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0984 ⟨(1729/2048),(449344103385179/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1729/2048),(99046307822533/250000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (1291/2048) (166522150561281/500000000000000) (56512424709079/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0552 ⟨(1291/2048),(166522150561281/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1291/2048),(56512424709079/200000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.lens (867/1024) (450687803663153/1000000000000000) (198787839278669/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0996 ⟨(867/1024),(450687803663153/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(867/1024),(198787839278669/500000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (1295/2048) (167047602513447/500000000000000) (283536761107649/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0564 ⟨(1295/2048),(167047602513447/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1295/2048),(283536761107649/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.lens (1865/2048) (243021041817713/500000000000000) (86982228914333/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(1865/2048),(243021041817713/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(1865/2048),(86982228914333/200000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (309/512) (159306243374017/500000000000000) (269259402448211/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0504 ⟨(309/512),(159306243374017/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(309/512),(269259402448211/1000000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.lens (935/1024) (487397383467993/1000000000000000) (87274476935653/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1128 ⟨(935/1024),(487397383467993/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1857 ⟨(935/1024),(87274476935653/200000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (155/256) (319660953330189/1000000000000000) (135110400131851/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0504 ⟨(155/256),(319660953330189/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1217 ⟨(155/256),(135110400131851/500000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.lens (225/256) (234231647333237/500000000000000) (416162654944821/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1056 ⟨(225/256),(234231647333237/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(225/256),(416162654944821/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (1299/2048) (83786572741809/250000000000000) (56902478536577/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0564 ⟨(1299/2048),(83786572741809/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1299/2048),(56902478536577/200000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.lens (1739/2048) (113007977522691/250000000000000) (12467767581327/31250000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0996 ⟨(1739/2048),(113007977522691/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(1739/2048),(12467767581327/31250000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (1333/2048) (344087963579683/1000000000000000) (292846003599143/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0600 ⟨(1333/2048),(344087963579683/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1333/2048),(292846003599143/1000000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.lens (1805/2048) (9396258121011/20000000000000) (3262413020439/7812500000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1068 ⟨(1805/2048),(9396258121011/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1793 ⟨(1805/2048),(3262413020439/7812500000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (1303/2048) (336197559595867/1000000000000000) (285489022557907/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0564 ⟨(1303/2048),(336197559595867/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1303/2048),(285489022557907/1000000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.lens (109/128) (453376424187801/1000000000000000) (200181947794337/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1008 ⟨(109/128),(453376424187801/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1729 ⟨(109/128),(200181947794337/500000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (1337/2048) (43142601440391/125000000000000) (293831293960423/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0600 ⟨(1337/2048),(43142601440391/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1281 ⟨(1337/2048),(293831293960423/1000000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.lens (405/512) (420149418720663/1000000000000000) (183227881948723/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0876 ⟨(405/512),(420149418720663/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(405/512),(183227881948723/500000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (85/128) (351198373997859/1000000000000000) (59903405265203/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0624 ⟨(85/128),(351198373997859/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(85/128),(59903405265203/200000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.lens (839/1024) (27228825588793/62500000000000) (95534768898771/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0936 ⟨(839/1024),(27228825588793/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(839/1024),(95534768898771/250000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (341/512) (176126255048799/500000000000000) (150254710445101/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0624 ⟨(341/512),(176126255048799/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(341/512),(150254710445101/500000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.lens (203/256) (421217562664121/1000000000000000) (367527781477649/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(203/256),(421217562664121/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(203/256),(367527781477649/1000000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (701/1024) (362276544442517/1000000000000000) (309991170064099/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0660 ⟨(701/1024),(362276544442517/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(701/1024),(309991170064099/1000000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.lens (785/1024) (203408745767339/500000000000000) (35317115773449/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0828 ⟨(785/1024),(203408745767339/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(785/1024),(35317115773449/100000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (1437/2048) (92881287004113/250000000000000) (31881317139531/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(1437/2048),(92881287004113/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1437/2048),(31881317139531/100000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.lens (1523/2048) (39431816145761/100000000000000) (170436169543129/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0780 ⟨(1523/2048),(39431816145761/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1523/2048),(170436169543129/500000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (1479/2048) (1913221547383/5000000000000) (164758280571531/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(1479/2048),(1913221547383/5000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1479/2048),(164758280571531/500000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.lens (787/1024) (81576541799323/200000000000000) (354226178787733/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0828 ⟨(787/1024),(81576541799323/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(787/1024),(354226178787733/1000000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (1441/2048) (372583125808281/1000000000000000) (15991348463307/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0696 ⟨(1441/2048),(372583125808281/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(1441/2048),(15991348463307/50000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.lens (1527/2048) (395380731258433/1000000000000000) (68382429733347/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0780 ⟨(1527/2048),(395380731258433/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1527/2048),(68382429733347/200000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.lens (1483/2048) (383704489549729/1000000000000000) (330542775526977/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(1483/2048),(383704489549729/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(1483/2048),(330542775526977/1000000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.lens (841/1024) (436732893053697/1000000000000000) (383231909807501/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0936 ⟨(841/1024),(436732893053697/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(841/1024),(383231909807501/1000000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (171/256) (44163354951817/125000000000000) (60300577058053/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0624 ⟨(171/256),(44163354951817/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(171/256),(60300577058053/200000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.lens (1629/2048) (422553078884967/1000000000000000) (368869768734429/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(1629/2048),(422553078884967/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(1629/2048),(368869768734429/1000000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (703/1024) (363332744898619/1000000000000000) (155497512725733/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0672 ⟨(703/1024),(363332744898619/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(703/1024),(155497512725733/500000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.lens (1687/2048) (438072849175363/1000000000000000) (24037502218031/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0948 ⟨(1687/2048),(438072849175363/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1665 ⟨(1687/2048),(24037502218031/62500000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (343/512) (354361363217089/1000000000000000) (30249742404767/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0636 ⟨(343/512),(354361363217089/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1345 ⟨(343/512),(30249742404767/100000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.lens (817/1024) (105972242528541/250000000000000) (185106974951691/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0888 ⟨(817/1024),(105972242528541/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1601 ⟨(817/1024),(185106974951691/500000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (705/1024) (72877829167877/200000000000000) (155999999436621/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0672 ⟨(705/1024),(72877829167877/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(705/1024),(155999999436621/500000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.lens (1579/2048) (409214554237753/1000000000000000) (355546823765317/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(1579/2048),(409214554237753/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(1579/2048),(355546823765317/1000000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (723/1024) (186952944231031/500000000000000) (80273961915167/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0708 ⟨(723/1024),(186952944231031/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(723/1024),(80273961915167/250000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.lens (383/512) (396709255060077/1000000000000000) (17160684612641/50000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(383/512),(396709255060077/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(383/512),(17160684612641/50000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (93/128) (385030015288399/1000000000000000) (331827246735447/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0744 ⟨(93/128),(385030015288399/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(93/128),(331827246735447/1000000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.lens (99/128) (410546760150287/1000000000000000) (356869554854563/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0840 ⟨(99/128),(410546760150287/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1537 ⟨(99/128),(356869554854563/1000000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (725/1024) (187482165877401/500000000000000) (64422452217187/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0708 ⟨(725/1024),(187482165877401/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1409 ⟨(725/1024),(64422452217187/200000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.lens (3/4) (397772324209287/1000000000000000) (344256358713393/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0792 ⟨(3/4),(397772324209287/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(3/4),(344256358713393/1000000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.lens (373/512) (77218135449889/200000000000000) (332856192357799/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0756 ⟨(373/512),(77218135449889/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay1473 ⟨(373/512),(332856192357799/1000000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitM (.leaf (w4, w5)) (.leaf (w6, w7)))) (.splitT (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))) (.splitM (.leaf (w12, w13)) (.leaf (w14, w15))))) (.splitM (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23)))) (.splitT (.splitM (.leaf (w24, w25)) (.leaf (w26, w27))) (.splitM (.leaf (w28, w29)) (.splitT (.leaf (w30, w31)) (.leaf (w32, w33))))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w34, w35)) (.splitT (.leaf (w36, w37)) (.leaf (w38, w39)))) (.splitM (.splitT (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitT (.leaf (w44, w45)) (.leaf (w46, w47))))) (.splitT (.splitM (.splitT (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitT (.leaf (w52, w53)) (.leaf (w54, w55)))) (.splitM (.splitT (.leaf (w56, w57)) (.leaf (w58, w59))) (.splitT (.leaf (w60, w61)) (.leaf (w62, w63)))))) (.splitM (.splitT (.splitM (.splitT (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitT (.leaf (w68, w69)) (.leaf (w70, w71)))) (.splitM (.splitT (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitT (.splitM (.leaf (w76, w77)) (.leaf (w78, w79))) (.splitM (.leaf (w80, w81)) (.leaf (w82, w83)))))) (.splitT (.splitM (.splitT (.leaf (w84, w85)) (.splitM (.leaf (w86, w87)) (.leaf (w88, w89)))) (.splitT (.splitM (.leaf (w90, w91)) (.leaf (w92, w93))) (.splitM (.leaf (w94, w95)) (.leaf (w96, w97))))) (.splitM (.splitT (.splitM (.leaf (w98, w99)) (.leaf (w100, w101))) (.splitM (.leaf (w102, w103)) (.leaf (w104, w105)))) (.splitT (.splitM (.leaf (w106, w107)) (.leaf (w108, w109))) (.splitM (.leaf (w110, w111)) (.leaf (w112, w113))))))))

private theorem verified_witnesses : tree_Lemma22Part0006.checkWitness ⟨(1247/6400),(511/2560),(51/200),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0006 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0006.AllLeaves (TimeAreaData Y) ⟨(1247/6400),(511/2560),(51/200),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0006 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0006
