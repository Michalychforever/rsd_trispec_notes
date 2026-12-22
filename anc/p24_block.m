(* p24_block.m -- ancillary file of *)
(*   'Two-Loop Power Spectrum, One-Loop Bispectrum, and One-Loop Trispectrum of Galaxies in Redshift Space' (M. M. Ivanov) *)
(* CONTENT. Supplement Table VII (Sec. 6, the P^ctr_24 block): the third *)
(*   term of eq:fitmodel projected exactly on the ten P22-type functions of *)
(*   eq:Xlist, *)
(*     sum H m mu^{2c} Xtilde_j *)
(*       = 4 sum_{i=1}^{14} alpha_i int_q Z_2(q,k-q) Z_2^{ctr,i}(q,k-q) P(q) P(|k-q|). *)
(*   One entry per row of the table (102 rows), in the order of the table. *)
(*   KEY "F|m|n":  F = function (k2X3..k2X9 = k^2 X_3..k^2 X_9; X10, X11, X12 *)
(*   = X_10, X_11, X_12), m = bias monomial of the one-loop templates *)
(*   (1, b1, b2, gamma2), n = 2c, the power of mu (mu^n). *)
(*   VALUE: the coefficient H, linear in alpha1..alpha14 (the alpha_i of *)
(*   eq:fitmodel) with polynomial f dependence (f-power of the slot included). *)
(* SYMBOLS. alpha1..alpha14 = alpha_1..alpha_14;  f = growth rate. *)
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

