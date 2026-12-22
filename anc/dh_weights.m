(* dh_weights.m -- ancillary file of *)
(*   'Two-Loop Power Spectrum, One-Loop Bispectrum, and One-Loop Trispectrum of Galaxies in Redshift Space' (M. M. Ivanov) *)
(* CONTENT. Double-hard weights w^{O,(2m)}_{j,b}(rho) of supplement Eq. 32, *)
(*   P15(k)|_dh = 30 Z_1(k) P(k) sum_{m=0}^{2} k^{2m} sum_O b_O sum_{j,b} *)
(*       f^j mu^{2b} int_q int_p P(q) P(p) w^{O,(2m)}_{jb}(p/q) / q^{2m}, *)
(*   with O = vel included at b_vel = 1, rho = p/q, P = P_lin. *)
(*   dhWeights: the 103 tracer weights of supplement Sec. 7: 42 at k^4, *)
(*   43 at k^2, 18 at k^0. *)
(*   dhWeightsDM: the dark-matter weights of supplement Eq. 42 (k^4, 8 entries; *)
(*   w_{1,1} = 5 w_{0,0} by supplement Eq. 41 is not listed) and of supplement *)
(*   Eq. 43 (k^2, 4 entries; w^{(2)}_{1,1} = 5 w^{(2)}_{0,0} by the same *)
(*   relation, supplement Sec. 7, is not listed). *)
(*   Paper statements: w(rho) = rho^{-2m} w(1/rho); vel + b1 = DM; *)
(*   the bias-independent w_{5,3} of supplement Eq. 42 belongs to the velocity part *)
(*   and is not repeated in dhWeights; gamma211 has no double-hard limit. *)
(*   KEY "O|2m|j,b":  O = vel (bias-independent velocity terms), DM, or a *)
(*   bias coefficient (dhOperators gives the LaTeX), 2m in {4,2,0}. *)
(* SYMBOLS. rho = p/q;  L = Log[(1+rho)^2/(1-rho)^2] (kept as the symbol L). *)
(*   Operator names: b1..b5; gamma2, gamma2x (gamma_2^x), gamma2xx, gamma2xxx, *)
(*   gamma2sq (gamma_2^{sq}), gamma2sqx (gamma_2^{sq x}), gamma3, gamma3x, *)
(*   gamma3xx, gamma21, gamma21x, gamma21xx, gamma211x, gamma212, gamma22, *)
(*   gamma22x, gamma221, gamma23, gamma2x3 (gamma_{2x3}), gamma31, gamma31x, *)
(*   gamma311, gamma41  (x = \times; operators of eq:cubic--eq:O5LE). *)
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

