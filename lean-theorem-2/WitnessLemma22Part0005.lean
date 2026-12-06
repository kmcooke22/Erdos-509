import WitnessEndpoint
import Lemma22Part0005
import DenseClockReplay0096
import DenseClockReplay0108
import DenseClockReplay0120
import DenseClockReplay0132
import DenseClockReplay0144
import DenseClockReplay0156
import DenseClockReplay0168
import DenseClockReplay0180
import DenseClockReplay0192
import DenseClockReplay0204
import DenseClockReplay0216
import DenseClockReplay0228
import DenseClockReplay0240
import DenseClockReplay0252
import DenseClockReplay0264
import DenseClockReplay0276
import DenseClockReplay0288
import DenseClockReplay0300
import DenseClockReplay2112
import DenseClockReplay2124
import DenseClockReplay2136
import DenseClockReplay2148
import DenseClockReplay2172
import DenseClockReplay2184
import DenseClockReplay2196
import DenseClockReplay2220
import DenseClockReplay2448
import DenseClockReplay2460
import LensAreaReplay0705
import LensAreaReplay0769
import LensAreaReplay0833
import LensAreaReplay0897
import LensAreaReplay0961
import LensAreaReplay2817
import LensAreaReplay2881
import LensAreaReplay2945
import LensAreaReplay3137
import LensAreaReplay3201
import TailReplay0000
import TailReplay0064
import TailReplay0128
import TailReplay0192
import TailReplay0256
import TailReplay0960
import TailReplay1024
import TailReplay1088
import TailReplay1152
import TailReplay1728
import TailReplay1792
import TailReplay1856
import TailReplay2176
import TailReplay2240
import TailReplay2304
import TailReplay3136
import TailReplay3392

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (1247/260) (636115395051357349/250000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(1247/260),(636115395051357349/250000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (767/2048) (24588758636341/125000000000000) (161980917772229/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(767/2048),(24588758636341/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0705 ⟨(767/2048),(161980917772229/1000000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (1247/456) (8241867755843451/200000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(1247/456),(8241867755843451/200000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (791/2048) (202906010124127/1000000000000000) (83626281604931/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0108 ⟨(791/2048),(202906010124127/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(791/2048),(83626281604931/500000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (10037/2080) (337270962812434761/125000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(10037/2080),(337270962812434761/125000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (193/512) (198000581913563/1000000000000000) (16307761500899/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(193/512),(198000581913563/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(193/512),(16307761500899/100000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (10037/3648) (42610805976311717/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(10037/3648),(42610805976311717/1000000000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.lens (199/512) (25524663342927/125000000000000) (33670647032991/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0108 ⟨(199/512),(25524663342927/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(199/512),(33670647032991/200000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (1247/848) (411051342494581/125000000000000) (fun _ h ht => soundTailReplay2176 h ht ⟨(1247/848),(411051342494581/125000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (817/2048) (209622583581881/1000000000000000) (86492681405459/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(817/2048),(209622583581881/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(817/2048),(86492681405459/500000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (5049/1040) (2861158921575676157/1000000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(5049/1040),(2861158921575676157/1000000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.lens (97/256) (199033108179417/1000000000000000) (163955560461923/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(97/256),(199033108179417/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(97/256),(163955560461923/1000000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (1683/608) (11014983737536703/250000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(1683/608),(11014983737536703/250000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (801/2048) (41097753971593/200000000000000) (169454752757127/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(801/2048),(41097753971593/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(801/2048),(169454752757127/1000000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (10159/2080) (606799226521664659/200000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(10159/2080),(606799226521664659/200000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (781/2048) (200323911946791/1000000000000000) (41263432978403/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0096 ⟨(781/2048),(200323911946791/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(781/2048),(41263432978403/250000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (10159/3648) (4555834660556201/100000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(10159/3648),(4555834660556201/100000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (403/1024) (6461887517981/31250000000000) (170557122079947/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(403/1024),(6461887517981/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(403/1024),(170557122079947/1000000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (5049/3392) (3408837661420827/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(5049/3392),(3408837661420827/1000000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.lens (827/2048) (212207104857579/1000000000000000) (3503930245777/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(827/2048),(212207104857579/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(827/2048),(3503930245777/20000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (10159/6784) (3470694999698969/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(10159/6784),(3470694999698969/1000000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (13/32) (42699925002287/200000000000000) (176303409445857/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(13/32),(42699925002287/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(13/32),(176303409445857/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (43/36) (59161732329729/31250000000000) (fun _ h ht => soundTailReplay1728 h ht ⟨(43/36),(59161732329729/31250000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.lens (437/1024) (224363792372263/1000000000000000) (46409271128787/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0168 ⟨(437/1024),(224363792372263/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(437/1024),(46409271128787/250000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (1247/1240) (648891209949833/500000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(1247/1240),(648891209949833/500000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (453/1024) (58162482038513/250000000000000) (192792897980067/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(453/1024),(58162482038513/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(453/1024),(192792897980067/1000000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (10037/8352) (1921032540575349/1000000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(10037/8352),(1921032540575349/1000000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (55/128) (14119803755927/62500000000000) (186975808488001/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0180 ⟨(55/128),(14119803755927/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(55/128),(186975808488001/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (10037/9920) (656920799527671/500000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(10037/9920),(656920799527671/500000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (57/128) (117102220657259/500000000000000) (48534761722651/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(57/128),(117102220657259/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(57/128),(48534761722651/250000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.lens (1597/1024) (27130682519411/31250000000000) (985831427695807/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2448 ⟨(1597/1024),(27130682519411/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(1597/1024),(985831427695807/1000000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (235/512) (241462533378633/1000000000000000) (100220065033861/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(235/512),(241462533378633/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(235/512),(100220065033861/500000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.lens (1425/1024) (764034786946397/1000000000000000) (195232678279/244140625000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2112 ⟨(1425/1024),(764034786946397/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(1425/1024),(195232678279/244140625000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (977/2048) (251063184251713/1000000000000000) (52204048180163/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(977/2048),(251063184251713/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(977/2048),(52204048180163/250000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.lens (3211/2048) (873455220559513/1000000000000000) (498142006699807/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2460 ⟨(3211/2048),(873455220559513/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3201 ⟨(3211/2048),(498142006699807/500000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.lens (473/1024) (243018643515943/1000000000000000) (201794516428951/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(473/1024),(243018643515943/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(473/1024),(201794516428951/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.lens (2865/2048) (96060262825297/125000000000000) (806911640140027/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2124 ⟨(2865/2048),(96060262825297/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2865/2048),(806911640140027/1000000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (983/2048) (252621104536053/1000000000000000) (52544989868157/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(983/2048),(252621104536053/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(983/2048),(52544989868157/250000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (561/464) (1949299549634173/1000000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(561/464),(1949299549634173/1000000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.lens (885/2048) (113605643454447/500000000000000) (47023114125817/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0180 ⟨(885/2048),(113605643454447/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(885/2048),(47023114125817/250000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (5049/4960) (1330099499684817/1000000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(5049/4960),(1330099499684817/1000000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (917/2048) (117750040316381/500000000000000) (39052385508569/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(917/2048),(117750040316381/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(917/2048),(39052385508569/200000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (10159/8352) (247247811655103/125000000000000) (fun _ h ht => soundTailReplay1792 h ht ⟨(10159/8352),(247247811655103/125000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (445/1024) (45701180023939/200000000000000) (189210061045477/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0180 ⟨(445/1024),(45701180023939/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(445/1024),(189210061045477/1000000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (10159/9920) (1346558580831843/1000000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(10159/9920),(1346558580831843/1000000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (923/2048) (29631887942253/125000000000000) (39322140380589/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0204 ⟨(923/2048),(29631887942253/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(923/2048),(39322140380589/200000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (5049/5744) (1007402273372779/1000000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(5049/5744),(1007402273372779/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (119/256) (244575042056999/1000000000000000) (50787598560511/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(119/256),(244575042056999/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(119/256),(50787598560511/250000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.lens (2881/2048) (773234687639893/1000000000000000) (407355372938153/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2136 ⟨(2881/2048),(773234687639893/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2881/2048),(407355372938153/500000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.lens (989/2048) (254179325501363/1000000000000000) (211545288860333/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0276 ⟨(989/2048),(254179325501363/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(989/2048),(211545288860333/1000000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (10159/11488) (203631533980023/200000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(10159/11488),(203631533980023/200000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.lens (957/2048) (30734032822517/125000000000000) (204281439973197/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0240 ⟨(957/2048),(30734032822517/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(957/2048),(204281439973197/1000000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.lens (2897/2048) (777996434628219/1000000000000000) (164518350597963/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2148 ⟨(2897/2048),(777996434628219/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2897/2048),(164518350597963/200000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.lens (995/2048) (255737849149753/1000000000000000) (106456096288581/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0276 ⟨(995/2048),(255737849149753/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(995/2048),(106456096288581/500000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (511/104) (804318528347655887/250000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(511/104),(804318528347655887/250000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.lens (393/1024) (50403719723417/250000000000000) (83076365406849/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0108 ⟨(393/1024),(50403719723417/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(393/1024),(83076365406849/500000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (2555/912) (11776929242978917/250000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(2555/912),(11776929242978917/250000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (405/1024) (25976728321061/125000000000000) (42859908722267/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(405/1024),(25976728321061/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(405/1024),(42859908722267/250000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (10281/2080) (3411623571120077497/1000000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(10281/2080),(3411623571120077497/1000000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (395/1024) (101323885341157/500000000000000) (33406505952029/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0108 ⟨(395/1024),(101323885341157/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(395/1024),(33406505952029/200000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (3427/1216) (48709779077785823/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(3427/1216),(48709779077785823/1000000000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (815/2048) (209105761766117/1000000000000000) (172543552732547/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0120 ⟨(815/2048),(209105761766117/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(815/2048),(172543552732547/1000000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (2555/1696) (1766837405791079/500000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(2555/1696),(1766837405791079/500000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (837/2048) (26849039957807/125000000000000) (35482239293091/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(837/2048),(26849039957807/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(837/2048),(35482239293091/200000000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (10281/6784) (3597797465664149/1000000000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(10281/6784),(3597797465664149/1000000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.lens (421/1024) (6752662185221/31250000000000) (89259939777973/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(421/1024),(6752662185221/31250000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(421/1024),(89259939777973/500000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (5171/1040) (452214164103187817/125000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(5171/1040),(452214164103187817/125000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.lens (795/2048) (637309481673/3125000000000) (42033258329423/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0108 ⟨(795/2048),(637309481673/3125000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(795/2048),(42033258329423/250000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (5171/1824) (25183162444713593/500000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(5171/1824),(25183162444713593/500000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.lens (205/512) (4207957353487/20000000000000) (43412084862941/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(205/512),(4207957353487/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(205/512),(43412084862941/250000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (10403/2080) (3836252546906254401/1000000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(10403/2080),(3836252546906254401/1000000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.lens (25/64) (102615231931143/500000000000000) (84617190647729/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0108 ⟨(25/64),(102615231931143/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(25/64),(84617190647729/500000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (10403/3648) (52079207315153629/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(10403/3648),(52079207315153629/1000000000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (825/2048) (1058450727027/5000000000000) (6990160048001/40000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0132 ⟨(825/2048),(1058450727027/5000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0769 ⟨(825/2048),(6990160048001/40000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (5171/3392) (228942731259413/62500000000000) (fun _ h ht => soundTailReplay2240 h ht ⟨(5171/3392),(228942731259413/62500000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (847/2048) (217378236922977/1000000000000000) (22453683117761/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0144 ⟨(847/2048),(217378236922977/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(847/2048),(22453683117761/125000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (10403/6784) (3729554629566151/1000000000000000) (fun _ h ht => soundTailReplay2304 h ht ⟨(10403/6784),(3729554629566151/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (213/512) (21867146176913/100000000000000) (180739958865227/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0156 ⟨(213/512),(21867146176913/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(213/512),(180739958865227/1000000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (2555/2088) (2007087491658957/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(2555/2088),(2007087491658957/1000000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (7/16) (230059683607821/1000000000000000) (95276229054619/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(7/16),(230059683607821/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0833 ⟨(7/16),(95276229054619/500000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (511/496) (681610665984587/500000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(511/496),(681610665984587/500000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.lens (29/64) (238351170398553/1000000000000000) (98867893076759/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0216 ⟨(29/64),(238351170398553/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(29/64),(98867893076759/500000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (3427/2784) (2036620755208769/1000000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(3427/2784),(2036620755208769/1000000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.lens (901/2048) (46270942174359/200000000000000) (191672189526599/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0192 ⟨(901/2048),(46270942174359/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(901/2048),(191672189526599/1000000000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (10281/9920) (690045136687551/500000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(10281/9920),(690045136687551/500000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.lens (467/1024) (29988338708143/125000000000000) (24885902970193/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0216 ⟨(467/1024),(29988338708143/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(467/1024),(24885902970193/125000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (2555/2872) (1029027894989503/1000000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(2555/2872),(1029027894989503/1000000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.lens (963/2048) (15464324688359/62500000000000) (51410020462161/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(963/2048),(15464324688359/62500000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(963/2048),(51410020462161/250000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.lens (2913/2048) (156553488765839/200000000000000) (166111233689471/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2172 ⟨(2913/2048),(156553488765839/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2913/2048),(166111233689471/200000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (1001/2048) (128648338743261/500000000000000) (214280682359391/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0288 ⟨(1001/2048),(128648338743261/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1001/2048),(214280682359391/1000000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (10281/11488) (1040014174592831/1000000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(10281/11488),(1040014174592831/1000000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (969/2048) (248986421477377/1000000000000000) (20700024768679/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0252 ⟨(969/2048),(248986421477377/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(969/2048),(20700024768679/100000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.lens (183/128) (98406095896433/125000000000000) (419049964648711/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2184 ⟨(183/128),(98406095896433/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(183/128),(419049964648711/500000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (1007/2048) (25885581252019/100000000000000) (107825384993277/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0288 ⟨(1007/2048),(25885581252019/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1007/2048),(107825384993277/500000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (5171/4176) (16532708684737/8000000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(5171/4176),(16532708684737/8000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.tail (5171/4960) (69858397825733/50000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(5171/4960),(69858397825733/50000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.lens (939/2048) (60300802397317/250000000000000) (200214543208957/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(939/2048),(60300802397317/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(939/2048),(200214543208957/1000000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.tail (10403/8352) (65531168038663/31250000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(10403/8352),(65531168038663/31250000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (10403/9920) (707228482212767/500000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(10403/9920),(707228482212767/500000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.lens (945/2048) (242759271851861/1000000000000000) (201568682103981/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0228 ⟨(945/2048),(242759271851861/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0897 ⟨(945/2048),(201568682103981/1000000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (5171/5744) (525558873875349/500000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(5171/5744),(525558873875349/500000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.lens (487/1024) (62571084060029/250000000000000) (13008430730657/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(487/1024),(62571084060029/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(487/1024),(13008430730657/62500000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.lens (23/16) (396019005937411/500000000000000) (84623036361711/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2196 ⟨(23/16),(396019005937411/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(23/16),(84623036361711/100000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.lens (1013/2048) (260415256262513/1000000000000000) (27127808410227/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(1013/2048),(260415256262513/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(1013/2048),(27127808410227/125000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.tail (10403/11488) (531169933366077/500000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(10403/11488),(531169933366077/500000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (245/512) (25184210693377/100000000000000) (104748940748173/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0264 ⟨(245/512),(25184210693377/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(245/512),(104748940748173/500000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.lens (2959/2048) (199134153210559/250000000000000) (213483141823839/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2220 ⟨(2959/2048),(199134153210559/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2959/2048),(213483141823839/250000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (509/1024) (130857514993601/500000000000000) (54541696632257/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay0300 ⟨(509/1024),(130857514993601/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay0961 ⟨(509/1024),(54541696632257/250000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w0, w1)) (.leaf (w2, w3))) (.splitM (.leaf (w4, w5)) (.leaf (w6, w7)))) (.leaf (w8, w9))) (.splitM (.splitT (.splitM (.leaf (w10, w11)) (.leaf (w12, w13))) (.splitM (.leaf (w14, w15)) (.leaf (w16, w17)))) (.splitT (.leaf (w18, w19)) (.leaf (w20, w21))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w22, w23)) (.leaf (w24, w25))) (.splitM (.leaf (w26, w27)) (.leaf (w28, w29)))) (.splitT (.splitM (.leaf (w30, w31)) (.leaf (w32, w33))) (.splitM (.leaf (w34, w35)) (.leaf (w36, w37))))) (.splitM (.splitT (.splitM (.leaf (w38, w39)) (.leaf (w40, w41))) (.splitM (.leaf (w42, w43)) (.leaf (w44, w45)))) (.splitT (.splitM (.leaf (w46, w47)) (.leaf (w48, w49))) (.splitM (.leaf (w50, w51)) (.leaf (w52, w53))))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (w54, w55)) (.leaf (w56, w57))) (.splitM (.leaf (w58, w59)) (.leaf (w60, w61)))) (.splitT (.leaf (w62, w63)) (.leaf (w64, w65)))) (.splitM (.splitT (.splitM (.leaf (w66, w67)) (.leaf (w68, w69))) (.splitM (.leaf (w70, w71)) (.leaf (w72, w73)))) (.splitT (.leaf (w74, w75)) (.leaf (w76, w77))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w78, w79)) (.leaf (w80, w81))) (.splitM (.leaf (w82, w83)) (.leaf (w84, w85)))) (.splitT (.splitM (.leaf (w86, w87)) (.leaf (w88, w89))) (.splitM (.leaf (w90, w91)) (.leaf (w92, w93))))) (.splitM (.splitT (.splitM (.leaf (w94, w25)) (.leaf (w95, w96))) (.splitM (.leaf (w97, w29)) (.leaf (w98, w99)))) (.splitT (.splitM (.leaf (w100, w101)) (.leaf (w102, w103))) (.splitM (.leaf (w104, w105)) (.leaf (w106, w107)))))))

private theorem verified_witnesses : tree_Lemma22Part0005.checkWitness ⟨(1247/6400),(327/1600),(1/100),(51/200)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0005 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0005.AllLeaves (TimeAreaData Y) ⟨(1247/6400),(327/1600),(1/100),(51/200)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0005 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0005
