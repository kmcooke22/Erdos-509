import WitnessEndpoint
import Lemma22Part0260
import DenseClockReplay1728
import DenseClockReplay1740
import DenseClockReplay1752
import DenseClockReplay1764
import DenseClockReplay1776
import DenseClockReplay1800
import DenseClockReplay1812
import DenseClockReplay1836
import DenseClockReplay1848
import DenseClockReplay1860
import DenseClockReplay1884
import DenseClockReplay1896
import DenseClockReplay1956
import DenseClockReplay1968
import DenseClockReplay1992
import DenseClockReplay2016
import DenseClockReplay2028
import DenseClockReplay2052
import DenseClockReplay2064
import DenseClockReplay2088
import DenseClockReplay2100
import DenseClockReplay2124
import DenseClockReplay2136
import DenseClockReplay2160
import DenseClockReplay2172
import DenseClockReplay2196
import DenseClockReplay2208
import DenseClockReplay2232
import DenseClockReplay2352
import DenseClockReplay2364
import DenseClockReplay2388
import DenseClockReplay2400
import DenseClockReplay2424
import DenseClockReplay2448
import LensAreaReplay2433
import LensAreaReplay2497
import LensAreaReplay2561
import LensAreaReplay2625
import LensAreaReplay2689
import LensAreaReplay2753
import LensAreaReplay2817
import LensAreaReplay2881
import LensAreaReplay2945
import LensAreaReplay3073
import LensAreaReplay3137
import TailReplay0000
import TailReplay0064
import TailReplay0128
import TailReplay0192
import TailReplay0256
import TailReplay0320
import TailReplay0384
import TailReplay0448
import TailReplay0896
import TailReplay0960
import TailReplay1024
import TailReplay1088
import TailReplay1152
import TailReplay1216
import TailReplay1280
import TailReplay1344
import TailReplay1408
import TailReplay1472
import TailReplay1856
import TailReplay1920
import TailReplay1984
import TailReplay2048
import TailReplay2112
import TailReplay2368
import TailReplay2432
import TailReplay2496
import TailReplay2560
import TailReplay3008
import TailReplay3072
import TailReplay3136
import TailReplay3392
import TailReplay3456

set_option maxRecDepth 24000
set_option maxHeartbeats 35000000
namespace Lemniscate22