dhWeights = {
"vel|4|1,1" -> 1/444972528000*(10915800*rho^12 - 4842775*rho^10 - 199476480*rho^8 + 419690926*rho^6 - 199476480*rho^4 - 4842775*rho^2 + 10915800)/(rho^8) - 1/16951334400*(103960*rho^14 - 80775*rho^12 - 1893643*rho^10 + 1870458*rho^8 + 1870458*rho^6 - 1893643*rho^4 - 80775*rho^2 + 103960)/(rho^9)*L,
"vel|4|2,1" -> 1/8557164000*(200340*rho^12 - 1575105*rho^10 - 1341872*rho^8 - 286102*rho^6 - 1341872*rho^4 - 1575105*rho^2 + 200340)/(rho^8) - 1/325987200*(1908*rho^14 - 15637*rho^12 - 7949*rho^10 + 21678*rho^8 + 21678*rho^6 - 7949*rho^4 - 15637*rho^2 + 1908)/(rho^9)*L,
"vel|4|2,2" -> 1/427858200*(22575*rho^12 + 156457*rho^10 - 823956*rho^8 + 2033408*rho^6 - 823956*rho^4 + 156457*rho^2 + 22575)/(rho^8) - 1/81496800*(1075*rho^14 + 7092*rho^12 - 41815*rho^10 + 33648*rho^8 + 33648*rho^6 - 41815*rho^4 + 7092*rho^2 + 1075)/(rho^9)*L,
"vel|4|3,2" -> 1/3704400*(663*rho^8 - 9622*rho^6 + 21170*rho^4 - 9622*rho^2 + 663)/(rho^6) - 17/4939200*(13*rho^10 - 193*rho^8 + 180*rho^6 + 180*rho^4 - 193*rho^2 + 13)/(rho^7)*L,
"vel|4|3,3" -> 1/1234800*(201*rho^8 - 403*rho^6 + 2648*rho^4 - 403*rho^2 + 201)/(rho^6) - 1/4939200*(201*rho^10 - 470*rho^8 + 269*rho^6 + 269*rho^4 - 470*rho^2 + 201)/(rho^7)*L,
"vel|4|4,2" -> 4/1575*rho^(-2),
"vel|4|4,3" -> 23/9450*rho^(-2),
"b1|4|0,0" -> 1/444972528000*(3537240*rho^12 + 37577225*rho^10 - 20582912*rho^8 + 158791790*rho^6 - 20582912*rho^4 + 37577225*rho^2 + 3537240)/(rho^8) - 1/16951334400*(33688*rho^14 + 346649*rho^12 - 318315*rho^10 - 62022*rho^8 - 62022*rho^6 - 318315*rho^4 + 346649*rho^2 + 33688)/(rho^9)*L,
"b1|4|1,1" -> 1/8557164000*(130200*rho^12 + 3706325*rho^10 + 1856960*rho^8 + 7197462*rho^6 + 1856960*rho^4 + 3706325*rho^2 + 130200)/(rho^8) - 1/325987200*(1240*rho^14 + 34885*rho^12 + 5809*rho^10 - 41934*rho^8 - 41934*rho^6 + 5809*rho^4 + 34885*rho^2 + 1240)/(rho^9)*L,
"b1|4|2,1" -> -1/11113200*(4329*rho^8 - 34980*rho^6 + 4082*rho^4 - 34980*rho^2 + 4329)/(rho^6) + 1/4939200*(481*rho^10 - 4047*rho^8 + 3566*rho^6 + 3566*rho^4 - 4047*rho^2 + 481)/(rho^7)*L,
"b1|4|2,2" -> -1/3704400*(207*rho^8 - 7545*rho^6 + 9680*rho^4 - 7545*rho^2 + 207)/(rho^6) + 1/1646400*(23*rho^10 - 846*rho^8 + 823*rho^6 + 823*rho^4 - 846*rho^2 + 23)/(rho^7)*L,
"b1|4|3,2" -> -1/9450*rho^(-2),
"b1|4|4,2" -> 1/1080*rho^(-2),
"b2|4|0,0" -> 1/152806500*(8250*rho^12 - 36130*rho^10 + 362916*rho^8 + 89055*rho^6 + 362916*rho^4 - 36130*rho^2 + 8250)/(rho^8) - 1/40748400*(550*rho^14 - 2592*rho^12 + 12582*rho^10 - 187*rho^8 - 187*rho^6 + 12582*rho^4 - 2592*rho^2 + 550)/(rho^9)*L,
"b2|4|1,1" -> -1/102900*(272*rho^4 - 161*rho^2 + 272)/(rho^4) - 23/58800*(rho^2 + 1)/(rho^3)*L,
"gamma2|4|0,0" -> 1/2139291000*(200340*rho^12 - 1575105*rho^10 - 1341872*rho^8 - 286102*rho^6 - 1341872*rho^4 - 1575105*rho^2 + 200340)/(rho^8) - 1/81496800*(1908*rho^14 - 15637*rho^12 - 7949*rho^10 + 21678*rho^8 + 21678*rho^6 - 7949*rho^4 - 15637*rho^2 + 1908)/(rho^9)*L,
"gamma2|4|1,1" -> 1/463050*(567*rho^8 - 5943*rho^6 + 8380*rho^4 - 5943*rho^2 + 567)/(rho^6) - 1/88200*(27*rho^10 - 292*rho^8 + 265*rho^6 + 265*rho^4 - 292*rho^2 + 27)/(rho^7)*L,
"gamma2|4|2,1" -> 16/1575*rho^(-2),
"b3|4|0,0" -> 1/3150*(rho^4 + 1)/(rho^4),
"b3|4|1,1" -> -1/1225*(rho^4 + 1)/(rho^4),
"gamma2x|4|0,0" -> 1/926100*(825*rho^12 - 3613*rho^10 + 24830*rho^8 + 936*rho^6 + 24830*rho^4 - 3613*rho^2 + 825)/(rho^8) - 1/1234800*(275*rho^14 - 1296*rho^12 + 6291*rho^10 - 2750*rho^8 - 2750*rho^6 + 6291*rho^4 - 1296*rho^2 + 275)/(rho^9)*L,
"gamma2x|4|1,1" -> 8/3675*(rho^4 + 1)/(rho^4),
"gamma3|4|0,0" -> 3/8575*(3*rho^8 - 29*rho^6 - 8*rho^4 - 29*rho^2 + 3)/(rho^6) - 9/34300*(rho^10 - 10*rho^8 + 9*rho^6 + 9*rho^4 - 10*rho^2 + 1)/(rho^7)*L,
"gamma21|4|0,0" -> -1/1323000*(720*rho^12 - 1875*rho^10 + 1464*rho^8 + 15350*rho^6 + 1464*rho^4 - 1875*rho^2 + 720)/(rho^8) + 1/117600*(16*rho^14 - 47*rho^12 + 45*rho^10 - 14*rho^8 - 14*rho^6 + 45*rho^4 - 47*rho^2 + 16)/(rho^9)*L,
"gamma21|4|1,1" -> -1/661500*(720*rho^12 - 1875*rho^10 + 1464*rho^8 + 15350*rho^6 + 1464*rho^4 - 1875*rho^2 + 720)/(rho^8) + 1/58800*(16*rho^14 - 47*rho^12 + 45*rho^10 - 14*rho^8 - 14*rho^6 + 45*rho^4 - 47*rho^2 + 16)/(rho^9)*L,
"gamma21|4|2,1" -> -8/675*rho^(-2),
"gamma22|4|0,0" -> -2/23625*(60*rho^12 - 235*rho^10 + 332*rho^8 + 230*rho^6 + 332*rho^4 - 235*rho^2 + 60)/(rho^8) + 1/3150*(4*rho^14 - 17*rho^12 + 27*rho^10 - 14*rho^8 - 14*rho^6 + 27*rho^4 - 17*rho^2 + 4)/(rho^9)*L,
"gamma22|4|1,1" -> -2/23625*(60*rho^12 - 235*rho^10 + 332*rho^8 + 230*rho^6 + 332*rho^4 - 235*rho^2 + 60)/(rho^8) + 1/3150*(4*rho^14 - 17*rho^12 + 27*rho^10 - 14*rho^8 - 14*rho^6 + 27*rho^4 - 17*rho^2 + 4)/(rho^9)*L,
"gamma31|4|0,0" -> 1/793800*(30*rho^12 + 10*rho^10 - 1611*rho^8 + 426*rho^6 - 1611*rho^4 + 10*rho^2 + 30)/(rho^8) - 1/1058400*(10*rho^14 - 539*rho^10 + 529*rho^8 + 529*rho^6 - 539*rho^4 + 10)/(rho^9)*L,
"gamma31|4|1,1" -> 1/793800*(30*rho^12 + 10*rho^10 - 1611*rho^8 + 426*rho^6 - 1611*rho^4 + 10*rho^2 + 30)/(rho^8) - 1/1058400*(10*rho^14 - 539*rho^10 + 529*rho^8 + 529*rho^6 - 539*rho^4 + 10)/(rho^9)*L,
"gamma23|4|0,0" -> -1/7938000*(1620*rho^12 - 8895*rho^10 + 27764*rho^8 + 6030*rho^6 + 27764*rho^4 - 8895*rho^2 + 1620)/(rho^8) + 1/2116800*(108*rho^14 - 629*rho^12 + 2039*rho^10 - 1518*rho^8 - 1518*rho^6 + 2039*rho^4 - 629*rho^2 + 108)/(rho^9)*L,
"gamma221|4|0,0" -> 1/1575*(3*rho^8 - 8*rho^6 - 22*rho^4 - 8*rho^2 + 3)/(rho^6) - 1/2100*(rho^10 - 3*rho^8 + 2*rho^6 + 2*rho^4 - 3*rho^2 + 1)/(rho^7)*L,
"gamma311|4|0,0" -> -1/3675*(3*rho^4 - 2*rho^2 + 3)/(rho^4) + 1/4900*(rho^6 - rho^4 - rho^2 + 1)/(rho^5)*L,
"gamma41|4|0,0" -> 1/178274250*(61950*rho^12 + 558460*rho^10 - 7209685*rho^8 + 5281538*rho^6 - 7209685*rho^4 + 558460*rho^2 + 61950)/(rho^8) - 1/6791400*(590*rho^14 + 5122*rho^12 - 70489*rho^10 + 64777*rho^8 + 64777*rho^6 - 70489*rho^4 + 5122*rho^2 + 590)/(rho^9)*L,
"gamma22x|4|0,0" -> 1/1575*(9*rho^12 - 33*rho^10 + 31*rho^8 + 18*rho^6 + 31*rho^4 - 33*rho^2 + 9)/(rho^8) - 1/700*(rho^14 - 4*rho^12 + 6*rho^10 - 3*rho^8 - 3*rho^6 + 6*rho^4 - 4*rho^2 + 1)/(rho^9)*L,
"gamma31x|4|0,0" -> -1/793800*(21*rho^12 + 7*rho^10 - 2454*rho^8 + 144*rho^6 - 2454*rho^4 + 7*rho^2 + 21)/(rho^8) + 1/1058400*(7*rho^14 - 621*rho^10 + 254*rho^8 + 254*rho^6 - 621*rho^4 + 7)/(rho^9)*L,
"gamma2xx|4|0,0" -> 8/1225*(rho^4 + 1)/(rho^4),
"gamma3x|4|0,0" -> -16/1225*(rho^4 + 1)/(rho^4),
"gamma2sq|4|0,0" -> 64/18375*(rho^4 + 1)/(rho^4),
"gamma21xx|4|0,0" -> -4/525*(rho^4 + 1)/(rho^4),
"gamma212|4|0,0" -> -32/7875*(rho^4 + 1)/(rho^4),
"gamma211x|4|0,0" -> 16/1575*(rho^4 + 1)/(rho^4),
"vel|2|1,1" -> 1/1135134000*(17280*rho^10 + 120495*rho^8 - 572759*rho^6 - 572759*rho^4 + 120495*rho^2 + 17280)/(rho^6) - 1/302702400*(1152*rho^12 + 7649*rho^10 - 40964*rho^8 + 64326*rho^6 - 40964*rho^4 + 7649*rho^2 + 1152)/(rho^7)*L,
"vel|2|2,1" -> -1/87318000*(4680*rho^10 - 12135*rho^8 + 9031*rho^6 + 9031*rho^4 - 12135*rho^2 + 4680)/(rho^6) + 1/23284800*(312*rho^12 - 913*rho^10 + 844*rho^8 - 486*rho^6 + 844*rho^4 - 913*rho^2 + 312)/(rho^7)*L,
"vel|2|2,2" -> 1/87318000*(14040*rho^10 - 10005*rho^8 - 69707*rho^6 - 69707*rho^4 - 10005*rho^2 + 14040)/(rho^6) - 1/23284800*(936*rho^12 - 979*rho^10 - 4508*rho^8 + 9102*rho^6 - 4508*rho^4 - 979*rho^2 + 936)/(rho^7)*L,
"vel|2|3,2" -> 1/52920*(3*rho^6 - 11*rho^4 - 11*rho^2 + 3)/(rho^4) - 1/70560*(rho^8 - 4*rho^6 + 6*rho^4 - 4*rho^2 + 1)/(rho^5)*L,
"b1|2|0,0" -> 1/103194000*(5760*rho^10 + 19365*rho^8 - 114653*rho^6 - 114653*rho^4 + 19365*rho^2 + 5760)/(rho^6) - 1/27518400*(384*rho^12 + 1163*rho^10 - 8108*rho^8 + 13122*rho^6 - 8108*rho^4 + 1163*rho^2 + 384)/(rho^7)*L,
"b1|2|1,1" -> 1/7276500*(1920*rho^10 + 6055*rho^8 - 36751*rho^6 - 36751*rho^4 + 6055*rho^2 + 1920)/(rho^6) - 1/1940400*(128*rho^12 + 361*rho^10 - 2596*rho^8 + 4214*rho^6 - 2596*rho^4 + 361*rho^2 + 128)/(rho^7)*L,
"b1|2|2,1" -> 1159/793800*(3*rho^6 - 11*rho^4 - 11*rho^2 + 3)/(rho^4) - 1159/1058400*(rho^8 - 4*rho^6 + 6*rho^4 - 4*rho^2 + 1)/(rho^5)*L,
"b1|2|2,2" -> 53/132300*(3*rho^6 - 11*rho^4 - 11*rho^2 + 3)/(rho^4) - 53/176400*(rho^8 - 4*rho^6 + 6*rho^4 - 4*rho^2 + 1)/(rho^5)*L,
"b1|2|3,2" -> 1/2520*(3*rho^6 - 11*rho^4 - 11*rho^2 + 3)/(rho^4) - 1/3360*(rho^8 - 4*rho^6 + 6*rho^4 - 4*rho^2 + 1)/(rho^5)*L,
"b2|2|0,0" -> -1/87318000*(13800*rho^10 - 215135*rho^8 + 743513*rho^6 + 743513*rho^4 - 215135*rho^2 + 13800)/(rho^6) + 1/23284800*(920*rho^12 - 14649*rho^10 + 21322*rho^8 - 15186*rho^6 + 21322*rho^4 - 14649*rho^2 + 920)/(rho^7)*L,
"b2|2|1,1" -> 1/105840*(189*rho^6 - 59*rho^4 - 59*rho^2 + 189)/(rho^4) - 1/33600*(15*rho^8 - 14*rho^6 - 2*rho^4 - 14*rho^2 + 15)/(rho^5)*L,
"b2|2|2,1" -> 1/7560*(9*rho^6 - 101*rho^4 - 101*rho^2 + 9)/(rho^4) - 1/3360*(rho^8 - 4*rho^6 + 6*rho^4 - 4*rho^2 + 1)/(rho^5)*L,
"gamma2|2|0,0" -> -1/21829500*(4680*rho^10 - 12135*rho^8 + 9031*rho^6 + 9031*rho^4 - 12135*rho^2 + 4680)/(rho^6) + 1/5821200*(312*rho^12 - 913*rho^10 + 844*rho^8 - 486*rho^6 + 844*rho^4 - 913*rho^2 + 312)/(rho^7)*L,
"gamma2|2|1,1" -> -59/26460*(3*rho^6 - 11*rho^4 - 11*rho^2 + 3)/(rho^4) + 59/35280*(rho^8 - 4*rho^6 + 6*rho^4 - 4*rho^2 + 1)/(rho^5)*L,
"gamma2|2|2,1" -> -1/2520*(3*rho^6 - 11*rho^4 - 11*rho^2 + 3)/(rho^4) + 1/3360*(rho^8 - 4*rho^6 + 6*rho^4 - 4*rho^2 + 1)/(rho^5)*L,
"gamma2|2|2,2" -> -1/2520*(3*rho^6 - 11*rho^4 - 11*rho^2 + 3)/(rho^4) + 1/3360*(rho^8 - 4*rho^6 + 6*rho^4 - 4*rho^2 + 1)/(rho^5)*L,
"b3|2|0,0" -> -61/37800*(rho^2 + 1)/(rho^2),
"b3|2|1,1" -> 1/6300*(rho^2 + 1)/(rho^2),
"b3|2|2,1" -> -1/360*(rho^2 + 1)/(rho^2),
"gamma2x|2|0,0" -> -1/396900*(1035*rho^10 - 12237*rho^8 + 22526*rho^6 + 22526*rho^4 - 12237*rho^2 + 1035)/(rho^6) + 1/176400*(115*rho^12 - 1398*rho^10 + 2261*rho^8 - 1956*rho^6 + 2261*rho^4 - 1398*rho^2 + 115)/(rho^7)*L,
"gamma2x|2|1,1" -> -2/4725*(rho^2 + 1)/(rho^2),
"gamma2x|2|2,1" -> 1/135*(rho^2 + 1)/(rho^2),
"gamma3|2|0,0" -> -3/980*(3*rho^6 - 11*rho^4 - 11*rho^2 + 3)/(rho^4) + 9/3920*(rho^8 - 4*rho^6 + 6*rho^4 - 4*rho^2 + 1)/(rho^5)*L,
"gamma21|2|0,0" -> 1/189000*(90*rho^10 - 315*rho^8 + 473*rho^6 + 473*rho^4 - 315*rho^2 + 90)/(rho^6) - 1/50400*(6*rho^12 - 23*rho^10 + 38*rho^8 - 42*rho^6 + 38*rho^4 - 23*rho^2 + 6)/(rho^7)*L,
"gamma21|2|1,1" -> 1/94500*(90*rho^10 - 315*rho^8 + 473*rho^6 + 473*rho^4 - 315*rho^2 + 90)/(rho^6) - 1/25200*(6*rho^12 - 23*rho^10 + 38*rho^8 - 42*rho^6 + 38*rho^4 - 23*rho^2 + 6)/(rho^7)*L,
"gamma21|2|2,1" -> -1/10800*(3*rho^6 - 11*rho^4 - 11*rho^2 + 3)/(rho^4) + 1/14400*(rho^8 - 4*rho^6 + 6*rho^4 - 4*rho^2 + 1)/(rho^5)*L,
"gamma21|2|2,2" -> 1/3600*(3*rho^6 - 11*rho^4 - 11*rho^2 + 3)/(rho^4) - 1/4800*(rho^8 - 4*rho^6 + 6*rho^4 - 4*rho^2 + 1)/(rho^5)*L,
"gamma22|2|0,0" -> 1/3375*(15*rho^10 - 85*rho^8 + 198*rho^6 + 198*rho^4 - 85*rho^2 + 15)/(rho^6) - 1/900*(rho^12 - 6*rho^10 + 15*rho^8 - 20*rho^6 + 15*rho^4 - 6*rho^2 + 1)/(rho^7)*L,
"gamma22|2|1,1" -> 1/3375*(15*rho^10 - 85*rho^8 + 198*rho^6 + 198*rho^4 - 85*rho^2 + 15)/(rho^6) - 1/900*(rho^12 - 6*rho^10 + 15*rho^8 - 20*rho^6 + 15*rho^4 - 6*rho^2 + 1)/(rho^7)*L,
"gamma31|2|0,0" -> 1/2268000*(60*rho^10 - 1915*rho^8 + 6567*rho^6 + 6567*rho^4 - 1915*rho^2 + 60)/(rho^6) - 1/604800*(4*rho^12 - 129*rho^10 + 480*rho^8 - 710*rho^6 + 480*rho^4 - 129*rho^2 + 4)/(rho^7)*L,
"gamma31|2|1,1" -> 1/2268000*(60*rho^10 - 1915*rho^8 + 6567*rho^6 + 6567*rho^4 - 1915*rho^2 + 60)/(rho^6) - 1/604800*(4*rho^12 - 129*rho^10 + 480*rho^8 - 710*rho^6 + 480*rho^4 - 129*rho^2 + 4)/(rho^7)*L,
"gamma23|2|0,0" -> 1/567000*(135*rho^10 - 1605*rho^8 + 4862*rho^6 + 4862*rho^4 - 1605*rho^2 + 135)/(rho^6) - 1/151200*(9*rho^12 - 110*rho^10 + 359*rho^8 - 516*rho^6 + 359*rho^4 - 110*rho^2 + 9)/(rho^7)*L,
"gamma221|2|0,0" -> -2/675*(3*rho^6 - 11*rho^4 - 11*rho^2 + 3)/(rho^4) + 1/450*(rho^8 - 4*rho^6 + 6*rho^4 - 4*rho^2 + 1)/(rho^5)*L,
"gamma311|2|0,0" -> -1/6300*(3*rho^6 - 11*rho^4 - 11*rho^2 + 3)/(rho^4) + 1/8400*(rho^8 - 4*rho^6 + 6*rho^4 - 4*rho^2 + 1)/(rho^5)*L,
"gamma41|2|0,0" -> 1/14553000*(5070*rho^10 - 353225*rho^8 + 1256739*rho^6 + 1256739*rho^4 - 353225*rho^2 + 5070)/(rho^6) - 1/3880800*(338*rho^12 - 23661*rho^10 + 91602*rho^8 - 136558*rho^6 + 91602*rho^4 - 23661*rho^2 + 338)/(rho^7)*L,
"gamma22x|2|0,0" -> -1/675*(9*rho^10 - 33*rho^8 + 40*rho^6 + 40*rho^4 - 33*rho^2 + 9)/(rho^6) + 1/300*(rho^12 - 4*rho^10 + 7*rho^8 - 8*rho^6 + 7*rho^4 - 4*rho^2 + 1)/(rho^7)*L,
"gamma31x|2|0,0" -> -1/113400*(3*rho^10 - 413*rho^8 + 706*rho^6 + 706*rho^4 - 413*rho^2 + 3)/(rho^6) + 1/151200*(rho^12 - 138*rho^10 + 215*rho^8 - 156*rho^6 + 215*rho^4 - 138*rho^2 + 1)/(rho^7)*L,
"gamma2xx|2|0,0" -> -8/525*(rho^2 + 1)/(rho^2),
"gamma3x|2|0,0" -> 16/525*(rho^2 + 1)/(rho^2),
"gamma2sq|2|0,0" -> -64/7875*(rho^2 + 1)/(rho^2),
"gamma21xx|2|0,0" -> 4/225*(rho^2 + 1)/(rho^2),
"gamma212|2|0,0" -> 32/3375*(rho^2 + 1)/(rho^2),
"gamma211x|2|0,0" -> -16/675*(rho^2 + 1)/(rho^2),
"b2|0|0,0" -> 1/396900*(705*rho^8 - 1880*rho^6 + 109458*rho^4 - 1880*rho^2 + 705)/(rho^4) - 47/105840*(rho^10 - 3*rho^8 + 2*rho^6 + 2*rho^4 - 3*rho^2 + 1)/(rho^5)*L,
"b3|0|0,0" -> 1/793800*(315*rho^8 - 840*rho^6 + 283334*rho^4 - 840*rho^2 + 315)/(rho^4) - 1/10080*(rho^10 - 3*rho^8 + 2*rho^6 + 2*rho^4 - 3*rho^2 + 1)/(rho^5)*L,
"gamma2x|0|0,0" -> 1/198450*(2865*rho^8 - 7640*rho^6 - 114114*rho^4 - 7640*rho^2 + 2865)/(rho^4) - 191/52920*(rho^10 - 3*rho^8 + 2*rho^6 + 2*rho^4 - 3*rho^2 + 1)/(rho^5)*L,
"gamma21x|0|0,0" -> -1/720*(3*rho^8 - 8*rho^6 - 22*rho^4 - 8*rho^2 + 3)/(rho^4) + 1/960*(rho^10 - 3*rho^8 + 2*rho^6 + 2*rho^4 - 3*rho^2 + 1)/(rho^5)*L,
"gamma22x|0|0,0" -> 1/270*(3*rho^8 - 8*rho^6 - 22*rho^4 - 8*rho^2 + 3)/(rho^4) - 1/360*(rho^10 - 3*rho^8 + 2*rho^6 + 2*rho^4 - 3*rho^2 + 1)/(rho^5)*L,
"gamma31x|0|0,0" -> 11/30240*(3*rho^8 - 8*rho^6 - 22*rho^4 - 8*rho^2 + 3)/(rho^4) - 11/40320*(rho^10 - 3*rho^8 + 2*rho^6 + 2*rho^4 - 3*rho^2 + 1)/(rho^5)*L,
"b4|0|0,0" -> 34/315,
"gamma2xx|0|0,0" -> 1/37800*(135*rho^8 - 360*rho^6 - 20702*rho^4 - 360*rho^2 + 135)/(rho^4) - 1/1120*(rho^10 - 3*rho^8 + 2*rho^6 + 2*rho^4 - 3*rho^2 + 1)/(rho^5)*L,
"gamma3x|0|0,0" -> -1/4200*(15*rho^8 - 40*rho^6 - 398*rho^4 - 40*rho^2 + 15)/(rho^4) + 1/1120*(rho^10 - 3*rho^8 + 2*rho^6 + 2*rho^4 - 3*rho^2 + 1)/(rho^5)*L,
"gamma2sq|0|0,0" -> -1/9450*(45*rho^8 - 120*rho^6 - 2602*rho^4 - 120*rho^2 + 45)/(rho^4) + 1/840*(rho^10 - 3*rho^8 + 2*rho^6 + 2*rho^4 - 3*rho^2 + 1)/(rho^5)*L,
"b5|0|0,0" -> 1/120,
"gamma2xxx|0|0,0" -> -4/45,
"gamma3xx|0|0,0" -> 2/45,
"gamma2sqx|0|0,0" -> 104/675,
"gamma2x3|0|0,0" -> -16/225,
"gamma21xx|0|0,0" -> -1/720*(3*rho^8 - 8*rho^6 - 86*rho^4 - 8*rho^2 + 3)/(rho^4) + 1/960*(rho^10 - 3*rho^8 + 2*rho^6 + 2*rho^4 - 3*rho^2 + 1)/(rho^5)*L,
"gamma212|0|0,0" -> 1/2700*(15*rho^8 - 40*rho^6 - 494*rho^4 - 40*rho^2 + 15)/(rho^4) - 1/720*(rho^10 - 3*rho^8 + 2*rho^6 + 2*rho^4 - 3*rho^2 + 1)/(rho^5)*L,
"gamma211x|0|0,0" -> 1/1080*(3*rho^8 - 8*rho^6 - 22*rho^4 - 8*rho^2 + 3)/(rho^4) - 1/1440*(rho^10 - 3*rho^8 + 2*rho^6 + 2*rho^4 - 3*rho^2 + 1)/(rho^5)*L
};

