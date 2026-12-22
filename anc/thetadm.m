(* thetadm.m -- ancillary file of *)
(*   'Two-Loop Power Spectrum, One-Loop Bispectrum, and One-Loop Trispectrum of Galaxies in Redshift Space' (M. M. Ivanov) *)
(* CONTENT. Supplement Table V: theta^DM_a, the divergent parts of the *)
(*   49 amplitudes of eq:model at the matter point, in units of *)
(*   sigma^2_{-2}(Lambda) (coefficients X, not kappa_p X).  Keys are the *)
(*   kernels K_a of the minimal set eq:minimalset, in that order. *)
(*   Relations of the table caption: e4 = varepsilon_4, e5 = varepsilon_5 = c^pi_5, *)
(*   e2 = varepsilon_2 + (2/7) varepsilon_theta - (f/2) c_6^*, *)
(*   e1 = 3 epsilon_1 - (f/2) c_1^*, -beta1 = epsilon_1 = 61/630; *)
(*   beta22, v4 and Th313 vanish identically for the matter. *)
(* LISTS. thetaDM: key -> value (49);  thetaDMNames: key -> LaTeX name (49). *)
(* SYMBOLS. *)
(*   Minimal set {K_a} of eq:minimalset (49 kernels; same names as the paper): *)
(*     beta1, e1, c2                                   (Z_1) *)
(*     beta21..beta24, e2..e5, c4, c5, c7              (Z_2) *)
(*     e5 = the non-local velocity kernel (stress sector, eq:DMkernels): *)
(*     alpha9 = f e5 = (4/99) f thetaDM for every tracer, eq:alpha9DM, for *)
(*     stress coefficients that grow as D^2 (general time dependence: app:timedep). *)
(*     beta31..beta39, beta310, beta311, beta312 = beta_{3,1}..beta_{3,12}, *)
(*     v1..v6, w1, w2, q1, ell3, ell4, ell5 (= ell_3..5), *)
(*     n1, n2, n3, p3, *)
(*     ThVdelta1 = Theta^{(v)}_{delta,1},   ThVdelta2 = Theta^{(v)}_{delta,2}, *)
(*     ThVdeltasq1 = Theta^{(v)}_{delta^2,1}, ThVdeltarsq1 = Theta^{(v)}_{delta r^2,1}, *)
(*     ThVr1 = Theta^{(v)}_{r,1},           ThB1delta1 = Theta^{(b_1)}_{delta,1}, *)
(*     Th313 = Theta_{3,13}  (Z_3) *)
(*     f = growth rate. *)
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

thetaDM = {
"beta1" -> -61/630,
"e1" -> 61/210 + 83/210*f,
"c2" -> -46/105 - 1/3*f,
"beta21" -> -2096/33957,
"beta22" -> 0,
"beta23" -> -1671/37730,
"beta24" -> 1336/18865,
"e2" -> 793/15435 - 79/1715*f,
"e3" -> 61459/679140 + 95/343*f,
"e4" -> 6997/15435,
"e5" -> 1336/56595,
"c4" -> -117/1715,
"c5" -> -5366/5145 - 83/105*f,
"c7" -> 51/70 + 1/3*f,
"beta31" -> -152408/441441,
"beta32" -> -182356/315315,
"beta33" -> -56302/1716715,
"beta34" -> -1373276/15450435,
"beta35" -> 22508/200655,
"beta36" -> -112604/1716715,
"beta37" -> -312779/25282530,
"beta38" -> -932/40131,
"beta39" -> -7829383/648918270,
"beta310" -> 4171/86436,
"beta311" -> 55337/1872780,
"beta312" -> -22508/200655,
"v1" -> -19776378917/13627283670 + 29693/713097*f,
"v2" -> -510475631/2271213945 - 3943/36015*f,
"v3" -> 2895082/3565485,
"v4" -> 0,
"v5" -> -1865971/9983358,
"v6" -> 1139820251/1946754810 + 7904/169785*f,
"w1" -> 2346241/7130970,
"w2" -> -38491/324135,
"q1" -> -193882/396165,
"ell3" -> -880444/1188495 - 190/343*f,
"ell4" -> -73/495,
"ell5" -> 47548/396165 + 158/1715*f,
"n1" -> 591929/339570 + 83/105*f,
"n2" -> 65017/679140,
"n3" -> -826697059/324459135*f^(-1) - 55376/169785,
"p3" -> -142/385,
"ThVdelta1" -> -33181/36015,
"ThVdelta2" -> -116686/36015,
"ThVdeltasq1" -> 1472167/432180,
"ThVdeltarsq1" -> -400733/648270,
"ThVr1" -> 54223/72030,
"ThB1delta1" -> 1002/1715,
"Th313" -> 0
};

thetaDMNames = {
"beta1" -> "\\beta_1",
"e1" -> "e_1",
"c2" -> "c_2",
"beta21" -> "\\beta_{2,1}",
"beta22" -> "\\beta_{2,2}",
"beta23" -> "\\beta_{2,3}",
"beta24" -> "\\beta_{2,4}",
"e2" -> "e_2",
"e3" -> "e_3",
"e4" -> "e_4",
"e5" -> "e_5",
"c4" -> "c_4",
"c5" -> "c_5",
"c7" -> "c_7",
"beta31" -> "\\beta_{3,1}",
"beta32" -> "\\beta_{3,2}",
"beta33" -> "\\beta_{3,3}",
"beta34" -> "\\beta_{3,4}",
"beta35" -> "\\beta_{3,5}",
"beta36" -> "\\beta_{3,6}",
"beta37" -> "\\beta_{3,7}",
"beta38" -> "\\beta_{3,8}",
"beta39" -> "\\beta_{3,9}",
"beta310" -> "\\beta_{3,10}",
"beta311" -> "\\beta_{3,11}",
"beta312" -> "\\beta_{3,12}",
"v1" -> "v_1",
"v2" -> "v_2",
"v3" -> "v_3",
"v4" -> "v_4",
"v5" -> "v_5",
"v6" -> "v_6",
"w1" -> "w_1",
"w2" -> "w_2",
"q1" -> "q_1",
"ell3" -> "\\ell_3",
"ell4" -> "\\ell_4",
"ell5" -> "\\ell_5",
"n1" -> "n_1",
"n2" -> "n_2",
"n3" -> "n_3",
"p3" -> "p_3",
"ThVdelta1" -> "\\Theta^{(v)}_{\\delta,1}",
"ThVdelta2" -> "\\Theta^{(v)}_{\\delta,2}",
"ThVdeltasq1" -> "\\Theta^{(v)}_{\\delta^2,1}",
"ThVdeltarsq1" -> "\\Theta^{(v)}_{\\delta r^2,1}",
"ThVr1" -> "\\Theta^{(v)}_{r,1}",
"ThB1delta1" -> "\\Theta^{(b_1)}_{\\delta,1}",
"Th313" -> "\\Theta_{3,13}"
};
