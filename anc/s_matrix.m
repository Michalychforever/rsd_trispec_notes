(* s_matrix.m -- ancillary file of *)
(*   'Two-Loop Power Spectrum, One-Loop Bispectrum, and One-Loop Trispectrum of Galaxies in Redshift Space' (M. M. Ivanov) *)
(* CONTENT. Supplement Table II: the s matrix of supplement Eq. 28 (Sec. 3), *)
(*     Z_n[Rhat^(c)_{O,alpha}] = sum_X s_{(O,alpha,c),X} Z^ctr_{n,X} *)
(*                              + sum_T s_{(O,alpha,c),T} Theta^(n)_T , *)
(*   for every dressed stress label eq:locksplit, separated by the bias *)
(*   factor c in {v, b1, gamma2, gamma41, b2} it multiplies, over the minimal set *)
(*   eq:minimalset, for n = 1,2,3 at once.  A coefficient symbol X stands *)
(*   for its kernel per unit coefficient Z^ctr_{n,X}, a template symbol *)
(*   for Theta^(n)_T.  13 labels of the matter gauge (42 rows). *)
(*   KEY "R^(c)_O,alpha" with c in {v,b1,gamma2,gamma41,b2} and O in {delta, delta2, *)
(*   delta3, delta2r, deltar2, r, r2, (r2)r, rdelta} for delta, delta^2, *)
(*   delta^3, delta^2 r, delta r^2, r, r^2, (r^2)r, r delta. *)
(* LISTS. sMatrix: key -> sum_a s_a K_a (42);  sMatrixNames: key -> LaTeX (42). *)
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
(*     Th313 = Theta_{3,13}  (Z_3; it occurs only in the gamma2 and gamma41 rows, *)
(*     with 8 and -24 times the weight of the label in thetaDM, eq:Thetagamma) *)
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