private def w0 := EndpointWitness.tail (499/204) (23139092824122509/1000000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(499/204),(23139092824122509/1000000000000000)⟩ (by decide +kernel))
private def w1 := EndpointWitness.lens (337/256) (143763554836883/200000000000000) (729176582619551/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1956 ⟨(337/256),(143763554836883/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(337/256),(729176582619551/1000000000000000)⟩ (by decide +kernel))
private def w2 := EndpointWitness.tail (8045/3264) (12010169961053289/500000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(8045/3264),(12010169961053289/500000000000000)⟩ (by decide +kernel))
private def w3 := EndpointWitness.lens (2715/2048) (724354374560839/1000000000000000) (184379539846111/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1968 ⟨(2715/2048),(724354374560839/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(2715/2048),(184379539846111/250000000000000)⟩ (by decide +kernel))
private def w4 := EndpointWitness.tail (499/302) (4730365234143879/1000000000000000) (fun _ h ht => soundTailReplay2368 h ht ⟨(499/302),(4730365234143879/1000000000000000)⟩ (by decide +kernel))
private def w5 := EndpointWitness.lens (3093/2048) (418555716190953/500000000000000) (463200288421761/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2352 ⟨(3093/2048),(418555716190953/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3093/2048),(463200288421761/500000000000000)⟩ (by decide +kernel))
private def w6 := EndpointWitness.tail (499/400) (131569234504141/62500000000000) (fun _ h ht => soundTailReplay1856 h ht ⟨(499/400),(131569234504141/62500000000000)⟩ (by decide +kernel))
private def w7 := EndpointWitness.tail (499/498) (51535050727807/40000000000000) (fun _ h ht => soundTailReplay0896 h ht ⟨(499/498),(51535050727807/40000000000000)⟩ (by decide +kernel))
private def w8 := EndpointWitness.tail (8045/4832) (4851319648506743/1000000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(8045/4832),(4851319648506743/1000000000000000)⟩ (by decide +kernel))
private def w9 := EndpointWitness.lens (1557/1024) (843535834705551/1000000000000000) (469197882369179/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2364 ⟨(1557/1024),(843535834705551/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(1557/1024),(469197882369179/500000000000000)⟩ (by decide +kernel))
private def w10 := EndpointWitness.tail (1609/1280) (2145621286407993/1000000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(1609/1280),(2145621286407993/1000000000000000)⟩ (by decide +kernel))
private def w11 := EndpointWitness.tail (8045/7968) (1308254706334579/1000000000000000) (fun _ h ht => soundTailReplay0960 h ht ⟨(8045/7968),(1308254706334579/1000000000000000)⟩ (by decide +kernel))
private def w12 := EndpointWitness.tail (1351/544) (24935149115787657/1000000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(1351/544),(24935149115787657/1000000000000000)⟩ (by decide +kernel))
private def w13 := EndpointWitness.lens (1367/1024) (729902523622857/1000000000000000) (149191140406679/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1992 ⟨(1367/1024),(729902523622857/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2689 ⟨(1367/1024),(149191140406679/200000000000000)⟩ (by decide +kernel))
private def w14 := EndpointWitness.tail (8167/3264) (25884798609962371/1000000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(8167/3264),(25884798609962371/1000000000000000)⟩ (by decide +kernel))
private def w15 := EndpointWitness.lens (2753/2048) (73546236999169/100000000000000) (754491233188251/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2016 ⟨(2753/2048),(73546236999169/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2753/2048),(754491233188251/1000000000000000)⟩ (by decide +kernel))
private def w16 := EndpointWitness.tail (4053/2416) (1243841710261043/250000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(4053/2416),(1243841710261043/250000000000000)⟩ (by decide +kernel))
private def w17 := EndpointWitness.lens (3135/2048) (849978763848947/1000000000000000) (475288159709853/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2388 ⟨(3135/2048),(849978763848947/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3073 ⟨(3135/2048),(475288159709853/500000000000000)⟩ (by decide +kernel))
private def w18 := EndpointWitness.tail (4053/3200) (2186914517876041/1000000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(4053/3200),(2186914517876041/1000000000000000)⟩ (by decide +kernel))
private def w19 := EndpointWitness.tail (1351/1328) (664219925070561/500000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(1351/1328),(664219925070561/500000000000000)⟩ (by decide +kernel))
private def w20 := EndpointWitness.tail (8167/4832) (5102585893424133/1000000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(8167/4832),(5102585893424133/1000000000000000)⟩ (by decide +kernel))
private def w21 := EndpointWitness.lens (3155/2048) (856132361791203/1000000000000000) (962353551795911/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2400 ⟨(3155/2048),(856132361791203/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3155/2048),(962353551795911/1000000000000000)⟩ (by decide +kernel))
private def w22 := EndpointWitness.tail (8167/6400) (1114501226007033/500000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(8167/6400),(1114501226007033/500000000000000)⟩ (by decide +kernel))
private def w23 := EndpointWitness.tail (8167/7968) (1348936431795751/1000000000000000) (fun _ h ht => soundTailReplay1024 h ht ⟨(8167/7968),(1348936431795751/1000000000000000)⟩ (by decide +kernel))
private def w24 := EndpointWitness.tail (121/48) (2687061528956667/100000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(121/48),(2687061528956667/100000000000000)⟩ (by decide +kernel))
private def w25 := EndpointWitness.lens (2771/2048) (740740519423429/1000000000000000) (381334896451311/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2028 ⟨(2771/2048),(740740519423429/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2771/2048),(381334896451311/500000000000000)⟩ (by decide +kernel))
private def w26 := EndpointWitness.tail (8289/1696) (3053765827095112263/1000000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(8289/1696),(3053765827095112263/1000000000000000)⟩ (by decide +kernel))
private def w27 := EndpointWitness.lens (2471/2048) (32704063538301/50000000000000) (637042833968747/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1728 ⟨(2471/2048),(32704063538301/50000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2471/2048),(637042833968747/1000000000000000)⟩ (by decide +kernel))
private def w28 := EndpointWitness.tail (16639/3392) (3165599672229217143/1000000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(16639/3392),(3165599672229217143/1000000000000000)⟩ (by decide +kernel))
private def w29 := EndpointWitness.lens (2479/2048) (164089540841623/250000000000000) (160031367921087/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1740 ⟨(2479/2048),(164089540841623/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(2479/2048),(160031367921087/250000000000000)⟩ (by decide +kernel))
private def w30 := EndpointWitness.tail (2763/1088) (13946988286824171/500000000000000) (fun _ h ht => soundTailReplay3008 h ht ⟨(2763/1088),(13946988286824171/500000000000000)⟩ (by decide +kernel))
private def w31 := EndpointWitness.lens (1395/1024) (93290447380459/125000000000000) (77140214294683/100000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2052 ⟨(1395/1024),(93290447380459/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(1395/1024),(77140214294683/100000000000000)⟩ (by decide +kernel))
private def w32 := EndpointWitness.tail (2057/1208) (81766529834621/15625000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(2057/1208),(81766529834621/15625000000000)⟩ (by decide +kernel))
private def w33 := EndpointWitness.lens (397/256) (3450449023819/4000000000000) (487454957715029/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2424 ⟨(397/256),(3450449023819/4000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(397/256),(487454957715029/500000000000000)⟩ (by decide +kernel))
private def w34 := EndpointWitness.tail (2057/1600) (90876015326107/40000000000000) (fun _ h ht => soundTailReplay1920 h ht ⟨(2057/1600),(90876015326107/40000000000000)⟩ (by decide +kernel))
private def w35 := EndpointWitness.tail (2057/1992) (1369749256492533/1000000000000000) (fun _ h ht => soundTailReplay1088 h ht ⟨(2057/1992),(1369749256492533/1000000000000000)⟩ (by decide +kernel))
private def w36 := EndpointWitness.tail (8289/4832) (1341716516648469/250000000000000) (fun _ h ht => soundTailReplay2432 h ht ⟨(8289/4832),(1341716516648469/250000000000000)⟩ (by decide +kernel))
private def w37 := EndpointWitness.lens (3197/2048) (217277874882199/250000000000000) (493833094333649/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2448 ⟨(3197/2048),(217277874882199/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay3137 ⟨(3197/2048),(493833094333649/500000000000000)⟩ (by decide +kernel))
private def w38 := EndpointWitness.tail (8289/6400) (463124779993441/200000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(8289/6400),(463124779993441/200000000000000)⟩ (by decide +kernel))
private def w39 := EndpointWitness.tail (2763/2656) (347720800891293/250000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(2763/2656),(347720800891293/250000000000000)⟩ (by decide +kernel))
private def w40 := EndpointWitness.tail (4175/848) (164076452685143409/50000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(4175/848),(164076452685143409/50000000000000)⟩ (by decide +kernel))
private def w41 := EndpointWitness.lens (311/256) (329460878427251/500000000000000) (321804620243363/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1752 ⟨(311/256),(329460878427251/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2433 ⟨(311/256),(321804620243363/500000000000000)⟩ (by decide +kernel))
private def w42 := EndpointWitness.tail (4175/1632) (14478156169973311/500000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(4175/1632),(14478156169973311/500000000000000)⟩ (by decide +kernel))
private def w43 := EndpointWitness.lens (2809/2048) (751918786091047/1000000000000000) (15604774933343/20000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2064 ⟨(2809/2048),(751918786091047/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2753 ⟨(2809/2048),(15604774933343/20000000000000)⟩ (by decide +kernel))
private def w44 := EndpointWitness.tail (8411/1696) (881569964758838749/250000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(8411/1696),(881569964758838749/250000000000000)⟩ (by decide +kernel))
private def w45 := EndpointWitness.lens (313/256) (165871189780783/250000000000000) (649844397689483/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1764 ⟨(313/256),(165871189780783/250000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(313/256),(649844397689483/1000000000000000)⟩ (by decide +kernel))
private def w46 := EndpointWitness.tail (8411/3264) (30059106922770507/1000000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(8411/3264),(30059106922770507/1000000000000000)⟩ (by decide +kernel))
private def w47 := EndpointWitness.lens (2827/2048) (151446171204951/200000000000000) (788708457544657/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2088 ⟨(2827/2048),(151446171204951/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(2827/2048),(788708457544657/1000000000000000)⟩ (by decide +kernel))
private def w48 := EndpointWitness.tail (4175/2416) (1376023917341511/250000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(4175/2416),(1376023917341511/250000000000000)⟩ (by decide +kernel))
private def w49 := EndpointWitness.tail (4175/4768) (40025009563863/40000000000000) (fun _ h ht => soundTailReplay0000 h ht ⟨(4175/4768),(40025009563863/40000000000000)⟩ (by decide +kernel))
private def w50 := EndpointWitness.tail (167/128) (2360188891142497/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(167/128),(2360188891142497/1000000000000000)⟩ (by decide +kernel))
private def w51 := EndpointWitness.tail (4175/3984) (35308580690773/25000000000000) (fun _ h ht => soundTailReplay1152 h ht ⟨(4175/3984),(35308580690773/25000000000000)⟩ (by decide +kernel))
private def w52 := EndpointWitness.tail (8411/4832) (1411208550838729/250000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(8411/4832),(1411208550838729/250000000000000)⟩ (by decide +kernel))
private def w53 := EndpointWitness.tail (8411/9536) (1013509102251133/1000000000000000) (fun _ h ht => soundTailReplay0064 h ht ⟨(8411/9536),(1013509102251133/1000000000000000)⟩ (by decide +kernel))
private def w54 := EndpointWitness.tail (8411/6400) (481122310229337/200000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(8411/6400),(481122310229337/200000000000000)⟩ (by decide +kernel))
private def w55 := EndpointWitness.tail (8411/7968) (717067179876063/500000000000000) (fun _ h ht => soundTailReplay1216 h ht ⟨(8411/7968),(717067179876063/500000000000000)⟩ (by decide +kernel))
private def w56 := EndpointWitness.tail (1059/212) (3789285251095835431/1000000000000000) (fun _ h ht => soundTailReplay3392 h ht ⟨(1059/212),(3789285251095835431/1000000000000000)⟩ (by decide +kernel))
private def w57 := EndpointWitness.lens (2521/2048) (668340739467121/1000000000000000) (131305746535867/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1776 ⟨(2521/2048),(668340739467121/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2521/2048),(131305746535867/200000000000000)⟩ (by decide +kernel))
private def w58 := EndpointWitness.tail (353/136) (15601950593481727/500000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(353/136),(15601950593481727/500000000000000)⟩ (by decide +kernel))
private def w59 := EndpointWitness.lens (1423/1024) (76285017106457/100000000000000) (199438636413451/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2100 ⟨(1423/1024),(76285017106457/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(1423/1024),(199438636413451/250000000000000)⟩ (by decide +kernel))
private def w60 := EndpointWitness.tail (161/32) (254494171055740559/62500000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(161/32),(254494171055740559/62500000000000)⟩ (by decide +kernel))
private def w61 := EndpointWitness.lens (1269/1024) (673204836541003/1000000000000000) (165818859084517/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1800 ⟨(1269/1024),(673204836541003/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(1269/1024),(165818859084517/250000000000000)⟩ (by decide +kernel))
private def w62 := EndpointWitness.tail (8533/3264) (8098073670214361/250000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(8533/3264),(8098073670214361/250000000000000)⟩ (by decide +kernel))
private def w63 := EndpointWitness.lens (179/128) (768185367975577/1000000000000000) (50401680099383/62500000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2124 ⟨(179/128),(768185367975577/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2817 ⟨(179/128),(50401680099383/62500000000000)⟩ (by decide +kernel))
private def w64 := EndpointWitness.tail (1059/604) (5789171391171629/1000000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(1059/604),(5789171391171629/1000000000000000)⟩ (by decide +kernel))
private def w65 := EndpointWitness.tail (1059/1192) (1026558855614433/1000000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(1059/1192),(1026558855614433/1000000000000000)⟩ (by decide +kernel))
private def w66 := EndpointWitness.tail (1059/800) (2451908386116109/1000000000000000) (fun _ h ht => soundTailReplay1984 h ht ⟨(1059/800),(2451908386116109/1000000000000000)⟩ (by decide +kernel))
private def w67 := EndpointWitness.tail (353/332) (1456261708615717/1000000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(353/332),(1456261708615717/1000000000000000)⟩ (by decide +kernel))
private def w68 := EndpointWitness.tail (8533/4832) (1484299812403759/250000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(8533/4832),(1484299812403759/250000000000000)⟩ (by decide +kernel))
private def w69 := EndpointWitness.tail (8533/9536) (1039776635157729/1000000000000000) (fun _ h ht => soundTailReplay0128 h ht ⟨(8533/9536),(1039776635157729/1000000000000000)⟩ (by decide +kernel))
private def w70 := EndpointWitness.tail (8533/6400) (1249548109926729/500000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(8533/6400),(1249548109926729/500000000000000)⟩ (by decide +kernel))
private def w71 := EndpointWitness.tail (8533/7968) (1478730461730871/1000000000000000) (fun _ h ht => soundTailReplay1280 h ht ⟨(8533/7968),(1478730461730871/1000000000000000)⟩ (by decide +kernel))
private def w72 := EndpointWitness.tail (4297/848) (136737730330794733/31250000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(4297/848),(136737730330794733/31250000000000)⟩ (by decide +kernel))
private def w73 := EndpointWitness.lens (2555/2048) (339038571698083/500000000000000) (167521409802501/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1812 ⟨(2555/2048),(339038571698083/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2497 ⟨(2555/2048),(167521409802501/250000000000000)⟩ (by decide +kernel))
private def w74 := EndpointWitness.tail (4297/1632) (16812973935609487/500000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(4297/1632),(16812973935609487/500000000000000)⟩ (by decide +kernel))
private def w75 := EndpointWitness.lens (2883/2048) (386914701462443/500000000000000) (163138272439717/200000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2136 ⟨(2883/2048),(386914701462443/500000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2883/2048),(163138272439717/200000000000000)⟩ (by decide +kernel))
private def w76 := EndpointWitness.tail (8655/1696) (4701959327323732227/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(8655/1696),(4701959327323732227/1000000000000000)⟩ (by decide +kernel))
private def w77 := EndpointWitness.lens (643/512) (136591550828517/200000000000000) (338480247930069/500000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1836 ⟨(643/512),(136591550828517/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(643/512),(338480247930069/500000000000000)⟩ (by decide +kernel))
private def w78 := EndpointWitness.tail (2885/1088) (4363323057914371/125000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(2885/1088),(4363323057914371/125000000000000)⟩ (by decide +kernel))
private def w79 := EndpointWitness.lens (2901/2048) (77918831465249/100000000000000) (824574977721869/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2160 ⟨(2901/2048),(77918831465249/100000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(2901/2048),(824574977721869/1000000000000000)⟩ (by decide +kernel))
private def w80 := EndpointWitness.tail (4297/2416) (1522253037083397/250000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(4297/2416),(1522253037083397/250000000000000)⟩ (by decide +kernel))
private def w81 := EndpointWitness.tail (4297/4768) (526582302177321/500000000000000) (fun _ h ht => soundTailReplay0192 h ht ⟨(4297/4768),(526582302177321/500000000000000)⟩ (by decide +kernel))
private def w82 := EndpointWitness.tail (4297/3200) (2547192199941397/1000000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(4297/3200),(2547192199941397/1000000000000000)⟩ (by decide +kernel))
private def w83 := EndpointWitness.tail (4297/3984) (93846617915323/62500000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(4297/3984),(93846617915323/62500000000000)⟩ (by decide +kernel))
private def w84 := EndpointWitness.tail (8655/4832) (312235343499361/50000000000000) (fun _ h ht => soundTailReplay2496 h ht ⟨(8655/4832),(312235343499361/50000000000000)⟩ (by decide +kernel))
private def w85 := EndpointWitness.tail (8655/9536) (266681238633819/250000000000000) (fun _ h ht => soundTailReplay0256 h ht ⟨(8655/9536),(266681238633819/250000000000000)⟩ (by decide +kernel))
private def w86 := EndpointWitness.tail (1731/1280) (2596213803973799/1000000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(1731/1280),(2596213803973799/1000000000000000)⟩ (by decide +kernel))
private def w87 := EndpointWitness.tail (2885/2656) (1524713332179511/1000000000000000) (fun _ h ht => soundTailReplay1344 h ht ⟨(2885/2656),(1524713332179511/1000000000000000)⟩ (by decide +kernel))
private def w88 := EndpointWitness.tail (2179/424) (5052652041960747377/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(2179/424),(5052652041960747377/1000000000000000)⟩ (by decide +kernel))
private def w89 := EndpointWitness.lens (647/512) (687558940935257/1000000000000000) (683491065834069/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1848 ⟨(647/512),(687558940935257/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(647/512),(683491065834069/1000000000000000)⟩ (by decide +kernel))
private def w90 := EndpointWitness.tail (2179/816) (18117996904667851/500000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(2179/816),(18117996904667851/500000000000000)⟩ (by decide +kernel))
private def w91 := EndpointWitness.lens (365/256) (784857698774133/1000000000000000) (834067220628377/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2172 ⟨(365/256),(784857698774133/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(365/256),(834067220628377/1000000000000000)⟩ (by decide +kernel))
private def w92 := EndpointWitness.tail (8777/1696) (1085900190959804691/200000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(8777/1696),(1085900190959804691/200000000000000)⟩ (by decide +kernel))
private def w93 := EndpointWitness.lens (2605/2048) (138491188742809/200000000000000) (690494815858891/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1860 ⟨(2605/2048),(138491188742809/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(2605/2048),(690494815858891/1000000000000000)⟩ (by decide +kernel))
private def w94 := EndpointWitness.tail (8777/3264) (3761603340854421/100000000000000) (fun _ h ht => soundTailReplay3072 h ht ⟨(8777/3264),(3761603340854421/100000000000000)⟩ (by decide +kernel))
private def w95 := EndpointWitness.lens (1469/1024) (158048185988779/200000000000000) (105396402687093/125000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2196 ⟨(1469/1024),(158048185988779/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2881 ⟨(1469/1024),(105396402687093/125000000000000)⟩ (by decide +kernel))
private def w96 := EndpointWitness.tail (2179/1208) (6404382671947517/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(2179/1208),(6404382671947517/1000000000000000)⟩ (by decide +kernel))
private def w97 := EndpointWitness.tail (2179/2384) (135057488155611/125000000000000) (fun _ h ht => soundTailReplay0320 h ht ⟨(2179/2384),(135057488155611/125000000000000)⟩ (by decide +kernel))
private def w98 := EndpointWitness.tail (2179/1600) (2646178845906947/1000000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(2179/1600),(2646178845906947/1000000000000000)⟩ (by decide +kernel))
private def w99 := EndpointWitness.tail (2179/1992) (1548238229682097/1000000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(2179/1992),(1548238229682097/1000000000000000)⟩ (by decide +kernel))
private def w100 := EndpointWitness.tail (8777/4832) (3284070674787781/500000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(8777/4832),(3284070674787781/500000000000000)⟩ (by decide +kernel))
private def w101 := EndpointWitness.tail (8777/9536) (218874340921437/200000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(8777/9536),(218874340921437/200000000000000)⟩ (by decide +kernel))
private def w102 := EndpointWitness.tail (8777/6400) (539421096506587/200000000000000) (fun _ h ht => soundTailReplay2048 h ht ⟨(8777/6400),(539421096506587/200000000000000)⟩ (by decide +kernel))
private def w103 := EndpointWitness.tail (8777/7968) (1572126094301731/1000000000000000) (fun _ h ht => soundTailReplay1408 h ht ⟨(8777/7968),(1572126094301731/1000000000000000)⟩ (by decide +kernel))
private def w104 := EndpointWitness.tail (4419/848) (1166891381925565089/200000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(4419/848),(1166891381925565089/200000000000000)⟩ (by decide +kernel))
private def w105 := EndpointWitness.lens (1311/1024) (13947230670047/20000000000000) (697566760889123/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1884 ⟨(1311/1024),(13947230670047/20000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2561 ⟨(1311/1024),(697566760889123/1000000000000000)⟩ (by decide +kernel))
private def w106 := EndpointWitness.tail (1473/544) (39048631502640401/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(1473/544),(39048631502640401/1000000000000000)⟩ (by decide +kernel))
private def w107 := EndpointWitness.lens (739/512) (159127243206861/200000000000000) (852385872104787/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2208 ⟨(739/512),(159127243206861/200000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(739/512),(852385872104787/1000000000000000)⟩ (by decide +kernel))
private def w108 := EndpointWitness.tail (8899/1696) (6269616252708450563/1000000000000000) (fun _ h ht => soundTailReplay3456 h ht ⟨(8899/1696),(6269616252708450563/1000000000000000)⟩ (by decide +kernel))
private def w109 := EndpointWitness.lens (1319/1024) (87748311444121/125000000000000) (176071532287107/250000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay1896 ⟨(1319/1024),(87748311444121/125000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2625 ⟨(1319/1024),(176071532287107/250000000000000)⟩ (by decide +kernel))
private def w110 := EndpointWitness.tail (8899/3264) (40535789769972173/1000000000000000) (fun _ h ht => soundTailReplay3136 h ht ⟨(8899/3264),(40535789769972173/1000000000000000)⟩ (by decide +kernel))
private def w111 := EndpointWitness.lens (2975/2048) (801344483360859/1000000000000000) (862235060397559/1000000000000000) (by decide +kernel) (by decide +kernel)
  (soundDenseClockReplay2232 ⟨(2975/2048),(801344483360859/1000000000000000)⟩ (by decide +kernel))
  (soundLensAreaReplay2945 ⟨(2975/2048),(862235060397559/1000000000000000)⟩ (by decide +kernel))
private def w112 := EndpointWitness.tail (4419/2416) (6736087301117771/1000000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(4419/2416),(6736087301117771/1000000000000000)⟩ (by decide +kernel))
private def w113 := EndpointWitness.tail (4419/4768) (221692525938459/200000000000000) (fun _ h ht => soundTailReplay0384 h ht ⟨(4419/4768),(221692525938459/200000000000000)⟩ (by decide +kernel))
private def w114 := EndpointWitness.tail (4419/3200) (2749012220077669/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(4419/3200),(2749012220077669/1000000000000000)⟩ (by decide +kernel))
private def w115 := EndpointWitness.tail (1473/1328) (1596382526280797/1000000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(1473/1328),(1596382526280797/1000000000000000)⟩ (by decide +kernel))
private def w116 := EndpointWitness.tail (8899/4832) (3454163797130539/500000000000000) (fun _ h ht => soundTailReplay2560 h ht ⟨(8899/4832),(3454163797130539/500000000000000)⟩ (by decide +kernel))
private def w117 := EndpointWitness.tail (8899/9536) (4385683542537/3906250000000) (fun _ h ht => soundTailReplay0448 h ht ⟨(8899/9536),(4385683542537/3906250000000)⟩ (by decide +kernel))
private def w118 := EndpointWitness.tail (8899/6400) (2801917920925833/1000000000000000) (fun _ h ht => soundTailReplay2112 h ht ⟨(8899/6400),(2801917920925833/1000000000000000)⟩ (by decide +kernel))
private def w119 := EndpointWitness.tail (8899/7968) (162101321226817/100000000000000) (fun _ h ht => soundTailReplay1472 h ht ⟨(8899/7968),(162101321226817/100000000000000)⟩ (by decide +kernel))

private def witnesses : Replay (EndpointWitness × EndpointWitness) := .splitT (.splitT (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.leaf (w0, w1))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.leaf (w2, w3)))) (.splitT (.splitM (.leaf (w4, w5)) (.leaf (w6, w7))) (.splitM (.leaf (w8, w9)) (.leaf (w10, w11))))) (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.leaf (w12, w13))) (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.leaf (w14, w15)))) (.splitT (.splitM (.leaf (w16, w17)) (.leaf (w18, w19))) (.splitM (.leaf (w20, w21)) (.leaf (w22, w23)))))) (.splitT (.splitM (.splitT (.splitM (.splitT (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero))) (.splitM (.leaf (EndpointWitness.zero, EndpointWitness.zero)) (.leaf (EndpointWitness.zero, EndpointWitness.zero)))) (.leaf (w24, w25))) (.splitM (.splitT (.leaf (w26, w27)) (.leaf (w28, w29))) (.leaf (w30, w31)))) (.splitT (.splitM (.leaf (w32, w33)) (.leaf (w34, w35))) (.splitM (.leaf (w36, w37)) (.leaf (w38, w39))))) (.splitM (.splitT (.splitM (.leaf (w40, w41)) (.leaf (w42, w43))) (.splitM (.leaf (w44, w45)) (.leaf (w46, w47)))) (.splitT (.splitM (.leaf (w48, w49)) (.leaf (w50, w51))) (.splitM (.leaf (w52, w53)) (.leaf (w54, w55))))))) (.splitT (.splitT (.splitM (.splitT (.splitM (.leaf (w56, w57)) (.leaf (w58, w59))) (.splitM (.leaf (w60, w61)) (.leaf (w62, w63)))) (.splitT (.splitM (.leaf (w64, w65)) (.leaf (w66, w67))) (.splitM (.leaf (w68, w69)) (.leaf (w70, w71))))) (.splitM (.splitT (.splitM (.leaf (w72, w73)) (.leaf (w74, w75))) (.splitM (.leaf (w76, w77)) (.leaf (w78, w79)))) (.splitT (.splitM (.leaf (w80, w81)) (.leaf (w82, w83))) (.splitM (.leaf (w84, w85)) (.leaf (w86, w87)))))) (.splitT (.splitM (.splitT (.splitM (.leaf (w88, w89)) (.leaf (w90, w91))) (.splitM (.leaf (w92, w93)) (.leaf (w94, w95)))) (.splitT (.splitM (.leaf (w96, w97)) (.leaf (w98, w99))) (.splitM (.leaf (w100, w101)) (.leaf (w102, w103))))) (.splitM (.splitT (.splitM (.leaf (w104, w105)) (.leaf (w106, w107))) (.splitM (.leaf (w108, w109)) (.leaf (w110, w111)))) (.splitT (.splitM (.leaf (w112, w113)) (.leaf (w114, w115))) (.splitM (.leaf (w116, w117)) (.leaf (w118, w119)))))))

private theorem verified_witnesses : tree_Lemma22Part0260.checkWitness ⟨(499/800),(7/10),(1/100),(1/2)⟩ witnesses = true := by decide +kernel

theorem verified_timearea_Lemma22Part0260 {Y : ℝ → ℝ} (h : LensClockBounds Y (angularClock (Real.pi/2))) :
    tree_Lemma22Part0260.AllLeaves (TimeAreaData Y) ⟨(499/800),(7/10),(1/100),(1/2)⟩ :=
  Replay.witness_sound h tree_Lemma22Part0260 _ witnesses verified_witnesses

end Lemniscate22
#print axioms Lemniscate22.verified_timearea_Lemma22Part0260