dhWeightsDM = {
"DM|4|5,3" -> 1/1080*rho^(-2),
"DM|4|4,2" -> 131/37800*rho^(-2),
"DM|4|4,3" -> 23/9450*rho^(-2),
"DM|4|3,2" -> 1/3704400*(663*rho^8 - 9622*rho^6 + 20778*rho^4 - 9622*rho^2 + 663)/(rho^6) - 17/4939200*(13*rho^10 - 193*rho^8 + 180*rho^6 + 180*rho^4 - 193*rho^2 + 13)/(rho^7)*L,
"DM|4|3,3" -> 1/1234800*(201*rho^8 - 403*rho^6 + 2648*rho^4 - 403*rho^2 + 201)/(rho^6) - 1/4939200*(201*rho^10 - 470*rho^8 + 269*rho^6 + 269*rho^4 - 470*rho^2 + 201)/(rho^7)*L,
"DM|4|2,1" -> 1/8557164000*(200340*rho^12 - 4908435*rho^10 + 25592728*rho^8 - 3429242*rho^6 + 25592728*rho^4 - 4908435*rho^2 + 200340)/(rho^8) - 1/325987200*(1908*rho^14 - 47383*rho^12 + 259153*rho^10 - 213678*rho^8 - 213678*rho^6 + 259153*rho^4 - 47383*rho^2 + 1908)/(rho^9)*L,
"DM|4|2,2" -> 1/855716400*(45150*rho^12 + 265097*rho^10 + 94983*rho^8 + 1830736*rho^6 + 94983*rho^4 + 265097*rho^2 + 45150)/(rho^8) - 1/162993600*(2150*rho^14 + 11907*rho^12 + 124*rho^10 - 14181*rho^8 - 14181*rho^6 + 124*rho^4 + 11907*rho^2 + 2150)/(rho^9)*L,
"DM|4|0,0" -> 1/444972528000*(3537240*rho^12 + 37577225*rho^10 - 20582912*rho^8 + 158791790*rho^6 - 20582912*rho^4 + 37577225*rho^2 + 3537240)/(rho^8) - 1/16951334400*(33688*rho^14 + 346649*rho^12 - 318315*rho^10 - 62022*rho^8 - 62022*rho^6 - 318315*rho^4 + 346649*rho^2 + 33688)/(rho^9)*L,
"DM|2|0,0" -> 1/103194000*(5760*rho^10 + 19365*rho^8 - 114653*rho^6 - 114653*rho^4 + 19365*rho^2 + 5760)/(rho^6) - 1/27518400*(384*rho^12 + 1163*rho^10 - 8108*rho^8 + 13122*rho^6 - 8108*rho^4 + 1163*rho^2 + 384)/(rho^7)*L,
"DM|2|2,1" -> -1/87318000*(4680*rho^10 - 394605*rho^8 + 1411421*rho^6 + 1411421*rho^4 - 394605*rho^2 + 4680)/(rho^6) + 1/23284800*(312*rho^12 - 26411*rho^10 + 102836*rho^8 - 153474*rho^6 + 102836*rho^4 - 26411*rho^2 + 312)/(rho^7)*L,
"DM|2|2,2" -> 1/87318000*(14040*rho^10 + 94935*rho^8 - 454487*rho^6 - 454487*rho^4 + 94935*rho^2 + 14040)/(rho^6) - 1/23284800*(936*rho^12 + 6017*rho^10 - 32492*rho^8 + 51078*rho^6 - 32492*rho^4 + 6017*rho^2 + 936)/(rho^7)*L,
"DM|2|3,2" -> 11/26460*(3*rho^6 - 11*rho^4 - 11*rho^2 + 3)/(rho^4) - 11/35280*(rho^8 - 4*rho^6 + 6*rho^4 - 4*rho^2 + 1)/(rho^5)*L
};