sMatrix = {
"R^(v)_delta,1" -> -2/3*e1 + 118/693*e2 + 470/693*e3 + 4/99*e5 + ThVdelta1,
"R^(b1)_delta,1" -> 2/9*beta1 - 2/9*beta21 - 86/693*beta23 + 4/33*beta24 - 1/3*e3 + ThB1delta1,
"R^(gamma2)_delta,1" -> 2/3*beta23 - 4/3*beta24 + 23614/16533*beta32 + 4993/4509*beta33 - 11807/16533*beta34 + 23614/16533*beta35 + 4993/4509*beta36 + 4993/13527*beta37 - 9986/4509*beta38 - 90802/347193*beta311 - 23614/16533*beta312 + 2/9*v1 - 2/3*v5 + 8*Th313,
"R^(gamma41)_delta,1" -> 20474/5511*beta32 - 6997/1503*beta33 - 10237/5511*beta34 + 20474/5511*beta35 - 6997/1503*beta36 - 6997/4509*beta37 + 13994/1503*beta38 - 24818/16533*beta311 - 20474/5511*beta312 - 24*Th313,
"R^(b2)_delta,1" -> -1/9*v1,
"R^(v)_delta,2" -> -32/231*e2 - 80/231*e3 + ThVdelta2,
"R^(b1)_delta,2" -> 4/33*beta21 + 8/231*beta23 - 8/11*beta31 - 580/429*beta32 - 8/77*beta33 - 466/3003*beta34 + 4/39*beta35 - 16/77*beta36 - 8/231*beta37 + 16/539*beta39 - 4/273*beta311 - 4/39*beta312 - 160/693*v1 - 32/231*v2 + 32/231*v5,
"R^(gamma2)_delta,2" -> -64/33*beta32 + 32/33*beta34 - 64/33*beta35 + 64/231*beta311 + 64/33*beta312,
"R^(gamma41)_delta,2" -> 64/11*beta32 - 32/11*beta34 + 64/11*beta35 - 64/77*beta311 - 64/11*beta312,
"R^(v)_delta,3" -> -20/117*v1 - 5/39*v2 - 10/117*v6 + 10/39*f^(-1)*n3,
"R^(b1)_delta,3" -> 3/13*beta31 + 6/13*beta32 + 4/91*beta33 + 4/91*beta34 + 8/91*beta36 + 1/117*beta37 - 2/273*beta39,
"R^(v)_delta2,1" -> -16/33*e3 + ThVdeltasq1,
"R^(b1)_delta2,1" -> 4/33*beta21 - 8/11*beta31 - 580/429*beta32 - 16/231*beta33 - 362/3003*beta34 + 4/39*beta35 - 32/231*beta36 - 4/39*beta312 - 32/99*v1,
"R^(gamma2)_delta2,1" -> -64/33*beta32 + 32/33*beta34 - 64/33*beta35 + 64/33*beta312,
"R^(gamma41)_delta2,1" -> 64/11*beta32 - 32/11*beta34 + 64/11*beta35 - 64/11*beta312,
"R^(v)_delta2,2" -> -50/91*v1 - 20/91*v2,
"R^(b1)_delta2,2" -> 6/13*beta31 + 12/13*beta32 + 4/91*beta33 + 4/91*beta34 + 8/91*beta36,
"R^(v)_delta3,1" -> -5/13*v1,
"R^(b1)_delta3,1" -> 3/13*beta31 + 6/13*beta32,
"R^(v)_delta2r,1" -> 3785/3003*v1 + 32/77*v2 - 8/11*v3 - 3/2*ThVdeltasq1,
"R^(b1)_delta2r,1" -> 3/13*beta31 + 4/13*beta32 + 1/13*beta34 - 2/13*beta35 + 2/13*beta312,
"R^(v)_deltar2,1" -> ThVdeltarsq1,
"R^(b1)_deltar2,1" -> 3/13*beta31 + 4/13*beta32 + 1/26*beta33 + 3/26*beta34 - 2/13*beta35 + 1/13*beta36 + 1/78*beta37 - 1/13*beta38 + 2/13*beta312,
"R^(v)_r,1" -> -2/3*e1 - 64/693*e2 + 470/693*e3 + 4/9*e4 + 8/99*e5 + ThVr1,
"R^(b1)_r,1" -> 2/9*beta1 - 2/9*beta21 - 86/693*beta23 + 8/33*beta24 - 1/3*e3 - 2/3*beta31 - 4/3*beta32 - 86/693*beta33 - 86/693*beta34 - 172/693*beta36 - 5750/81081*beta37 - 11/117*beta38 + 8497/189189*beta39 + 5/78*beta310 - 1/42*beta311 - 940/2079*v1 - 100/231*v2 + 4/9*v3 + 100/231*v5 + 2*ThB1delta1,
"R^(gamma2)_r,1" -> 2/3*beta23 - 4/3*beta24 - 26252/16533*beta32 + 7982/4509*beta33 + 13126/16533*beta34 - 26252/16533*beta35 + 7982/4509*beta36 + 7982/13527*beta37 - 15964/4509*beta38 + 251260/347193*beta311 + 26252/16533*beta312 + 2/9*v1 - 2/3*v5 + 16*Th313,
"R^(gamma41)_r,1" -> 70340/5511*beta32 - 9986/1503*beta33 - 35170/5511*beta34 + 70340/5511*beta35 - 9986/1503*beta36 - 9986/4509*beta37 + 19972/1503*beta38 - 73684/16533*beta311 - 70340/5511*beta312 - 48*Th313,
"R^(b2)_r,1" -> -1/9*v1,
"R^(v)_r,2" -> 86/693*e2 - 80/231*e3 - 4/9*e4 - 4/99*e5 + 80128/2207205*v1 - 4547/18865*v2 - 52/105*v3 + 124/1617*v5 - 47591/63063*v6 - 124/1155*w1 - 52/105*w2 - 256/385*q1 + 22909/8085*f^(-1)*n3 + 113/35*ThVdelta1 + 761/140*ThVdelta2 - 67/28*ThVdeltasq1 + 38/105*ThVdeltarsq1 - 74/35*ThVr1,
"R^(b1)_r,2" -> 4/33*beta21 + 8/231*beta23 - 4/33*beta24 - 2/33*beta31 + 58/429*beta32 + 151/2574*beta33 - 179/2574*beta34 + 10/39*beta35 + 151/1287*beta36 + 7963/162162*beta37 + 20/117*beta38 - 2881/189189*beta39 - 37/273*beta310 - 8/273*beta311 - 10/39*beta312 + 460/2079*v1 + 68/231*v2 - 4/9*v3 - 68/231*v5 - ThB1delta1,
"R^(gamma2)_r,2" -> 1978/1837*beta32 - 2989/4509*beta33 - 989/1837*beta34 + 1978/1837*beta35 - 2989/4509*beta36 - 2989/13527*beta37 + 5978/4509*beta38 - 245870/347193*beta311 - 1978/1837*beta312 - 8*Th313,
"R^(gamma41)_r,2" -> -5934/1837*beta32 + 2989/1503*beta33 + 2967/1837*beta34 - 5934/1837*beta35 + 2989/1503*beta36 + 2989/4509*beta37 - 5978/1503*beta38 + 245870/115731*beta311 + 5934/1837*beta312 + 24*Th313,
"R^(v)_(r2)r,1" -> 75/143*v2 - 8/11*v3 - 10/11*v5 + 16/11*v6 + 14/11*w1 - 80/11*f^(-1)*n3 - 21/4*ThVdelta2 + 15/4*ThVdeltasq1,
"R^(b1)_(r2)r,1" -> 3/13*beta31 + 4/13*beta32 + 1/13*beta33 + 2/13*beta34 - 2/13*beta35 + 2/13*beta36 + 1/13*beta311 + 2/13*beta312,
"R^(v)_rdelta,1" -> 2/99*e2 - 8/33*e3 - 4/9*e4 - 4/99*e5 - 194448/245245*v1 - 152311/245245*v2 + 236/385*v3 + 18/49*v5 - 1712/1911*v6 - 18/35*w1 - 4/35*w2 + 24/35*q1 + 13219/3185*f^(-1)*n3 + 53/35*ThVdelta1 + 671/140*ThVdelta2 - 51/28*ThVdeltasq1 + 11/35*ThVdeltarsq1 - 44/35*ThVr1,
"R^(b1)_rdelta,1" -> 4/33*beta21 + 2/33*beta23 - 4/33*beta24 - 2/33*beta31 + 58/429*beta32 + 589/18018*beta33 - 1721/18018*beta34 + 10/39*beta35 + 589/9009*beta36 + 341/14742*beta37 + 11/117*beta38 + 121/17199*beta39 - 22/273*beta310 - 11/273*beta311 - 10/39*beta312 + 604/2079*v1 + 4/21*v2 - 4/9*v3 - 4/21*v5 - ThB1delta1,
"R^(gamma2)_rdelta,1" -> 1978/1837*beta32 - 2989/4509*beta33 - 989/1837*beta34 + 1978/1837*beta35 - 2989/4509*beta36 - 2989/13527*beta37 + 5978/4509*beta38 - 24818/49599*beta311 - 1978/1837*beta312 - 8*Th313,
"R^(gamma41)_rdelta,1" -> -5934/1837*beta32 + 2989/1503*beta33 + 2967/1837*beta34 - 5934/1837*beta35 + 2989/1503*beta36 + 2989/4509*beta37 - 5978/1503*beta38 + 24818/16533*beta311 + 5934/1837*beta312 + 24*Th313,
"R^(v)_r2,1" -> -2/9*e2 - 4/9*e4 - 4/99*e5 + 13282/22295*v1 - 4581/22295*v2 - 4/35*v3 + 18/49*v5 - 1957/1911*v6 - 18/35*w1 - 4/35*w2 + 24/35*q1 + 13219/3185*f^(-1)*n3 + 53/35*ThVdelta1 + 229/35*ThVdelta2 - 71/14*ThVdeltasq1 - 24/35*ThVdeltarsq1 - 44/35*ThVr1,
"R^(b1)_r2,1" -> 4/33*beta21 + 4/33*beta23 - 4/33*beta24 - 2/33*beta31 + 58/429*beta32 - 503/18018*beta33 - 2813/18018*beta34 + 10/39*beta35 - 503/9009*beta36 - 6077/162162*beta37 + 20/117*beta38 + 11159/189189*beta39 - 22/273*beta310 - 6/91*beta311 - 10/39*beta312 + 940/2079*v1 - 4/77*v2 - 4/9*v3 + 4/77*v5 - ThB1delta1,
"R^(gamma2)_r2,1" -> 1978/1837*beta32 - 2989/4509*beta33 - 989/1837*beta34 + 1978/1837*beta35 - 2989/4509*beta36 - 2989/13527*beta37 + 5978/4509*beta38 - 70/4509*beta311 - 1978/1837*beta312 - 8*Th313,
"R^(gamma41)_r2,1" -> -5934/1837*beta32 + 2989/1503*beta33 + 2967/1837*beta34 - 5934/1837*beta35 + 2989/1503*beta36 + 2989/4509*beta37 - 5978/1503*beta38 + 70/1503*beta311 + 5934/1837*beta312 + 24*Th313
};

