(* stoch_rc.m -- ancillary file of *)
(*   'Two-Loop Power Spectrum, One-Loop Bispectrum, and One-Loop Trispectrum of Galaxies in Redshift Space' (M. M. Ivanov) *)
(* CONTENT. Divergent parts of the f-graded amplitudes of the stochastic *)
(*   trispectrum (renormalization conditions), supplement Tables XII (G_3, *)
(*   from T4211+T3311), XIII (G_2, from T3221) and XIV *)
(*   (T_eeee, from T2222):  c3_i, c2_i, c1_i  contain the listed entry. *)
(*   Keys "Kc_i" are the kernels of eq:Gfit (see stoch_kernels.m). *)
(*   stochRC: 73 entries (53 + 16 + 4).  stochRCDagger: the 13 kernels *)
(*   eliminated at fixed f (daggers of the tables; supplement Eqs. 110 and 96, *)
(*   K1_3 = -2/(3f) K1_2); their entries enter the effective amplitudes *)
(*   through eq:ceff. *)
(* SYMBOLS. *)
(*   b1,b2,b3,b4       bias coefficients of eq:cubic--eq:O4NLE (b_1..b_4) *)
(*   gamma2            gamma_2         gamma2x    gamma_2^x *)
(*   gamma2xx          gamma_2^{xx}    gamma2sq   gamma_2^{sq} *)
(*   gamma3            gamma_3         gamma3x    gamma_3^x *)
(*   gamma21           gamma_{21}      gamma21x   gamma_{21}^x *)
(*   gamma211          gamma_{211}     gamma22    gamma_{22} *)
(*   gamma31           gamma_{31}      (x = \times in the paper) *)
(*   Radial integrals (supplement Eq. 3; int_q = int d^3q/(2pi)^3, P = P_lin): *)
(*     IOmega, IGamma, IGammaP   = Omega, Gamma, Gamma'   (two hard lines) *)
(*     ITheta, ITheta0, IThetaP  = Theta, Theta_0, Theta' (three hard lines) *)
(*     IXi = int_q P^4,  IXi0 = int_q P^4/q^2,  IXiP = int_q P^2 P'^2 (four) *)
(*     (with int_q P P'/q = -Gamma/2 and int_q P P'' = Gamma - Gamma') *)
(* FORMAT. Plain text, readable by Mathematica (Get["file.m"]) and by a *)
(* line-based parser.  Every non-comment line is one of *)
(*     name = {          opens a list of rules *)
(*     "key" -> value,   one entry per line (the last entry has no comma) *)
(*     };                closes the list *)
(* A value is either an expression (exact integers and rationals only, *)
(* explicit * for products, ^ for powers) or a string in double quotes *)
(* (LaTeX with backslashes doubled, readable with json.loads in Python). *)
(* Comments are whole lines between the comment delimiters.  Expressions *)
(* transcribe the printed formula term by term (same grouping and brackets). *)
(* See README.txt for a 15-line Python loader. *)

(* CONVENTION. Every entry is a divergent part X^div in the convention of the *)
(*   paper (eq:divdef): an amplitude contains X^div times the integral, and *)
(*   X^div cancels the UV limit of the loops, i.e. it is minus the coefficient *)
(*   of the UV limit. *)
stochRC = {
"K3_1" -> (32/735*b2 + 16/105*gamma2x - 10687/5145*b1*b2 - 2/5*b1*b3 + 64/105*b1*gamma21x + 64/105*b1*gamma2sq - 64/35*b1*gamma2x - 8/15*b1*gamma2xx - 104/35*b2*gamma2 + 16/21*b2*gamma21 - 2/3*b3*gamma2 + 32/15*gamma2*gamma2x)*IGamma,
"K3_2" -> (-317/490*b2^2 - 472/5145*b2*gamma2 - 10/49*b2*gamma21 + 8/7*b2*gamma21x - 1357/735*b2*gamma2x - b2*gamma3 - 1/70*b2*gamma31 - 8/147*gamma2*gamma2x + 24/35*gamma21*gamma2x)*IGamma,
"K3_3" -> (9056423/2593080*b1*b2 + 1765/3528*b1*b3 - 13/336*b1*b4 - 4477/1470*b1*gamma21x - 2011/735*b1*gamma2sq + 187013/46305*b1*gamma2x + 341/168*b1*gamma2xx - 95/28*b1*gamma3x - 33547/17640*b2^2 - 991/1680*b2*b3 - 53999/4116*b2*gamma2 + 7417/294*b2*gamma21 - 551/60*b2*gamma211 + 3037/280*b2*gamma21x - 29/7*b2*gamma22 + 647/210*b2*gamma2sq - 36331/1960*b2*gamma2x - 2*b2*gamma2xx + 1401/40*b2*gamma3 - 8767/11760*b2*gamma31 + 169/20*b2*gamma3x - 115/12*b3*gamma2 + 37/6*b3*gamma21 - 99/20*b3*gamma2x + 27/4*b3*gamma3 - 13/12*b4*gamma2 - 253/105*gamma2*gamma21x + 4/21*gamma2*gamma2sq + 1748/105*gamma2*gamma2x + 11/2*gamma2*gamma2xx + 1/5*gamma2*gamma3x - 1346/105*gamma21*gamma2x + 423/35*(gamma2x)^2 - 54/5*gamma2x*gamma3)*IGamma + (-16181/5145*b2^2 - 256/105*b2*b3 - 13/96*b2*b4 - 187/105*b2*gamma21x - 283/210*b2*gamma2sq + 12281/1470*b2*gamma2x + 77/48*b2*gamma2xx - 67/40*b2*gamma3x - 9/32*b3^2 + 9/5*b3*gamma2x - 99/35*(gamma2x)^2)*IGammaP,
"K3_4" -> (30241/7546*b2 + 29/28*b3 - 144/35*gamma21x - 144/35*gamma2sq + 1606/735*gamma2x + 12/5*gamma2xx - 36/5*gamma3x)*IGamma,
"K3_5" -> (-19628405/5704776*b1*b2 - 13577/17640*b1*b3 - 5/336*b1*b4 + 431/294*b1*gamma21x + 233/147*b1*gamma2sq - 87869/46305*b1*gamma2x - 179/168*b1*gamma2xx + 41/28*b1*gamma3x + 4031/3528*b2^2 + 433/1680*b2*b3 - 245381/20580*b2*gamma2 - 811/294*b2*gamma21 + 137/60*b2*gamma211 - 1003/280*b2*gamma21x - 37/7*b2*gamma22 + 11/42*b2*gamma2sq + 8881/1960*b2*gamma2x + 1/5*b2*gamma2xx - 447/40*b2*gamma3 - 419/11760*b2*gamma31 - 61/20*b2*gamma3x - 271/60*b3*gamma2 + 13/30*b3*gamma21 + 33/20*b3*gamma2x - 9/4*b3*gamma3 - 5/12*b4*gamma2 - 97/21*gamma2*gamma21x - 76/21*gamma2*gamma2sq + 1888/105*gamma2*gamma2x + 47/10*gamma2*gamma2xx - 19/5*gamma2*gamma3x - 382/105*gamma21*gamma2x - 141/35*(gamma2x)^2 + 18/5*gamma2x*gamma3)*IGamma + (818/5145*b2^2 + 13/105*b2*b3 - 5/96*b2*b4 + 5/21*b2*gamma21x + 17/42*b2*gamma2sq - 2507/1470*b2*gamma2x - 7/240*b2*gamma2xx + 13/40*b2*gamma3x + 3/32*b3^2 - 3/5*b3*gamma2x + 33/35*(gamma2x)^2)*IGammaP,
"K3_6" -> (-8/21*b1*b2 - 4/3*b1*gamma2x)*IGamma,
"K3_7" -> (16/105*b2 + 8/15*gamma2x - 57/343*b1*b2 - 32/105*b1*gamma21x - 32/105*b1*gamma2sq - 184/105*b1*gamma2x - 8/5*b1*gamma3x + 2/5*b2^2 - 124/105*b2*gamma2 - 8/21*b2*gamma21 + 6/5*b2*gamma2x - 2*b2*gamma3 - 16/15*gamma2*gamma2x)*IGamma,
"K3_8" -> (-68/2205*b2 - 16/105*gamma2x + 32/315*b1*b2 + 16/105*b1*gamma2x + 3737/5145*b2*gamma2 + 2/245*b2*gamma21 - 1/3*b2*gamma2x + b2*gamma3 + 1/35*b2*gamma31 + 472/735*gamma2*gamma2x - 48/35*gamma21*gamma2x)*IGamma,
"K3_9" -> (87/196*b2*gamma2 - 12/35*b2*gamma21 + 1/40*b2*gamma31 + 36/35*gamma2*gamma2x - 6/5*gamma21*gamma2x)*IGamma,
"K3_10" -> (-8/21*b2 - 4/3*gamma2x)*IGamma,
"K3_11" -> 7/20*b2*IGamma,
"K3_12" -> 7/20*b1*b2*IGamma,
"K3_13" -> (-1076/245*b2^2 - 68/21*b2*b3 - 1/4*b2*b4 - 22/15*b2*gamma21x - 4/5*b2*gamma2sq + 124/15*b2*gamma2x + 11/6*b2*gamma2xx - b2*gamma3x - 1/4*b3^2 + 4/3*b3*gamma2x - 8/5*(gamma2x)^2)*IOmega,
"K3_14" -> (-223/2205*b2^2 + 2/5*b2*gamma21x - 4/15*b2*gamma2sq - 124/105*b2*gamma2x - 1/2*b2*gamma2xx + b2*gamma3x - 8/15*(gamma2x)^2)*IOmega,
"K3_15" -> (476591/33277860*b1*b2 - 547/20580*b1*b3 - 3/392*b1*b4 - 387/1715*b1*gamma21x - 282/1715*b1*gamma2sq + 7586/36015*b1*gamma2x + 27/196*b1*gamma2xx - 27/98*b1*gamma3x - 37363/61740*b2^2 - 1259/5880*b2*b3 - 88993/36015*b2*gamma2 + 13246/5145*b2*gamma21 - 69/70*b2*gamma211 + 3611/2940*b2*gamma21x - 66/49*b2*gamma22 + 117/245*b2*gamma2sq - 31501/20580*b2*gamma2x - 9/35*b2*gamma2xx + 407/140*b2*gamma3 - 1629/13720*b2*gamma31 + 27/35*b2*gamma3x - 353/210*b3*gamma2 + 33/35*b3*gamma21 - 33/70*b3*gamma2x + 9/14*b3*gamma3 - 3/14*b4*gamma2 - 246/245*gamma2*gamma21x - 24/49*gamma2*gamma2sq + 944/245*gamma2*gamma2x + 51/35*gamma2*gamma2xx - 18/35*gamma2*gamma3x - 492/245*gamma21*gamma2x + 282/245*(gamma2x)^2 - 36/35*gamma2x*gamma3)*IGamma + (-5121/12005*b2^2 - 81/245*b2*b3 - 3/112*b2*b4 - 54/245*b2*gamma21x - 33/245*b2*gamma2sq + 1629/1715*b2*gamma2x + 9/40*b2*gamma2xx - 27/140*b2*gamma3x - 3/112*b3^2 + 6/35*b3*gamma2x - 66/245*(gamma2x)^2)*IGammaP,
"K3_16" -> (1505297/1188495*b2 + 29/98*b3 - 288/245*gamma21x - 288/245*gamma2sq + 1724/1715*gamma2x + 24/35*gamma2xx - 72/35*gamma3x + 8883901/5546310*b1*b2 + 1091/2058*b1*b3 + 3/98*b1*b4 - 4/343*b1*gamma21x - 88/343*b1*gamma2sq - 53668/36015*b1*gamma2x - 13/735*b1*gamma2xx - 122/245*b1*gamma3x + 6339/3430*b2^2 + 769/1470*b2*b3 + 158331/12005*b2*gamma2 - 13282/1029*b2*gamma21 + 138/35*b2*gamma211 - 1017/245*b2*gamma21x + 264/49*b2*gamma22 - 468/245*b2*gamma2sq + 40832/5145*b2*gamma2x + 36/35*b2*gamma2xx - 512/35*b2*gamma3 + 1629/3430*b2*gamma31 - 108/35*b2*gamma3x + 282/35*b3*gamma2 - 132/35*b3*gamma21 + 66/35*b3*gamma2x - 18/7*b3*gamma3 + 6/7*b4*gamma2 + 984/245*gamma2*gamma21x + 96/49*gamma2*gamma2sq - 4952/245*gamma2*gamma2x - 204/35*gamma2*gamma2xx + 72/35*gamma2*gamma3x + 1968/245*gamma21*gamma2x - 1128/245*(gamma2x)^2 + 144/35*gamma2x*gamma3)*IGamma + (20484/12005*b2^2 + 324/245*b2*b3 + 3/28*b2*b4 + 216/245*b2*gamma21x + 132/245*b2*gamma2sq - 6516/1715*b2*gamma2x - 9/10*b2*gamma2xx + 27/35*b2*gamma3x + 3/28*b3^2 - 24/35*b3*gamma2x + 264/245*(gamma2x)^2)*IGammaP,
"K3_17" -> (-13298/5145*b2 - 52/35*b3 - 1/6*b4 - 48/35*gamma21x - 88/105*gamma2sq + 424/105*gamma2x + 7/5*gamma2xx - 6/5*gamma3x - 52/35*b1*b2 - 1/3*b1*b3 + 16/15*b1*gamma2x - 1/6*b2^2 + 1/3*b2*gamma2)*IGamma,
"K3_18" -> (-40744/15435*b2 - 62/105*b3 + 32/35*gamma21x + 32/35*gamma2sq + 32/105*gamma2x - 8/15*gamma2xx + 8/5*gamma3x - 62/105*b1*b2 - 8/15*b1*gamma2x)*IGamma,
"K3_19" -> (5581/6174*b2 + 109/147*b3 + 3/28*b4 + 166/105*gamma21x + 44/35*gamma2sq - 6376/2205*gamma2x - 277/210*gamma2xx + 71/35*gamma3x - 14616145/19966716*b1*b2 - 46789/61740*b1*b3 - 43/392*b1*b4 - 7289/5145*b1*gamma21x - 5518/5145*b1*gamma2sq + 1041538/324135*b1*gamma2x + 1263/980*b1*gamma2xx - 647/490*b1*gamma3x - 26104/15435*b2^2 - 3019/5880*b2*b3 - 129424/12005*b2*gamma2 + 72397/5145*b2*gamma21 - 193/42*b2*gamma211 + 5071/980*b2*gamma21x - 190/49*b2*gamma22 + 1349/735*b2*gamma2sq - 36485/4116*b2*gamma2x - 38/35*b2*gamma2xx + 485/28*b2*gamma3 - 18541/41160*b2*gamma31 + 277/70*b2*gamma3x - 203/30*b3*gamma2 + 383/105*b3*gamma21 - 33/14*b3*gamma2x + 45/14*b3*gamma3 - 31/42*b4*gamma2 - 1982/735*gamma2*gamma21x - 136/147*gamma2*gamma2sq + 3576/245*gamma2*gamma2x + 157/35*gamma2*gamma2xx - 34/35*gamma2*gamma3x - 5644/735*gamma21*gamma2x + 282/49*(gamma2x)^2 - 36/7*gamma2x*gamma3)*IGamma + (-63088/36015*b2^2 - 998/735*b2*b3 - 31/336*b2*b4 - 698/735*b2*gamma21x - 481/735*b2*gamma2sq + 4411/1029*b2*gamma2x + 109/120*b2*gamma2xx - 121/140*b2*gamma3x - 15/112*b3^2 + 6/7*b3*gamma2x - 66/49*(gamma2x)^2)*IGammaP,
"K3_20" -> (97901/7130970*b1*b2 + 34/735*b1*gamma21x - 12/245*b1*gamma2sq - 1444/9261*b1*gamma2x - 1/42*b1*gamma2xx - 1/7*b1*gamma3x - 323/10290*b2^2 - 881/10290*b2*gamma2 - 4/35*b2*gamma21 + 1/3*b2*gamma211 - 19/210*b2*gamma21x + 36/35*b2*gamma22 - 106/105*b2*gamma2sq - 71/245*b2*gamma2x - 3/14*b2*gamma3 - 1/294*b2*gamma31 + 1/10*b2*gamma3x + 52/105*gamma2*gamma21x - 32/105*gamma2*gamma2sq - 268/245*gamma2*gamma2x - 2/3*gamma2*gamma2xx + 8/5*gamma2*gamma3x - 4/15*gamma21*gamma2x)*IGamma + (-109/30870*b2^2 + 8/105*b2*gamma21x - 2/35*b2*gamma2sq - 128/735*b2*gamma2x - 1/12*b2*gamma2xx + 1/10*b2*gamma3x)*IGammaP,
"K3_21" -> 0,
"K3_22" -> (26889641/24958395*b1*b2 + 4327/30870*b1*b3 - 11/588*b1*b4 - 2066/1715*b1*gamma21x - 5428/5145*b1*gamma2sq + 252068/324135*b1*gamma2x + 211/294*b1*gamma2xx - 89/49*b1*gamma3x - 13343/30870*b2^2 - 677/2940*b2*b3 - 383617/108045*b2*gamma2 + 46348/5145*b2*gamma21 - 131/35*b2*gamma211 + 1607/490*b2*gamma21x - 1748/735*b2*gamma22 + 166/147*b2*gamma2sq - 44039/10290*b2*gamma2x - 29/35*b2*gamma2xx + 913/70*b2*gamma3 - 21209/61740*b2*gamma31 + 122/35*b2*gamma3x - 394/105*b3*gamma2 + 284/105*b3*gamma21 - 142/105*b3*gamma2x + 18/7*b3*gamma3 - 11/21*b4*gamma2 - 1132/735*gamma2*gamma21x - 208/735*gamma2*gamma2sq + 352/49*gamma2*gamma2x + 106/35*gamma2*gamma2xx + 12/35*gamma2*gamma3x - 688/147*gamma21*gamma2x + 380/147*(gamma2x)^2 - 88/35*gamma2x*gamma3)*IGamma + (-88232/108045*b2^2 - 538/735*b2*b3 - 11/168*b2*b4 - 188/245*b2*gamma21x - 82/147*b2*gamma2sq + 13682/5145*b2*gamma2x + 41/60*b2*gamma2xx - 61/70*b2*gamma3x - 11/168*b3^2 + 58/105*b3*gamma2x - 164/147*(gamma2x)^2)*IGammaP,
"K3_23" -> (216/1715*b2 + 16/35*gamma21x - 8/105*gamma2sq - 8/105*gamma2x - 1/3*gamma2xx + 6/5*gamma3x - 1/3*b2*gamma2)*IGamma,
"K3_24" -> (874/396165*b2 - 62/245*gamma21x + 52/735*gamma2sq + 1184/5145*gamma2x + 3/14*gamma2xx - 23/35*gamma3x - 911/15435*b1*b2 - 2/35*b1*gamma21x - 4/21*b1*gamma2sq - 76/105*b1*gamma2x - 1/6*b1*gamma2xx - 1/5*b1*gamma3x - 1261/10290*b2*gamma2 - 18/49*b2*gamma21 - 1/6*b2*gamma2x - 1/2*b2*gamma3 + 1/70*b2*gamma31 + 8/147*gamma2*gamma2x - 24/35*gamma21*gamma2x)*IGamma,
"K3_25" -> 0,
"K3_26" -> 0,
"K3_27" -> (-28852/1188495*b1*b2 - 38/245*b1*gamma21x - 44/735*b1*gamma2sq - 3712/15435*b1*gamma2x + 1/42*b1*gamma2xx - 3/7*b1*gamma3x + 2/63*b2^2 + 2504/15435*b2*gamma2 + 374/735*b2*gamma21 - 7/15*b2*gamma211 + 1/14*b2*gamma21x - 92/105*b2*gamma22 + 82/105*b2*gamma2sq + 29/98*b2*gamma2x + 59/70*b2*gamma3 - 11/8820*b2*gamma31 + 1/5*b2*gamma3x - 12/35*gamma2*gamma21x + 16/35*gamma2*gamma2sq + 64/35*gamma2*gamma2x + 2/3*gamma2*gamma2xx - 4/5*gamma2*gamma3x + 32/35*gamma21*gamma2x + 16/105*(gamma2x)^2 + 8/5*gamma2x*gamma3)*IGamma + (41/10290*b2^2 - 4/35*b2*gamma21x + 2/105*b2*gamma2sq + 18/245*b2*gamma2x + 1/12*b2*gamma2xx - 3/10*b2*gamma3x + 4/105*(gamma2x)^2)*IGammaP,
"K3_28" -> (-3781/15435*b2 - 32/105*gamma21x - 32/105*gamma2sq - 32/21*gamma2x - 8/5*gamma3x)*IGamma,
"K3_29" -> (5393/396165*b2 + 32/245*gamma21x + 32/245*gamma2sq + 7096/15435*gamma2x + 24/35*gamma3x)*IGamma,
"K3_30" -> 0,
"K3_31" -> (-16/105*b2 - 8/15*gamma2x + 2129/5145*b1*b2 + 32/105*b1*gamma21x + 32/105*b1*gamma2sq + 184/105*b1*gamma2x + 8/5*b1*gamma3x + 194/105*b2*gamma2 + 8/21*b2*gamma21 + 2*b2*gamma3 + 16/15*gamma2*gamma2x)*IGamma,
"K3_32" -> (516652/3565485*b1*b2 + 32/147*b1*gamma21x + 32/147*b1*gamma2sq + 36712/46305*b1*gamma2x + 8/7*b1*gamma3x + 1/15*b2^2 + 9341/15435*b2*gamma2 - 86/147*b2*gamma21 + 4/15*b2*gamma211 - 4/35*b2*gamma21x - 32/105*b2*gamma22 + 16/35*b2*gamma2sq + 38/245*b2*gamma2x - 9/35*b2*gamma3 + 52/2205*b2*gamma31 - 3/5*b2*gamma3x - 32/105*gamma2*gamma21x - 32/105*gamma2*gamma2sq - 208/147*gamma2*gamma2x - 8/5*gamma2*gamma3x - 208/105*gamma21*gamma2x + 12/35*(gamma2x)^2 - 16/5*gamma2x*gamma3)*IGamma + (274/15435*b2^2 + 8/105*b2*gamma21x + 8/105*b2*gamma2sq + 244/735*b2*gamma2x + 2/5*b2*gamma3x + 16/105*(gamma2x)^2)*IGammaP,
"K3_33" -> ((643/630*b2 + 14/15*gamma21x + 8/15*gamma2x)*IGamma),
"K3_34" -> ((-1552/2205*b1*b2 - 2/3*b1*gamma21x - 8/21*b1*gamma2x + 23/210*b2^2 - 1097/630*b2*gamma2 - 13/6*b2*gamma21 - 7/6*b2*gamma211 + 7/20*b2*gamma21x - 14/3*b2*gamma22 + 1/5*b2*gamma2x - b2*gamma3 - 7/360*b2*gamma31 + 14/15*gamma2*gamma21x + 8/15*gamma2*gamma2x)*IGamma + (-23/315*b2^2 - 7/30*b2*gamma21x - 2/15*b2*gamma2x)*IGammaP),
"K3_35" -> 0,
"K3_36" -> ((-37/3780*b2 + 14/15*gamma21x + 8/15*gamma2x - 1/15*b1*b2 - 14/15*b1*gamma21x + 2/5*b1*gamma2x + 1/2*b2*gamma2 - 7/6*b2*gamma21)*IGamma),
"K3_37" -> ((643/756*b2 + 7/3*gamma21x + 4/3*gamma2x)*IGamma),
"K3_38" -> (-34/21*b2^2 - 1/2*b2*b3 + 4/3*b2*gamma2x)*IOmega,
"K3_39" -> -1/4*b2^2*IOmega,
"K3_40" -> (-52/35*b2 - 1/3*b3 + 16/15*gamma2x - 1/3*b1*b2)*IGamma,
"K3_41" -> (79/210*b1*b2 + 8/15*b1*gamma2x + 1/6*b2^2)*IGamma,
"K3_42" -> (1/84*b1*b2 - 1/12*b2^2 + 1/3*b2*gamma2)*IGamma,
"K3_43" -> (-62/105*b2 - 8/15*gamma2x)*IGamma,
"K3_44" -> 0,
"K3_45" -> (71/98*b2 + 3/14*b3 - 68/105*gamma2x - 37/35*b1*b2 - 1/6*b1*b3 - 4/15*b1*gamma2x - 1/6*b2^2 - 2/3*b2*gamma2)*IGamma,
"K3_46" -> (29/294*b2 + 8/35*gamma2x)*IGamma,
"K3_47" -> -1/3*b2*IGamma,
"K3_48" -> 0,
"K3_49" -> (1033/4410*b1*b2 + 8/21*b1*gamma2x - 2/35*b2^2 + 41/35*b2*gamma2 + 2/5*b2*gamma21 - 1/5*b2*gamma2x + b2*gamma3 - 8/15*gamma2*gamma2x)*IGamma + (4/105*b2^2 + 2/15*b2*gamma2x)*IGammaP,
"K3_50" -> (-2/5*b1*b2 - 8/15*b1*gamma2x - 2/3*b2*gamma2)*IGamma,
"K3_51" -> (44/735*b1*b2 + 1/42*b1*b3 - 4/21*b1*gamma2x + 3/70*b2^2 + 47/15*b2*gamma2 - 22/15*b2*gamma21 + 11/15*b2*gamma2x - b2*gamma3 + 2/3*b3*gamma2 - 8/5*gamma2*gamma2x)*IGamma + (9/35*b2^2 + 1/12*b2*b3 - 4/15*b2*gamma2x)*IGammaP,
"K3_52" -> (1/42*b1*b2 + 2/3*b2*gamma2)*IGamma + 1/24*b2^2*IGammaP,
"K3_53" -> 0,
"K2_1" -> 0,
"K2_2" -> (-111/245*b1*b2^2 - 3/14*b1*b2*b3 + 12/7*b1*b2*gamma2x - 31/140*b2^3 - 1683/70*b2^2*gamma2 + 33/5*b2^2*gamma21 - 17/5*b2^2*gamma2x + 9/2*b2^2*gamma3 - 6*b2*b3*gamma2 + 72/5*b2*gamma2*gamma2x)*ITheta0 + (-243/70*b2^3 - 9/8*b2^2*b3 + 18/5*b2^2*gamma2x)*IThetaP,
"K2_3" -> (-29/30*b1*b2^2 - 28/15*b1*b2*gamma2x - 7/6*b2^2*gamma2)*ITheta0,
"K2_4" -> (-34/21*b2^3 - 1/2*b2^2*b3 + 4/3*b2^2*gamma2x)*ITheta,
"K2_5" -> (-88/35*b2^2 - 2/3*b2*b3 + 32/15*b2*gamma2x - 1/3*b1*b2^2)*ITheta0,
"K2_6" -> 0,
"K2_7" -> (5261/10290*b1*b2^2 + 6/49*b1*b2*b3 - 328/735*b1*b2*gamma2x + 431/1470*b2^3 + 9853/735*b2^2*gamma2 - 132/35*b2^2*gamma21 + 68/35*b2^2*gamma2x - 18/7*b2^2*gamma3 + 24/7*b2*b3*gamma2 - 288/35*b2*gamma2*gamma2x)*ITheta0 + (486/245*b2^3 + 9/14*b2^2*b3 - 72/35*b2^2*gamma2x)*IThetaP,
"K2_8" -> (5707/92610*b1*b2^2 - 11/441*b1*b2*b3 + 200/441*b1*b2*gamma2x - 214/1323*b2^3 - 5422/2205*b2^2*gamma2 + 284/315*b2^2*gamma21 - 128/189*b2^2*gamma2x + 6/7*b2^2*gamma3 - 44/63*b2*b3*gamma2 + 416/315*b2*gamma2*gamma2x)*ITheta0 + (-1024/2205*b2^3 - 10/63*b2^2*b3 + 188/315*b2^2*gamma2x)*IThetaP,
"K2_9" -> (-26/35*b2^2 - 16/15*b2*gamma2x)*ITheta0,
"K2_10" -> (869/735*b2^2 + 3/7*b2*b3 - 136/105*b2*gamma2x - 35677/30870*b1*b2^2 - 67/147*b1*b2*b3 + 824/441*b1*b2*gamma2x - 431/1470*b2^3 - 29804/2205*b2^2*gamma2 + 132/35*b2^2*gamma21 - 68/35*b2^2*gamma2x + 18/7*b2^2*gamma3 - 24/7*b2*b3*gamma2 + 288/35*b2*gamma2*gamma2x)*ITheta0 + (-486/245*b2^3 - 9/14*b2^2*b3 + 72/35*b2^2*gamma2x)*IThetaP,
"K2_11" -> (241/1470*b2^2 + 16/35*b2*gamma2x + 29/315*b1*b2^2 + 8/45*b1*b2*gamma2x + 1/9*b2^2*gamma2)*ITheta0,
"K2_12" -> (5707/30870*b1*b2^2 - 11/147*b1*b2*b3 + 200/147*b1*b2*gamma2x - 677/4410*b2^3 - 5422/735*b2^2*gamma2 + 284/105*b2^2*gamma21 - 458/315*b2^2*gamma2x + 18/7*b2^2*gamma3 - 44/21*b2*b3*gamma2 + 416/105*b2*gamma2*gamma2x)*ITheta0 + (-269/245*b2^3 - 11/28*b2^2*b3 + 58/35*b2^2*gamma2x)*IThetaP,
"K2_13" -> 0,
"K2_14" -> -1/6*b2^3*ITheta,
"K2_15" -> -1/3*b2^2*ITheta0,
"K2_16" -> (1/42*b1*b2^2 + 2/3*b2^2*gamma2)*ITheta0 + 1/12*b2^3*IThetaP,
"K1_1" -> -1/8*b2^4*IXi,
"K1_2" -> -1/3*b2^3*IXi0,
"K1_3" -> (9/14*b2^3 - 1/2*b1*b2^3)*IXi0,
"K1_4" -> (1/42*b1*b2^3 + 2/3*b2^3*gamma2)*IXi0 + 5/36*b2^4*IXiP
};

stochRCDagger = {
"K3_19" -> "dagger: eliminated at fixed f; enters the effective amplitudes through eq:ceff",
"K3_21" -> "dagger: eliminated at fixed f; enters the effective amplitudes through eq:ceff",
"K3_24" -> "dagger: eliminated at fixed f; enters the effective amplitudes through eq:ceff",
"K3_26" -> "dagger: eliminated at fixed f; enters the effective amplitudes through eq:ceff",
"K3_44" -> "dagger: eliminated at fixed f; enters the effective amplitudes through eq:ceff",
"K3_45" -> "dagger: eliminated at fixed f; enters the effective amplitudes through eq:ceff",
"K3_47" -> "dagger: eliminated at fixed f; enters the effective amplitudes through eq:ceff",
"K3_53" -> "dagger: eliminated at fixed f; enters the effective amplitudes through eq:ceff",
"K2_7" -> "dagger: eliminated at fixed f; enters the effective amplitudes through eq:ceff",
"K2_10" -> "dagger: eliminated at fixed f; enters the effective amplitudes through eq:ceff",
"K2_13" -> "dagger: eliminated at fixed f; enters the effective amplitudes through eq:ceff",
"K2_15" -> "dagger: eliminated at fixed f; enters the effective amplitudes through eq:ceff",
"K1_3" -> "dagger: eliminated at fixed f; enters the effective amplitudes through eq:ceff"
};
(* ------------------------------------------------------------------------------------------------ *)
(* mixedRC.  Renormalization conditions of the one-loop mixed sector, supplement *)
(*   Secs. 11.3-11.4 (Tables XV-XXII and Eqs. 161-164).  Every value is a *)
(*   divergent part in the convention of eq:divdef (it cancels the UV limit), for the combination *)
(*   named in the key, with the factors of nbar written out. *)
(* KEYS. *)
(*   "split|X|part"            alpha_i^div of the galaxies (row X of tab:rcP, tab:rcB), part = nested, *)
(*                             veldisp (velocity dispersion of the map composites) or free *)
(*   "Bs|ntildeJ/nbar|part"    (ntilde_J/nbar)^div, J = 4, 8, 11 *)
(*   "Bs|Ashot/nbar^2", "Bs|a1/nbar^2", "Bs|a6/nbar^2"   from the 22 loop of the galaxies and the pair *)
(*   "O1|X|q"                  O(sigma^2) rows per bias column X: q = db1_oneleg, db1, db2, dgamma2, tau *)
(*                             (coefficient of b_X sigma2); at a noise vertex with b -> 2d (3d') *)
(*   "G3|K3_i|part"            (c3_i/nbar)^div, f-graded, from B_411 at the pair *)
(*   "G3bar|K3_i|part"         effective amplitudes at fixed f (eq:ceff) where they differ, zeros included *)
(*   "G2|K2_i|P13|part"        (c2_i/nbar^2)^div from the 13 loop of P_{g N3} at the triple *)
(*   "G2|K2_i|slot"            (c2_i/nbar^2)^div from B^I_321 with the pair in a noise slot, *)
(*                             with the ntilde_12 term of eq:Tnest and its whole kernel *)
(*   "G2bar|K2_i|source"       effective amplitudes at fixed f; "G2bar|K2_14|O(k^0)", "G2bar|K2_4|O(k^0)" *)
(*                             the two O(k^0) amplitudes assembled from all sources *)
(*   "S1|K1_i"                 (c1_i/nbar^3)^div; "S1|Tshot/nbar^3", "S1|t1/nbar^3", "S1|t6/nbar^3" *)
(*   The divergent part of a fitted amplitude is free + veldisp; the nested part is cancelled by the *)
(*   nested composites (eq:Dntilde, eq:GBnest, eq:G3nest, eq:G2nest) and, for row 9, by eq:Tflow. *)
(* SYMBOLS, in addition to those above. *)
(*   d1,d2,d3,d4,dG,dgamma21,d2x,dG3,d211,d21x,d22,d31  mixed biases d_i of the pair N_2 *)
(*                             (d_1, d_2, d_3, d_4, d_G, d_{gamma21}, d_2^x, d_{G3}, d_211, d_21^x, d_22, *)
(*                             d_31); the kernels carry 2 d_i and the factor 2 is in the coefficients *)
(*   dp1,dp2,dp3,dpG,dpgamma21,dp2x  three-point mixed biases d'_i of the triple N_3 (factor 3 *)
(*                             in the coefficients) *)
(*   N0 = 1 + P_shot, nbar, Ashot as in the paper; f; sigma2 = sigma^2, sigma2m2 = sigma^2_{-2} *)
(*   (eq:sigmas); IOmega, IGamma, IGammaP, ITheta, ITheta0, IThetaP as above *)
mixedRC = {
"split|beta_1|nested" -> 61/630*b1*sigma2m2,
"split|beta_1|free" -> 32/35*gamma2*sigma2m2 - 16/15*gamma21*sigma2m2,
"split|e1|nested" -> 61/210*f*sigma2m2,
"split|e1|veldisp" -> 8/35*f^2*sigma2m2 + 1/6*f^2*b1*sigma2m2,
"split|e1|free" -> 1/105*f*sigma2m2 - 1/105*f*b1*sigma2m2,
"split|c2|veldisp" -> 1/6*f^3*sigma2m2,
"split|c2|free" -> 23/105*f^2*sigma2m2,
"split|beta_2_1|nested" -> 2096/33957*b1*sigma2m2,
"split|beta_2_1|free" -> 47/1764*b2*sigma2m2 + 16/1715*gamma2*sigma2m2 + 152/105*gamma21*sigma2m2 + 64/245*gamma2x*sigma2m2 - 32/105*gamma21x*sigma2m2 + 64/35*gamma22*sigma2m2 + 92/735*gamma31*sigma2m2,
"split|beta_2_3|nested" -> 1671/37730*b1*sigma2m2 + 61/210*gamma2*sigma2m2,
"split|beta_2_3|free" -> -8/245*b2*sigma2m2 - 491/1029*gamma2*sigma2m2 + 8/7*gamma21*sigma2m2 - 72/245*gamma2x*sigma2m2 + 24/35*gamma3*sigma2m2 - 8/15*gamma211*sigma2m2 + 12/35*gamma21x*sigma2m2 + 64/105*gamma22*sigma2m2 - 16/735*gamma31*sigma2m2,
"split|beta_2_2|free" -> -128/2205*b2*sigma2m2 - 128/245*gamma2x*sigma2m2 + 64/105*gamma21x*sigma2m2,
"split|beta_2_4|nested" -> -1336/18865*b1*sigma2m2 - 61/105*gamma2*sigma2m2,
"split|beta_2_4|free" -> 16/245*b2*sigma2m2 + 673/1029*gamma2*sigma2m2 - 48/35*gamma21*sigma2m2 + 144/245*gamma2x*sigma2m2 - 48/35*gamma3*sigma2m2 + 16/15*gamma211*sigma2m2 - 24/35*gamma21x*sigma2m2 - 64/105*gamma22*sigma2m2 + 104/2205*gamma31*sigma2m2,
"split|e4|nested" -> 6997/15435*f*sigma2m2,
"split|e4|free" -> -6997/15435*f*sigma2m2 + 6997/15435*f*b1*sigma2m2 + 32/35*f*gamma2*sigma2m2 - 16/21*f*gamma21*sigma2m2,
"split|e5|nested" -> 1336/56595*f*sigma2m2,
"split|c5|veldisp" -> 8/35*f^3*sigma2m2 + 1/6*f^3*b1*sigma2m2,
"split|c5|free" -> 1556/5145*f^2*sigma2m2 + 23/105*f^2*b1*sigma2m2,
"split|e3|nested" -> -18589/339570*f*sigma2m2 + 61/420*f*b1*sigma2m2,
"split|e3|veldisp" -> 83/1715*f^2*sigma2m2 + 8/35*f^2*b1*sigma2m2 + 1/12*f^2*b2*sigma2m2 - 1/6*f^2*gamma2*sigma2m2,
"split|e3|free" -> 1378/15435*f*sigma2m2 - 1378/15435*f*b1*sigma2m2 - 1/210*f*b2*sigma2m2 - 23/105*f*gamma2*sigma2m2 + 8/105*f*gamma21*sigma2m2,
"split|c4|free" -> 117/3430*f^2*sigma2m2,
"split|e2|nested" -> 793/15435*f*sigma2m2,
"split|e2|veldisp" -> -79/1715*f^2*sigma2m2 + 1/6*f^2*gamma2*sigma2m2,
"split|e2|free" -> -2447/30870*f*sigma2m2 + 2447/30870*f*b1*sigma2m2 + 23/105*f*gamma2*sigma2m2 + 16/105*f*gamma21*sigma2m2,
"split|c7|veldisp" -> -1/6*f^3*sigma2m2,
"split|c7|free" -> -51/140*f^2*sigma2m2,
"Bs|ntilde4/nbar|free" -> 64/35*N0/nbar*dG*sigma2m2 - 32/15*N0/nbar*dgamma21*sigma2m2,
"Bs|ntilde4/nbar|nested" -> 61/315*N0/nbar*d1*sigma2m2,
"Bs|ntilde8/nbar|free" -> 1/105*f*N0/nbar*sigma2m2 - 2/105*f*N0/nbar*d1*sigma2m2,
"Bs|ntilde8/nbar|nested" -> 61/210*f*N0/nbar*sigma2m2,
"Bs|ntilde8/nbar|veldisp" -> 8/35*f^2*N0/nbar*sigma2m2 + 1/3*f^2*N0/nbar*d1*sigma2m2,
"Bs|ntilde11/nbar|free" -> 23/105*f^2*N0/nbar*sigma2m2,
"Bs|ntilde11/nbar|veldisp" -> 1/6*f^3*N0/nbar*sigma2m2,
"Bs|Ashot/nbar^2" -> -3*N0/nbar*b2*d2*IOmega,
"Bs|a1/nbar^2" -> 1/21*N0/nbar*b1*d2*IGamma + 1/21*N0/nbar*b2*d1*IGamma + 1/6*N0/nbar*b2*d2*IGammaP + 4/3*N0/nbar*b2*dG*IGamma + 4/3*N0/nbar*gamma2*d2*IGamma,
"Bs|a6/nbar^2" -> 3/14*f*N0/nbar*b2*IGamma + 3/7*f*N0/nbar*d2*IGamma + 1/6*f^2*N0/nbar*b2*IGamma + 1/3*f^2*N0/nbar*d2*IGamma - 1/3*f*N0/nbar*b1*d2*IGamma - 1/3*f*N0/nbar*b2*d1*IGamma,
"O1|b2|db1_oneleg" -> -34/21,
"O1|b2|db1" -> -34/21,
"O1|b2|db2" -> -8126/2205,
"O1|b2|dgamma2" -> -127/2205,
"O1|b2|tau" -> -1/2,
"O1|b3|db1_oneleg" -> -1/2,
"O1|b3|db1" -> -1/2,
"O1|b3|db2" -> -68/21,
"O1|b4|db2" -> -1/2,
"O1|gamma2x|db1_oneleg" -> 4/3,
"O1|gamma2x|db1" -> 4/3,
"O1|gamma2x|db2" -> 208/35,
"O1|gamma2x|dgamma2" -> -92/105,
"O1|gamma21x|db2" -> -32/15,
"O1|gamma21x|dgamma2" -> 2/5,
"O1|gamma2xx|db2" -> 8/3,
"O1|gamma2xx|dgamma2" -> -1/2,
"O1|gamma2sq|db2" -> -32/15,
"O1|gamma2sq|dgamma2" -> -4/15,
"O1|gamma3x|dgamma2" -> 1,
"G3|K3_1|free" -> 6997/15435*N0/nbar*sigma2m2 - 13994/15435*N0/nbar*d1*sigma2m2 - 64/35*N0/nbar*dG*sigma2m2 + 32/21*N0/nbar*dgamma21*sigma2m2,
"G3|K3_2|free" -> -32/245*N0/nbar*d2*sigma2m2 - 1964/1029*N0/nbar*dG*sigma2m2 + 32/7*N0/nbar*dgamma21*sigma2m2 - 288/245*N0/nbar*d2x*sigma2m2 + 96/35*N0/nbar*dG3*sigma2m2 - 32/15*N0/nbar*d211*sigma2m2 + 48/35*N0/nbar*d21x*sigma2m2 + 256/105*N0/nbar*d22*sigma2m2 - 64/735*N0/nbar*d31*sigma2m2,
"G3|K3_3|free" -> -1/60*N0/nbar*d2*sigma2m2 + 547/490*N0/nbar*dG*sigma2m2 + 104/15*N0/nbar*dgamma21*sigma2m2 + 32/3*N0/nbar*d22*sigma2m2 + 272/315*N0/nbar*d31*sigma2m2,
"G3|K3_5|free" -> 1/60*N0/nbar*d2*sigma2m2 - 547/490*N0/nbar*dG*sigma2m2 - 104/15*N0/nbar*dgamma21*sigma2m2 - 32/3*N0/nbar*d22*sigma2m2 - 272/315*N0/nbar*d31*sigma2m2,
"G3|K3_7|free" -> 6997/15435*N0/nbar*sigma2m2 - 13994/15435*N0/nbar*d1*sigma2m2 - 64/35*N0/nbar*dG*sigma2m2 + 32/21*N0/nbar*dgamma21*sigma2m2,
"G3|K3_8|free" -> 2447/15435*N0/nbar*sigma2m2 - 4894/15435*N0/nbar*d1*sigma2m2 - 92/105*N0/nbar*dG*sigma2m2 - 64/105*N0/nbar*dgamma21*sigma2m2,
"G3|K3_15|free" -> -523/4410*N0/nbar*d2*sigma2m2 - 1942/1029*N0/nbar*dG*sigma2m2 + 16/35*N0/nbar*dgamma21*sigma2m2 - 272/245*N0/nbar*d2x*sigma2m2 + 48/35*N0/nbar*dG3*sigma2m2 - 16/15*N0/nbar*d211*sigma2m2 + 136/105*N0/nbar*d21x*sigma2m2 - 256/105*N0/nbar*d22*sigma2m2 - 72/245*N0/nbar*d31*sigma2m2,
"G3|K3_16|free" -> 2903/15435*N0/nbar*sigma2m2 - 5806/15435*N0/nbar*d1*sigma2m2 - 2/105*N0/nbar*d2*sigma2m2 - 92/105*N0/nbar*dG*sigma2m2 + 32/105*N0/nbar*dgamma21*sigma2m2,
"G3|K3_18|free" -> -5366/5145*N0/nbar*sigma2m2 - 92/105*N0/nbar*d1*sigma2m2,
"G3|K3_19|free" -> -1/210*N0/nbar*d2*sigma2m2 + 547/1715*N0/nbar*dG*sigma2m2 + 208/105*N0/nbar*dgamma21*sigma2m2 + 64/21*N0/nbar*d22*sigma2m2 + 544/2205*N0/nbar*d31*sigma2m2,
"G3|K3_20|free" -> 103/343*N0/nbar*dG*sigma2m2 - 32/35*N0/nbar*dgamma21*sigma2m2 - 64/105*N0/nbar*d22*sigma2m2 - 8/2205*N0/nbar*d31*sigma2m2,
"G3|K3_25|free" -> -2683/5145*N0/nbar*sigma2m2 - 46/105*N0/nbar*d1*sigma2m2,
"G3|K3_28|free" -> -117/1715*N0/nbar*sigma2m2,
"G3|K3_30|free" -> -117/3430*N0/nbar*sigma2m2,
"G3|K3_33|free" -> 51/70*N0/nbar*sigma2m2,
"G3|K3_35|free" -> 51/140*N0/nbar*sigma2m2,
"G3|K3_41|free" -> 1/105*N0/nbar*sigma2m2 - 2/105*N0/nbar*d1*sigma2m2,
"G3|K3_42|free" -> -32/35*N0/nbar*dG*sigma2m2 + 16/15*N0/nbar*dgamma21*sigma2m2,
"G3|K3_43|free" -> -46/105*N0/nbar*sigma2m2,
"G3|K3_53|free" -> -23/105*N0/nbar*sigma2m2,
"G3|K3_1|nested" -> -6997/15435*N0/nbar*sigma2m2,
"G3|K3_2|nested" -> 3342/18865*N0/nbar*d1*sigma2m2 + 122/105*N0/nbar*dG*sigma2m2,
"G3|K3_3|nested" -> 3589/9702*N0/nbar*d1*sigma2m2,
"G3|K3_5|nested" -> -3589/9702*N0/nbar*d1*sigma2m2,
"G3|K3_7|nested" -> -6997/15435*N0/nbar*sigma2m2,
"G3|K3_8|nested" -> -1586/15435*N0/nbar*sigma2m2,
"G3|K3_15|nested" -> -4969/37730*N0/nbar*d1*sigma2m2 + 61/105*N0/nbar*dG*sigma2m2,
"G3|K3_16|nested" -> 61459/339570*N0/nbar*sigma2m2 + 61/105*N0/nbar*d1*sigma2m2,
"G3|K3_19|nested" -> 3589/33957*N0/nbar*d1*sigma2m2,
"G3|K3_20|nested" -> -67/3773*N0/nbar*d1*sigma2m2,
"G3|K3_41|nested" -> 61/210*N0/nbar*sigma2m2,
"G3|K3_42|nested" -> -61/630*N0/nbar*d1*sigma2m2,
"G3|K3_17|veldisp" -> -190/343*N0/nbar*sigma2m2 - 166/105*N0/nbar*d1*sigma2m2 - 1/3*N0/nbar*d2*sigma2m2 + 2/3*N0/nbar*dG*sigma2m2,
"G3|K3_21|veldisp" -> -95/343*N0/nbar*sigma2m2 - 83/105*N0/nbar*d1*sigma2m2 - 1/6*N0/nbar*d2*sigma2m2 + 1/3*N0/nbar*dG*sigma2m2,
"G3|K3_23|veldisp" -> 158/1715*N0/nbar*sigma2m2 - 2/3*N0/nbar*dG*sigma2m2,
"G3|K3_26|veldisp" -> 79/1715*N0/nbar*sigma2m2 - 1/3*N0/nbar*dG*sigma2m2,
"G3|K3_40|veldisp" -> -83/105*N0/nbar*sigma2m2 - 2/3*N0/nbar*d1*sigma2m2,
"G3|K3_44|veldisp" -> -83/210*N0/nbar*sigma2m2 - 1/3*N0/nbar*d1*sigma2m2,
"G3|K3_47|veldisp" -> -1/3*N0/nbar*sigma2m2,
"G3|K3_48|veldisp" -> -1/6*N0/nbar*sigma2m2,
"G3bar|K3_8|free" -> 2447/15435*N0/nbar*sigma2m2 - 4894/15435*N0/nbar*d1*sigma2m2 - 92/105*N0/nbar*dG*sigma2m2 - 64/105*N0/nbar*dgamma21*sigma2m2,
"G3bar|K3_8|nested" -> -1586/15435*N0/nbar*sigma2m2,
"G3bar|K3_8|veldisp" -> 158/1715*f*N0/nbar*sigma2m2 - 2/3*f*N0/nbar*dG*sigma2m2,
"G3bar|K3_16|free" -> -478/15435*N0/nbar*sigma2m2 - 5806/15435*N0/nbar*d1*sigma2m2 - 2/105*N0/nbar*d2*sigma2m2 - 92/105*N0/nbar*dG*sigma2m2 + 32/105*N0/nbar*dgamma21*sigma2m2,
"G3bar|K3_16|nested" -> 61459/339570*N0/nbar*sigma2m2 + 61/105*N0/nbar*d1*sigma2m2,
"G3bar|K3_16|veldisp" -> 1633/10290*f*N0/nbar*sigma2m2 + 131/105*f*N0/nbar*d1*sigma2m2 + 1/3*f*N0/nbar*d2*sigma2m2 - 2/3*f*N0/nbar*dG*sigma2m2,
"G3bar|K3_17|free" -> (1/105*N0/nbar*d2*sigma2m2 - 1094/1715*N0/nbar*dG*sigma2m2 - 416/105*N0/nbar*dgamma21*sigma2m2 - 128/21*N0/nbar*d22*sigma2m2 - 1088/2205*N0/nbar*d31*sigma2m2)/f,
"G3bar|K3_17|nested" -> (-7178/33957*N0/nbar*d1*sigma2m2)/f,
"G3bar|K3_17|veldisp" -> 0,
"G3bar|K3_18|free" -> -508/343*N0/nbar*sigma2m2 - 92/105*N0/nbar*d1*sigma2m2,
"G3bar|K3_18|nested" -> 0,
"G3bar|K3_18|veldisp" -> -118/105*f*N0/nbar*sigma2m2 - 2/3*f*N0/nbar*d1*sigma2m2,
"G3bar|K3_23|free" -> 0,
"G3bar|K3_23|nested" -> 0,
"G3bar|K3_23|veldisp" -> 0,
"G3bar|K3_25|free" -> -2683/5145*N0/nbar*sigma2m2 - 46/105*N0/nbar*d1*sigma2m2,
"G3bar|K3_25|nested" -> 0,
"G3bar|K3_25|veldisp" -> -83/210*f*N0/nbar*sigma2m2 - 1/3*f*N0/nbar*d1*sigma2m2,
"G3bar|K3_33|free" -> 51/70*N0/nbar*sigma2m2,
"G3bar|K3_33|nested" -> 0,
"G3bar|K3_33|veldisp" -> 1/3*f*N0/nbar*sigma2m2,
"G3bar|K3_35|free" -> 61/420*N0/nbar*sigma2m2,
"G3bar|K3_35|nested" -> 0,
"G3bar|K3_35|veldisp" -> 0,
"G3bar|K3_40|free" -> (46/105*N0/nbar*sigma2m2)/f,
"G3bar|K3_40|nested" -> 0,
"G3bar|K3_40|veldisp" -> 1/3*N0/nbar*sigma2m2,
"G3bar|K3_41|free" -> 8/35*N0/nbar*sigma2m2 - 2/105*N0/nbar*d1*sigma2m2,
"G3bar|K3_41|nested" -> 61/210*N0/nbar*sigma2m2,
"G3bar|K3_41|veldisp" -> 83/210*f*N0/nbar*sigma2m2 + 1/3*f*N0/nbar*d1*sigma2m2,
"G3bar|K3_43|free" -> -46/105*N0/nbar*sigma2m2,
"G3bar|K3_43|nested" -> 0,
"G3bar|K3_43|veldisp" -> -1/3*f*N0/nbar*sigma2m2,
"G3bar|K3_48|free" -> (-23/105*N0/nbar*sigma2m2)/f,
"G3bar|K3_48|nested" -> 0,
"G3bar|K3_48|veldisp" -> -1/6*N0/nbar*sigma2m2,
"G2bar|K2_14|O(k^0)" -> -1/4*Ashot/nbar^2*dp2*sigma2 - 1/2*N0/nbar*b2*d2*IOmega,
"G2bar|K2_4|O(k^0)" -> -55/42*Ashot/nbar^2*dp2*sigma2 - 1/4*Ashot/nbar^2*dp3*sigma2 + 2/3*Ashot/nbar^2*dp2x*sigma2 - 157/42*N0/nbar*b2*d2*IOmega - 1/2*N0/nbar*b2*d3*IOmega + 4/3*N0/nbar*b2*d2x*IOmega - 1/2*N0/nbar*b3*d2*IOmega + 4/3*N0/nbar*gamma2x*d2*IOmega - 3/4*Ashot/nbar^2*dp1*dp2*sigma2,
"G2|K2_7|P13|free" -> 1/210*Ashot/nbar^2*sigma2m2 - 1/70*Ashot/nbar^2*dp1*sigma2m2,
"G2|K2_8|P13|free" -> -16/35*Ashot/nbar^2*dpG*sigma2m2 + 8/15*Ashot/nbar^2*dpgamma21*sigma2m2,
"G2|K2_9|P13|free" -> -23/105*Ashot/nbar^2*sigma2m2,
"G2|K2_13|P13|free" -> -23/105*Ashot/nbar^2*sigma2m2,
"G2|K2_7|P13|nested" -> 61/420*Ashot/nbar^2*sigma2m2,
"G2|K2_8|P13|nested" -> -61/1260*Ashot/nbar^2*dp1*sigma2m2,
"G2|K2_1|P13|veldisp" -> -1/6*Ashot/nbar^2*sigma2m2,
"G2|K2_5|P13|veldisp" -> -59/105*Ashot/nbar^2*sigma2m2 - 1/2*Ashot/nbar^2*dp1*sigma2m2,
"G2|K2_6|P13|veldisp" -> -59/105*Ashot/nbar^2*sigma2m2 - 1/2*Ashot/nbar^2*dp1*sigma2m2,
"G2|K2_1|slot" -> -1/6*N0/nbar*b2*IGamma,
"G2|K2_2|slot" -> -369/980*N0/nbar*b1*d2*IGamma - 3/28*N0/nbar*b1*d3*IGamma + 6/7*N0/nbar*b1*d2x*IGamma - 369/980*N0/nbar*b2*d1*IGamma - 27/70*N0/nbar*b2*d2*IGamma - 753/280*N0/nbar*b2*d2*IGammaP - 3/8*N0/nbar*b2*d3*IGammaP - 171/10*N0/nbar*b2*dG*IGamma + 33/5*N0/nbar*b2*dgamma21*IGamma - 33/10*N0/nbar*b2*d2x*IGamma + 6/5*N0/nbar*b2*d2x*IGammaP + 9/2*N0/nbar*b2*dG3*IGamma - 3/28*N0/nbar*b3*d1*IGamma - 3/8*N0/nbar*b3*d2*IGammaP - 3*N0/nbar*b3*dG*IGamma - 171/10*N0/nbar*gamma2*d2*IGamma - 3*N0/nbar*gamma2*d3*IGamma + 36/5*N0/nbar*gamma2*d2x*IGamma + 33/5*N0/nbar*gamma21*d2*IGamma + 6/7*N0/nbar*gamma2x*d1*IGamma - 33/10*N0/nbar*gamma2x*d2*IGamma + 6/5*N0/nbar*gamma2x*d2*IGammaP + 36/5*N0/nbar*gamma2x*dG*IGamma + 9/2*N0/nbar*gamma3*d2*IGamma,
"G2|K2_3|slot" -> -7/10*N0/nbar*b1*d2*IGamma - 14/15*N0/nbar*b1*d2x*IGamma - 7/10*N0/nbar*b2*d1*IGamma - 7/6*N0/nbar*b2*dG*IGamma - 7/6*N0/nbar*gamma2*d2*IGamma - 14/15*N0/nbar*gamma2x*d1*IGamma,
"G2|K2_5|slot" -> -191/105*N0/nbar*b2*IGamma - 1/3*N0/nbar*b3*IGamma + 16/15*N0/nbar*gamma2x*IGamma - 191/105*N0/nbar*d2*IGamma - 1/3*N0/nbar*d3*IGamma + 16/15*N0/nbar*d2x*IGamma - 1/3*N0/nbar*b1*d2*IGamma - 2/3*N0/nbar*b2*d1*IGamma,
"G2|K2_6|slot" -> -191/210*N0/nbar*b2*IGamma - 1/6*N0/nbar*b3*IGamma + 8/15*N0/nbar*gamma2x*IGamma - 1/3*N0/nbar*b2*d1*IGamma,
"G2|K2_7|slot" -> 71/196*N0/nbar*b2*IGamma + 3/28*N0/nbar*b3*IGamma - 34/105*N0/nbar*gamma2x*IGamma + 4027/10290*N0/nbar*b1*d2*IGamma + 3/49*N0/nbar*b1*d3*IGamma - 164/735*N0/nbar*b1*d2x*IGamma + 568/5145*N0/nbar*b2*d1*IGamma + 407/735*N0/nbar*b2*d2*IGamma + 753/490*N0/nbar*b2*d2*IGammaP + 3/14*N0/nbar*b2*d3*IGammaP + 991/105*N0/nbar*b2*dG*IGamma - 132/35*N0/nbar*b2*dgamma21*IGamma + 66/35*N0/nbar*b2*d2x*IGamma - 24/35*N0/nbar*b2*d2x*IGammaP - 18/7*N0/nbar*b2*dG3*IGamma - 31/294*N0/nbar*b3*d1*IGamma + 3/14*N0/nbar*b3*d2*IGammaP + 12/7*N0/nbar*b3*dG*IGamma + 991/105*N0/nbar*gamma2*d2*IGamma + 12/7*N0/nbar*gamma2*d3*IGamma - 144/35*N0/nbar*gamma2*d2x*IGamma - 132/35*N0/nbar*gamma21*d2*IGamma + 424/735*N0/nbar*gamma2x*d1*IGamma + 66/35*N0/nbar*gamma2x*d2*IGamma - 24/35*N0/nbar*gamma2x*d2*IGammaP - 144/35*N0/nbar*gamma2x*dG*IGamma - 18/7*N0/nbar*gamma3*d2*IGamma,
"G2|K2_8|slot" -> 1586/46305*N0/nbar*b1*d2*IGamma - 11/882*N0/nbar*b1*d3*IGamma + 100/441*N0/nbar*b1*d2x*IGamma - 617/15435*N0/nbar*b2*d1*IGamma - 12/49*N0/nbar*b2*d2*IGamma - 227/588*N0/nbar*b2*d2*IGammaP - 11/252*N0/nbar*b2*d3*IGammaP - 746/315*N0/nbar*b2*dG*IGamma + 44/35*N0/nbar*b2*dgamma21*IGamma - 142/315*N0/nbar*b2*d2x*IGamma + 58/315*N0/nbar*b2*d2x*IGammaP + 6/7*N0/nbar*b2*dG3*IGamma - 1/49*N0/nbar*b3*d1*IGamma - 1/14*N0/nbar*b3*d2*IGammaP - 4/7*N0/nbar*b3*dG*IGamma - 8/5*N0/nbar*gamma2*d2*IGamma - 22/63*N0/nbar*gamma2*d3*IGamma + 208/315*N0/nbar*gamma2*d2x*IGamma + 284/315*N0/nbar*gamma21*d2*IGamma + 8/49*N0/nbar*gamma2x*d1*IGamma - 22/35*N0/nbar*gamma2x*d2*IGamma + 8/35*N0/nbar*gamma2x*d2*IGammaP + 48/35*N0/nbar*gamma2x*dG*IGamma + 6/7*N0/nbar*gamma3*d2*IGamma,
"G2|K2_9|slot" -> -62/105*N0/nbar*b2*IGamma - 8/15*N0/nbar*gamma2x*IGamma - 62/105*N0/nbar*d2*IGamma - 8/15*N0/nbar*d2x*IGamma,
"G2|K2_10|slot" -> 71/196*N0/nbar*b2*IGamma + 3/28*N0/nbar*b3*IGamma - 34/105*N0/nbar*gamma2x*IGamma + 71/98*N0/nbar*d2*IGamma + 3/14*N0/nbar*d3*IGamma - 68/105*N0/nbar*d2x*IGamma - 3802/5145*N0/nbar*b1*d2*IGamma - 67/294*N0/nbar*b1*d3*IGamma + 412/441*N0/nbar*b1*d2x*IGamma - 3802/5145*N0/nbar*b2*d1*IGamma - 407/735*N0/nbar*b2*d2*IGamma - 753/490*N0/nbar*b2*d2*IGammaP - 3/14*N0/nbar*b2*d3*IGammaP - 3008/315*N0/nbar*b2*dG*IGamma + 132/35*N0/nbar*b2*dgamma21*IGamma - 66/35*N0/nbar*b2*d2x*IGamma + 24/35*N0/nbar*b2*d2x*IGammaP + 18/7*N0/nbar*b2*dG3*IGamma - 67/294*N0/nbar*b3*d1*IGamma - 3/14*N0/nbar*b3*d2*IGammaP - 12/7*N0/nbar*b3*dG*IGamma - 3008/315*N0/nbar*gamma2*d2*IGamma - 12/7*N0/nbar*gamma2*d3*IGamma + 144/35*N0/nbar*gamma2*d2x*IGamma + 132/35*N0/nbar*gamma21*d2*IGamma + 412/441*N0/nbar*gamma2x*d1*IGamma - 66/35*N0/nbar*gamma2x*d2*IGamma + 24/35*N0/nbar*gamma2x*d2*IGammaP + 144/35*N0/nbar*gamma2x*dG*IGamma + 18/7*N0/nbar*gamma3*d2*IGamma,
"G2|K2_11|slot" -> 29/294*N0/nbar*d2*IGamma + 8/35*N0/nbar*d2x*IGamma - 29/588*N0/nbar*b2*IGamma - 4/35*N0/nbar*gamma2x*IGamma + 1/15*N0/nbar*b1*d2*IGamma + 4/45*N0/nbar*b1*d2x*IGamma + 1/15*N0/nbar*b2*d1*IGamma + 1/9*N0/nbar*b2*dG*IGamma + 1/9*N0/nbar*gamma2*d2*IGamma + 4/45*N0/nbar*gamma2x*d1*IGamma,
"G2|K2_12|slot" -> 1586/15435*N0/nbar*b1*d2*IGamma - 11/294*N0/nbar*b1*d3*IGamma + 100/147*N0/nbar*b1*d2x*IGamma + 1586/15435*N0/nbar*b2*d1*IGamma - 61/245*N0/nbar*b2*d2*IGamma - 2537/2940*N0/nbar*b2*d2*IGammaP - 11/84*N0/nbar*b2*d3*IGammaP - 24/5*N0/nbar*b2*dG*IGamma + 284/105*N0/nbar*b2*dgamma21*IGamma - 142/105*N0/nbar*b2*d2x*IGamma + 58/105*N0/nbar*b2*d2x*IGammaP + 18/7*N0/nbar*b2*dG3*IGamma - 11/294*N0/nbar*b3*d1*IGamma - 11/84*N0/nbar*b3*d2*IGammaP - 22/21*N0/nbar*b3*dG*IGamma - 24/5*N0/nbar*gamma2*d2*IGamma - 22/21*N0/nbar*gamma2*d3*IGamma + 208/105*N0/nbar*gamma2*d2x*IGamma + 284/105*N0/nbar*gamma21*d2*IGamma + 100/147*N0/nbar*gamma2x*d1*IGamma - 142/105*N0/nbar*gamma2x*d2*IGamma + 58/105*N0/nbar*gamma2x*d2*IGammaP + 208/105*N0/nbar*gamma2x*dG*IGamma + 18/7*N0/nbar*gamma3*d2*IGamma,
"G2|K2_13|slot" -> -31/105*N0/nbar*b2*IGamma - 4/15*N0/nbar*gamma2x*IGamma,
"G2|K2_15|slot" -> -1/6*N0/nbar*b2*IGamma - 1/3*N0/nbar*d2*IGamma,
"G2|K2_16|slot" -> 1/42*N0/nbar*b1*d2*IGamma + 1/42*N0/nbar*b2*d1*IGamma + 1/12*N0/nbar*b2*d2*IGammaP + 2/3*N0/nbar*b2*dG*IGamma + 2/3*N0/nbar*gamma2*d2*IGamma,
"G2bar|K2_1|P13|free" -> (-23/105*Ashot/nbar^2*sigma2m2)/f,
"G2bar|K2_5|P13|free" -> (-47/105*Ashot/nbar^2*sigma2m2 + 1/35*Ashot/nbar^2*dp1*sigma2m2)/f,
"G2bar|K2_6|P13|free" -> (-47/105*Ashot/nbar^2*sigma2m2 + 1/35*Ashot/nbar^2*dp1*sigma2m2)/f,
"G2bar|K2_9|P13|free" -> 0,
"G2bar|K2_5|P13|nested" -> (-61/210*Ashot/nbar^2*sigma2m2)/f,
"G2bar|K2_6|P13|nested" -> (-61/210*Ashot/nbar^2*sigma2m2)/f,
"G2bar|K2_1|slot" -> (-31/105*N0/nbar*b2*IGamma - 4/15*N0/nbar*gamma2x*IGamma - 1/6*f*N0/nbar*b2*IGamma)/f,
"G2bar|K2_5|slot" -> (-1499/735*N0/nbar*b2*IGamma - 3/7*N0/nbar*b3*IGamma + 16/21*N0/nbar*gamma2x*IGamma - 71/49*N0/nbar*d2*IGamma - 3/7*N0/nbar*d3*IGamma + 136/105*N0/nbar*d2x*IGamma - 52/35*f*N0/nbar*b2*IGamma - 1/3*f*N0/nbar*b3*IGamma + 16/15*f*N0/nbar*gamma2x*IGamma - 121/105*f*N0/nbar*d2*IGamma - 1/3*f*N0/nbar*d3*IGamma + 16/15*f*N0/nbar*d2x*IGamma + 73/105*N0/nbar*b1*d2*IGamma + 1/3*N0/nbar*b1*d3*IGamma - 64/45*N0/nbar*b1*d2x*IGamma + 44/35*N0/nbar*b2*d1*IGamma + 2/9*N0/nbar*b2*dG*IGamma + 2/3*N0/nbar*b3*d1*IGamma + 2/9*N0/nbar*gamma2*d2*IGamma - 136/45*N0/nbar*gamma2x*d1*IGamma - 1/3*f*N0/nbar*b1*d2*IGamma - 2/3*f*N0/nbar*b2*d1*IGamma)/f,
"G2bar|K2_6|slot" -> (-1933/1470*N0/nbar*b2*IGamma - 3/14*N0/nbar*b3*IGamma + 4/35*N0/nbar*gamma2x*IGamma - 191/210*f*N0/nbar*b2*IGamma - 1/6*f*N0/nbar*b3*IGamma + 8/15*f*N0/nbar*gamma2x*IGamma - 4027/5145*N0/nbar*b1*d2*IGamma - 6/49*N0/nbar*b1*d3*IGamma + 328/735*N0/nbar*b1*d2x*IGamma - 1136/5145*N0/nbar*b2*d1*IGamma - 814/735*N0/nbar*b2*d2*IGamma - 753/245*N0/nbar*b2*d2*IGammaP - 3/7*N0/nbar*b2*d3*IGammaP - 1982/105*N0/nbar*b2*dG*IGamma + 264/35*N0/nbar*b2*dgamma21*IGamma - 132/35*N0/nbar*b2*d2x*IGamma + 48/35*N0/nbar*b2*d2x*IGammaP + 36/7*N0/nbar*b2*dG3*IGamma + 31/147*N0/nbar*b3*d1*IGamma - 3/7*N0/nbar*b3*d2*IGammaP - 24/7*N0/nbar*b3*dG*IGamma - 1982/105*N0/nbar*gamma2*d2*IGamma - 24/7*N0/nbar*gamma2*d3*IGamma + 288/35*N0/nbar*gamma2*d2x*IGamma + 264/35*N0/nbar*gamma21*d2*IGamma - 848/735*N0/nbar*gamma2x*d1*IGamma - 132/35*N0/nbar*gamma2x*d2*IGamma + 48/35*N0/nbar*gamma2x*d2*IGammaP + 288/35*N0/nbar*gamma2x*dG*IGamma + 36/7*N0/nbar*gamma3*d2*IGamma - 1/3*f*N0/nbar*b2*d1*IGamma)/f,
"G2bar|K2_9|slot" -> -31/105*N0/nbar*b2*IGamma - 4/15*N0/nbar*gamma2x*IGamma - 62/105*N0/nbar*d2*IGamma - 8/15*N0/nbar*d2x*IGamma - 1/6*f*N0/nbar*b2*IGamma - 1/3*f*N0/nbar*d2*IGamma,
"S1|K1_1" -> -1/4*Ashot/nbar^2*b2*dp2*IOmega - 1/4*N0^2/nbar^2*d2^2*IOmega - 1/2*N0/nbar*b2^2*d2*ITheta,
"S1|K1_2" -> -1/18*Ashot/nbar^2*b2*IGamma - 2/9*N0^2/nbar^2*d2*IGamma - 1/6*Ashot/nbar^2*dp2*IGamma - 2/9*N0/nbar*b2^2*ITheta0 - 2/3*N0/nbar*b2*d2*ITheta0,
"S1|K1_3" -> 3/28*Ashot/nbar^2*b2*IGamma + 3/7*N0^2/nbar^2*d2*IGamma + 9/28*Ashot/nbar^2*dp2*IGamma - 1/4*Ashot/nbar^2*b1*dp2*IGamma + 3/7*N0/nbar*b2^2*ITheta0 + 9/7*N0/nbar*b2*d2*ITheta0 - 1/4*Ashot/nbar^2*b2*dp1*IGamma - 2/3*N0^2/nbar^2*d1*d2*IGamma - N0/nbar*b1*b2*d2*ITheta0 - 2/3*N0/nbar*b2^2*d1*ITheta0,
"S1|K1_4" -> 1/84*Ashot/nbar^2*b1*dp2*IGamma + 1/84*Ashot/nbar^2*b2*dp1*IGamma + 1/24*Ashot/nbar^2*b2*dp2*IGammaP + 1/3*Ashot/nbar^2*b2*dpG*IGamma + 1/3*Ashot/nbar^2*gamma2*dp2*IGamma + 2/63*N0^2/nbar^2*d1*d2*IGamma + 1/18*N0^2/nbar^2*d2^2*IGammaP + 8/9*N0^2/nbar^2*d2*dG*IGamma + 1/21*N0/nbar*b1*b2*d2*ITheta0 + 2/63*N0/nbar*b2^2*d1*ITheta0 + 5/18*N0/nbar*b2^2*d2*IThetaP + 8/9*N0/nbar*b2^2*dG*ITheta0 + 4/3*N0/nbar*b2*gamma2*d2*ITheta0,
"S1|Tshot/nbar^3" -> -6*Ashot/nbar^2*b2*dp2*IOmega - 6*N0^2/nbar^2*d2^2*IOmega - 12*N0/nbar*b2^2*d2*ITheta,
"S1|t1/nbar^3" -> 1/14*Ashot/nbar^2*b1*dp2*IGamma + 1/14*Ashot/nbar^2*b2*dp1*IGamma + 1/4*Ashot/nbar^2*b2*dp2*IGammaP + 2*Ashot/nbar^2*b2*dpG*IGamma + 2*Ashot/nbar^2*gamma2*dp2*IGamma + 4/21*N0^2/nbar^2*d1*d2*IGamma + 1/3*N0^2/nbar^2*d2^2*IGammaP + 16/3*N0^2/nbar^2*d2*dG*IGamma + 2/7*N0/nbar*b1*b2*d2*ITheta0 + 4/21*N0/nbar*b2^2*d1*ITheta0 + 5/3*N0/nbar*b2^2*d2*IThetaP + 16/3*N0/nbar*b2^2*dG*ITheta0 + 8*N0/nbar*b2*gamma2*d2*ITheta0,
"S1|t6/nbar^3" -> 3/14*f*Ashot/nbar^2*b2*IGamma + 6/7*f*N0^2/nbar^2*d2*IGamma + 9/14*f*Ashot/nbar^2*dp2*IGamma + 1/6*f^2*Ashot/nbar^2*b2*IGamma + 2/3*f^2*N0^2/nbar^2*d2*IGamma + 1/2*f^2*Ashot/nbar^2*dp2*IGamma - 1/2*f*Ashot/nbar^2*b1*dp2*IGamma + 6/7*f*N0/nbar*b2^2*ITheta0 + 18/7*f*N0/nbar*b2*d2*ITheta0 - 1/2*f*Ashot/nbar^2*b2*dp1*IGamma - 4/3*f*N0^2/nbar^2*d1*d2*IGamma + 2/3*f^2*N0/nbar*b2^2*ITheta0 + 2*f^2*N0/nbar*b2*d2*ITheta0 - 2*f*N0/nbar*b1*b2*d2*ITheta0 - 4/3*f*N0/nbar*b2^2*d1*ITheta0
};