p24Block = {
"k2X3|1|2" -> 2*f*alpha1,
"k2X3|1|4" -> 4*f^2*alpha1 + 2*f*alpha2,
"k2X3|1|6" -> 2*f^3*alpha1 + 4*f^2*alpha2 + 2*f*alpha3,
"k2X3|1|8" -> 2*f^3*alpha2 + 4*f^2*alpha3,
"k2X3|1|10" -> 2*f^3*alpha3,
"k2X3|b1|0" -> 2*alpha1,
"k2X3|b1|2" -> 4*f*alpha1 + 2*alpha2,
"k2X3|b1|4" -> 2*f^2*alpha1 + 4*f*alpha2 + 2*alpha3,
"k2X3|b1|6" -> 2*f^2*alpha2 + 4*f*alpha3,
"k2X3|b1|8" -> 2*f^2*alpha3,
"k2X4|1|2" -> 2*f*alpha4 + (3/5*f - 7/20*f^2)*alpha7,
"k2X4|1|4" -> (-9/5*f^2 - 21/10*f^3)*alpha1 + (-3/10*f^2 + 21/80*f^3)*alpha2 + 2*f^2*alpha4 + 21/20*f^2*alpha7 + (2/5*f + 21/20*f^2)*alpha8 + (7/5*f + 7/20*f^2)*alpha9 + (3/10*f - 21/80*f^2)*alpha10 + 2*f*alpha11 + (3/10*f - 21/80*f^2)*alpha12 + 2*f*alpha13,
"k2X4|1|6" -> 1/2*f^3*alpha1 + (-11/10*f^2 - 21/8*f^3)*alpha2 - 3/4*f^2*alpha8 + 19/20*f^2*alpha9 + (11/10*f + 21/8*f^2)*alpha10 + 2*f^2*alpha11 + (11/10*f + 21/8*f^2)*alpha12 + 2*f^2*alpha13,
"k2X4|1|8" -> 17/16*f^3*alpha2 - 17/16*f^2*alpha10 - 17/16*f^2*alpha12,
"k2X4|b1|0" -> 2*alpha4 + alpha7,
"k2X4|b1|2" -> (-f - 7/5*f^2)*alpha1 - 1/2*f*alpha2 + 2*f*alpha4 + 7/5*f*alpha7 + 7/10*f*alpha8 + alpha9 + 1/2*alpha10 + 2*alpha11 + 1/2*alpha12 + 2*alpha13,
"k2X4|b1|4" -> 6/5*f^2*alpha1 + (-1/2*f - 21/10*f^2)*alpha2 - 11/10*f*alpha8 + 3/5*f*alpha9 + (1/2 + 21/10*f)*alpha10 + 2*f*alpha11 + (1/2 + 21/10*f)*alpha12 + 2*f*alpha13,
"k2X4|b1|6" -> 3/2*f^2*alpha2 - 3/2*f*alpha10 - 3/2*f*alpha12,
"k2X4|b2|0" -> alpha1,
"k2X4|b2|2" -> f*alpha1 + alpha2,
"k2X4|b2|4" -> f*alpha2 + alpha3,
"k2X4|b2|6" -> f*alpha3,
"k2X4|gamma2|0" -> -7/5*alpha7,
"k2X4|gamma2|2" -> -14/5*f*alpha1 + 7/10*f*alpha2 + 7/5*alpha8 + 7/5*alpha9 - 7/10*alpha10 - 7/10*alpha12,
"k2X4|gamma2|4" -> -21/10*f*alpha2 + 21/10*alpha10 + 21/10*alpha12,
"k2X5|1|2" -> (2/7*f + 1/4*f^2)*alpha1 + f*alpha5 + (3/10*f - 7/40*f^2)*alpha7,
"k2X5|1|4" -> (-61/140*f^2 - 3/10*f^3)*alpha1 + (2/7*f + 7/20*f^2 + 21/160*f^3)*alpha2 + f^2*alpha5 + 21/40*f^2*alpha7 + (1/5*f + 11/40*f^2)*alpha8 + (7/10*f + 7/40*f^2)*alpha9 + (-1/10*f - 21/160*f^2)*alpha10 + (3/20*f - 21/160*f^2)*alpha12 + f*alpha13,
"k2X5|1|6" -> -1/14*f^3*alpha1 + (-47/140*f^2 - 5/16*f^3)*alpha2 + (2/7*f + 1/2*f^2)*alpha3 - 1/8*f^2*alpha8 + 19/40*f^2*alpha9 + (3/10*f + 9/16*f^2)*alpha10 + (11/20*f + 13/16*f^2)*alpha12 + f^2*alpha13 - 2/7*f*alpha14,
"k2X5|1|8" -> -9/224*f^3*alpha2 + (3/14*f^2 + 1/2*f^3)*alpha3 - 9/32*f^2*alpha10 - 1/32*f^2*alpha12 - 2/7*f^2*alpha14,
"k2X5|1|10" -> -1/14*f^3*alpha3,
"k2X5|b1|0" -> alpha5 + 1/2*alpha7,
"k2X5|b1|2" -> (-4/7*f - 1/5*f^2)*alpha1 + f*alpha5 + 7/10*f*alpha7 + 1/10*f*alpha8 + 1/2*alpha9 + 1/4*alpha12 + alpha13,
"k2X5|b1|4" -> 1/35*f^2*alpha1 + (-4/7*f - 3/10*f^2)*alpha2 + 1/4*f*alpha3 - 3/10*f*alpha8 + 3/10*f*alpha9 + 3/10*f*alpha10 + (1/4 + 11/20*f)*alpha12 + f*alpha13 - 2/7*alpha14,
"k2X5|b1|6" -> -1/14*f^2*alpha2 + (-9/28*f + 1/4*f^2)*alpha3 - 1/2*f*alpha10 - 1/4*f*alpha12 - 2/7*f*alpha14,
"k2X5|b1|8" -> -9/28*f^2*alpha3,
"k2X5|gamma2|0" -> alpha1 - 7/10*alpha7,
"k2X5|gamma2|2" -> -2/5*f*alpha1 + (1 + 7/20*f)*alpha2 + 7/10*alpha8 + 7/10*alpha9 - 7/20*alpha10 - 7/20*alpha12,
"k2X5|gamma2|4" -> -1/20*f*alpha2 + alpha3 + 21/20*alpha10 + 21/20*alpha12,
"k2X5|gamma2|6" -> f*alpha3,
"k2X6|1|2" -> 4*f*alpha6,
"k2X6|1|4" -> 4*f^2*alpha6,
"k2X6|b1|0" -> 4*alpha6,
"k2X6|b1|2" -> 4*f*alpha6,
"k2X6|b2|0" -> 4*alpha4,
"k2X6|b2|2" -> -6*f*alpha1 + 2*alpha8 + 4*alpha9 + 4*alpha11 + 4*alpha13,
"k2X6|b2|4" -> -4*f*alpha2 + 4*alpha10 + 4*alpha12,
"k2X7|1|2" -> (4/7*f + 1/2*f^2)*alpha4 + f*alpha6 + (2/5*f + 7/20*f^2)*alpha7,
"k2X7|1|4" -> (-2/35*f^2 - 13/20*f^3)*alpha1 + (-1/5*f^2 - 21/80*f^3)*alpha2 - 1/14*f^2*alpha4 + f^2*alpha6 - 1/20*f^2*alpha7 + (-4/35*f + 1/5*f^2)*alpha8 + (6/35*f + 3/20*f^2)*alpha9 + (1/5*f + 21/80*f^2)*alpha10 + (4/7*f + 1/2*f^2)*alpha11 + (1/5*f + 21/80*f^2)*alpha12 + (4/7*f + 1/2*f^2)*alpha13,
"k2X7|1|6" -> 17/28*f^3*alpha1 + (1/35*f^2 - 3/8*f^3)*alpha2 - 2/7*f^2*alpha8 - 3/140*f^2*alpha9 + (-1/35*f + 3/8*f^2)*alpha10 - 1/14*f^2*alpha11 + (-1/35*f + 3/8*f^2)*alpha12 - 1/14*f^2*alpha13,
"k2X7|1|8" -> 57/112*f^3*alpha2 - 57/112*f^2*alpha10 - 57/112*f^2*alpha12,
"k2X7|b1|0" -> alpha6,
"k2X7|b1|2" -> -3/5*f^2*alpha1 - 4/7*f*alpha4 + f*alpha6 - 2/5*f*alpha7 + 3/10*f*alpha8,
"k2X7|b1|4" -> 23/35*f^2*alpha1 - 2/5*f^2*alpha2 - 13/70*f*alpha8 - 6/35*f*alpha9 + 2/5*f*alpha10 - 4/7*f*alpha11 + 2/5*f*alpha12 - 4/7*f*alpha13,
"k2X7|b1|6" -> 4/7*f^2*alpha2 - 4/7*f*alpha10 - 4/7*f*alpha12,
"k2X7|b2|0" -> alpha5,
"k2X7|b2|2" -> -9/7*f*alpha1 + 1/4*f*alpha2 + 1/2*alpha8 + alpha9 - 1/4*alpha10 + alpha13,
"k2X7|b2|4" -> -29/28*f*alpha2 + 1/4*f*alpha3 + 3/4*alpha10 + alpha12 - 2/7*alpha14,
"k2X7|b2|6" -> -1/28*f*alpha3,
"k2X7|gamma2|0" -> 2*alpha4 + 7/5*alpha7,
"k2X7|gamma2|2" -> -1/5*f*alpha1 - 7/10*f*alpha2 - 2/5*alpha8 + 3/5*alpha9 + 7/10*alpha10 + 2*alpha11 + 7/10*alpha12 + 2*alpha13,
"k2X7|gamma2|4" -> 1/10*f*alpha2 - 1/10*alpha10 - 1/10*alpha12,
"k2X8|1|2" -> (4/7*f + 1/2*f^2)*alpha5 + (2/5*f + 7/20*f^2)*alpha7,
"k2X8|1|4" -> (16/245*f^2 + 6/35*f^3)*alpha1 + (-2/35*f^2 - 3/40*f^3)*alpha2 - 1/14*f^2*alpha5 - 1/20*f^2*alpha7 + (-4/35*f - 11/70*f^2)*alpha8 + (6/35*f + 3/20*f^2)*alpha9 + (2/35*f + 3/40*f^2)*alpha10 + (1/5*f + 21/80*f^2)*alpha12 + (4/7*f + 1/2*f^2)*alpha13,
"k2X8|1|6" -> -6/49*f^3*alpha1 + (2/245*f^2 + 5/28*f^3)*alpha2 + (1/7*f^2 + 3/16*f^3)*alpha3 + 1/14*f^2*alpha8 - 3/140*f^2*alpha9 + (-6/35*f - 9/28*f^2)*alpha10 + (-1/35*f - 19/56*f^2)*alpha12 - 1/14*f^2*alpha13 + (-8/49*f - 1/7*f^2)*alpha14,
"k2X8|1|8" -> -55/392*f^3*alpha2 + (-1/49*f^2 - 9/56*f^3)*alpha3 + 9/56*f^2*alpha10 + 23/112*f^2*alpha12 + 1/49*f^2*alpha14,
"k2X8|1|10" -> 51/784*f^3*alpha3,
"k2X8|b1|2" -> 4/35*f^2*alpha1 - 4/7*f*alpha5 - 2/5*f*alpha7 - 2/35*f*alpha8,
"k2X8|b1|4" -> -44/245*f^2*alpha1 + 6/35*f^2*alpha2 + 6/35*f*alpha8 - 6/35*f*alpha9 - 6/35*f*alpha10 - 11/35*f*alpha12 - 4/7*f*alpha13,
"k2X8|b1|6" -> -6/49*f^2*alpha2 - 1/7*f^2*alpha3 + 2/7*f*alpha10 + 1/7*f*alpha12 + 8/49*f*alpha14,
"k2X8|b1|8" -> 1/49*f^2*alpha3,
"k2X8|gamma2|0" -> 2*alpha5 + 7/5*alpha7,
"k2X8|gamma2|2" -> 8/35*f*alpha1 - 1/5*f*alpha2 - 2/5*alpha8 + 3/5*alpha9 + 1/5*alpha10 + 7/10*alpha12 + 2*alpha13,
"k2X8|gamma2|4" -> 1/35*f*alpha2 + 1/2*f*alpha3 - 3/5*alpha10 - 1/10*alpha12 - 4/7*alpha14,
"k2X8|gamma2|6" -> -1/14*f*alpha3,
"k2X9|1|4" -> 2*f^3*alpha1,
"k2X9|1|6" -> -2*f^3*alpha1 + 2*f^3*alpha2,
"k2X9|1|8" -> -2*f^3*alpha2 + 2*f^3*alpha3,
"k2X9|1|10" -> -2*f^3*alpha3,
"k2X9|b1|2" -> 2*f^2*alpha1,
"k2X9|b1|4" -> -2*f^2*alpha1 + 2*f^2*alpha2,
"k2X9|b1|6" -> -2*f^2*alpha2 + 2*f^2*alpha3,
"k2X9|b1|8" -> -2*f^2*alpha3,
"X10|1|2" -> (-6/5*f + 7/10*f^2)*alpha7,
"X10|1|4" -> (-12/5*f^2 + 21/5*f^3)*alpha1 + (3/5*f^2 - 21/40*f^3)*alpha2 - 21/10*f^2*alpha7 + (6/5*f - 21/10*f^2)*alpha8 + (6/5*f - 7/10*f^2)*alpha9 + (-3/5*f + 21/40*f^2)*alpha10 + (-3/5*f + 21/40*f^2)*alpha12,
"X10|1|6" -> -7*f^3*alpha1 + (-9/5*f^2 + 21/4*f^3)*alpha2 + 7/2*f^2*alpha8 + 21/10*f^2*alpha9 + (9/5*f - 21/4*f^2)*alpha10 + (9/5*f - 21/4*f^2)*alpha12,
"X10|1|8" -> -49/8*f^3*alpha2 + 49/8*f^2*alpha10 + 49/8*f^2*alpha12,
"X10|b1|0" -> -2*alpha7,
"X10|b1|2" -> (-4*f + 14/5*f^2)*alpha1 + f*alpha2 - 14/5*f*alpha7 + (2 - 7/5*f)*alpha8 + 2*alpha9 - alpha10 - alpha12,
"X10|b1|4" -> -42/5*f^2*alpha1 + (-3*f + 21/5*f^2)*alpha2 + 21/5*f*alpha8 + 14/5*f*alpha9 + (3 - 21/5*f)*alpha10 + (3 - 21/5*f)*alpha12,
"X10|b1|6" -> -7*f^2*alpha2 + 7*f*alpha10 + 7*f*alpha12,
"X10|gamma2|0" -> 14/5*alpha7,
"X10|gamma2|2" -> 28/5*f*alpha1 - 7/5*f*alpha2 - 14/5*alpha8 - 14/5*alpha9 + 7/5*alpha10 + 7/5*alpha12,
"X10|gamma2|4" -> 21/5*f*alpha2 - 21/5*alpha10 - 21/5*alpha12,
"X11|b2|0" -> alpha6,
"X12|1|2" -> (-6/7*f + 1/2*f^2)*alpha6,
"X12|1|4" -> -3/2*f^2*alpha6,
"X12|b1|0" -> -10/7*alpha6,
"X12|b1|2" -> -2*f*alpha6,
"X12|b2|0" -> alpha7,
"X12|b2|2" -> 2*f*alpha1 - 1/2*f*alpha2 - alpha8 - alpha9 + 1/2*alpha10 + 1/2*alpha12,
"X12|b2|4" -> 3/2*f*alpha2 - 3/2*alpha10 - 3/2*alpha12,
"X12|gamma2|0" -> 2*alpha6
};