sMatrixNames = {
"R^(v)_delta,1" -> "\\hat R^{(v)}_{\\delta,1}",
"R^(b1)_delta,1" -> "\\hat R^{(b_1)}_{\\delta,1}",
"R^(gamma2)_delta,1" -> "\\hat R^{(\\gamma_2)}_{\\delta,1}",
"R^(gamma41)_delta,1" -> "\\hat R^{(\\gamma_{41})}_{\\delta,1}",
"R^(b2)_delta,1" -> "\\hat R^{(b_2)}_{\\delta,1}",
"R^(v)_delta,2" -> "\\hat R^{(v)}_{\\delta,2}",
"R^(b1)_delta,2" -> "\\hat R^{(b_1)}_{\\delta,2}",
"R^(gamma2)_delta,2" -> "\\hat R^{(\\gamma_2)}_{\\delta,2}",
"R^(gamma41)_delta,2" -> "\\hat R^{(\\gamma_{41})}_{\\delta,2}",
"R^(v)_delta,3" -> "\\hat R^{(v)}_{\\delta,3}",
"R^(b1)_delta,3" -> "\\hat R^{(b_1)}_{\\delta,3}",
"R^(v)_delta2,1" -> "\\hat R^{(v)}_{\\delta^2,1}",
"R^(b1)_delta2,1" -> "\\hat R^{(b_1)}_{\\delta^2,1}",
"R^(gamma2)_delta2,1" -> "\\hat R^{(\\gamma_2)}_{\\delta^2,1}",
"R^(gamma41)_delta2,1" -> "\\hat R^{(\\gamma_{41})}_{\\delta^2,1}",
"R^(v)_delta2,2" -> "\\hat R^{(v)}_{\\delta^2,2}",
"R^(b1)_delta2,2" -> "\\hat R^{(b_1)}_{\\delta^2,2}",
"R^(v)_delta3,1" -> "\\hat R^{(v)}_{\\delta^3,1}",
"R^(b1)_delta3,1" -> "\\hat R^{(b_1)}_{\\delta^3,1}",
"R^(v)_delta2r,1" -> "\\hat R^{(v)}_{\\delta^2r,1}",
"R^(b1)_delta2r,1" -> "\\hat R^{(b_1)}_{\\delta^2r,1}",
"R^(v)_deltar2,1" -> "\\hat R^{(v)}_{\\delta r^2,1}",
"R^(b1)_deltar2,1" -> "\\hat R^{(b_1)}_{\\delta r^2,1}",
"R^(v)_r,1" -> "\\hat R^{(v)}_{r,1}",
"R^(b1)_r,1" -> "\\hat R^{(b_1)}_{r,1}",
"R^(gamma2)_r,1" -> "\\hat R^{(\\gamma_2)}_{r,1}",
"R^(gamma41)_r,1" -> "\\hat R^{(\\gamma_{41})}_{r,1}",
"R^(b2)_r,1" -> "\\hat R^{(b_2)}_{r,1}",
"R^(v)_r,2" -> "\\hat R^{(v)}_{r,2}",
"R^(b1)_r,2" -> "\\hat R^{(b_1)}_{r,2}",
"R^(gamma2)_r,2" -> "\\hat R^{(\\gamma_2)}_{r,2}",
"R^(gamma41)_r,2" -> "\\hat R^{(\\gamma_{41})}_{r,2}",
"R^(v)_(r2)r,1" -> "\\hat R^{(v)}_{(r^2)r,1}",
"R^(b1)_(r2)r,1" -> "\\hat R^{(b_1)}_{(r^2)r,1}",
"R^(v)_rdelta,1" -> "\\hat R^{(v)}_{r\\delta,1}",
"R^(b1)_rdelta,1" -> "\\hat R^{(b_1)}_{r\\delta,1}",
"R^(gamma2)_rdelta,1" -> "\\hat R^{(\\gamma_2)}_{r\\delta,1}",
"R^(gamma41)_rdelta,1" -> "\\hat R^{(\\gamma_{41})}_{r\\delta,1}",
"R^(v)_r2,1" -> "\\hat R^{(v)}_{r^2,1}",
"R^(b1)_r2,1" -> "\\hat R^{(b_1)}_{r^2,1}",
"R^(gamma2)_r2,1" -> "\\hat R^{(\\gamma_2)}_{r^2,1}",
"R^(gamma41)_r2,1" -> "\\hat R^{(\\gamma_{41})}_{r^2,1}"
};