dhOperators = {
"vel" -> "{\\rm vel}",
"b1" -> "b_1",
"b2" -> "b_2",
"gamma2" -> "\\gamma_2",
"b3" -> "b_3",
"gamma2x" -> "\\gamma_2^\\times",
"gamma3" -> "\\gamma_3",
"gamma21" -> "\\gamma_{21}",
"gamma22" -> "\\gamma_{22}",
"gamma31" -> "\\gamma_{31}",
"gamma23" -> "\\gamma_{23}",
"gamma221" -> "\\gamma_{221}",
"gamma311" -> "\\gamma_{311}",
"gamma41" -> "\\gamma_{41}",
"gamma22x" -> "\\gamma_{22}^\\times",
"gamma31x" -> "\\gamma_{31}^\\times",
"gamma2xx" -> "\\gamma_2^{\\times\\times}",
"gamma3x" -> "\\gamma_3^\\times",
"gamma2sq" -> "\\gamma_2^{sq}",
"gamma21xx" -> "\\gamma_{21}^{\\times\\times}",
"gamma212" -> "\\gamma_{212}",
"gamma211x" -> "\\gamma_{211}^\\times",
"gamma21x" -> "\\gamma_{21}^\\times",
"b4" -> "b_4",
"b5" -> "b_5",
"gamma2xxx" -> "\\gamma_2^{\\times\\times\\times}",
"gamma3xx" -> "\\gamma_3^{\\times\\times}",
"gamma2sqx" -> "\\gamma_2^{sq\\times}",
"gamma2x3" -> "\\gamma_{2\\times3}"
};
