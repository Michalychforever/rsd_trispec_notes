Ancillary files for
  "Two-Loop Power Spectrum, One-Loop Bispectrum, and One-Loop Trispectrum
   of Galaxies in Redshift Space"  (M. M. Ivanov and O. H. E. Philcox)

This folder contains the Supplemental Material of the paper, a separate
document on the stochastic sector of dark matter, and the machine-readable
lists that the paper summarizes.  All lists are in exact rational
arithmetic.  They include the closed forms of the three-leg templates
Theta_T, which the paper defines through their construction.
supplement.pdf (LaTeX source supplement.tex) typesets the lists and the
templates.

Equations, tables, sections and appendices of the paper are referred to by
their LaTeX labels (eq:Gfit, tab:fitbasis, app:timedep, ...), which
supplement.pdf prints in typewriter font.  Equations, tables and sections of
the supplement are referred to by their numbers (supplement Eq. 14,
supplement Table VII, supplement Sec. 2).

Contents
  1. Files
  2. Format
  3. Symbols
  4. Loading
  5. Checks


1. FILES
--------
supplement.tex/.pdf  The Supplemental Material, in the order of the
                 renormalization of the model:
                   Sec. 1   the UV limits of the loop diagrams
                   Sec. 2   the three-leg templates Theta_T in closed form
                            (theta_templates.m)
                   Sec. 3   the s matrix (s_matrix.m)
                   Sec. 4   the matter point of the minimal counterterm set
                            (thetadm.m)
                   Sec. 5   the divergent parts of the two-loop power
                            spectrum
                   Sec. 6   the P^ctr_24 block (p24_block.m)
                   Sec. 7   the double-hard weights and their
                            renormalization (dh_weights.m)
                   Sec. 8   the stochastic sector in detail
                   Sec. 9   the kernels of the stochastic trispectrum
                            (stoch_kernels.m)
                   Sec. 10  the renormalization conditions of the
                            stochastic sector (stoch_rc.m)
                   Sec. 11  the one-loop mixed sector (stoch_rc.m)
                   App. A   the closed forms of the long kernels
                            K3_9..K3_12 and K3_37
dm_stochastic.tex/.pdf  The stochastic sector of dark matter through the
                 one-loop trispectrum (counts in tab:dmstoch of the paper):
                 noise operators, the 359 correlator constants, all 197
                 kernels with their renormalization conditions (Sec. 5,
                 App. A), the fixed-f relations (App. B) and the f-free form
                 of G_B (App. C).
                 Data: dm_stoch_kernels_<class>.json (P, B, Beee, S1) and
                 .json.gz (S2, S3), dm_stoch_kernels.py (loader, self-check),
                 dm_stoch_kernels.m.gz (Mathematica), dm_noise_correlators.json
                 and dm_noise_dictionary.json.  Their format is described in
                 README_dm_stoch_kernels.txt.
stoch_kernels.m  Kernels of the f-graded bases of the stochastic trispectrum
                 (eq:Gfit): G_3 = sum_{i=1}^{53} c3_i K3_i,
                 G_2 = sum_{i=1}^{16} c2_i K2_i, T_eeee = sum_{i=1}^4 c1_i K1_i.
                   stochKernels     73 closed forms: the 60 kept kernels and
                                    the 13 eliminated at fixed f.  Each is
                                    one rational function over the product
                                    of the squared norms that occur.  The
                                    long K3_9..K3_12 and K3_37 are typeset
                                    in supplement App. A, and the 13
                                    eliminated kernels are given in
                                    supplement Sec. 9 by their definitions
                                    and fixed-f relations.
                   stochStructures  the definition of each kernel as the
                                    kernel K^{(n)}[X] of a noise constant X,
                                    or a combination of such kernels, in the
                                    notation of supplement Sec. 9 (LaTeX
                                    string)
                   stochCorrelators the 69 constants: ASCII id -> "X |
                                    <correlator>' \supset term | defined in |
                                    kernels Kc_i(coefficient[;channel])".
                                    All constants are defined in
                                    tab:noisecorr.  As in supplement Sec. 9,
                                    c_{AA''}, c_{A'A'} and c_{AC} stand for
                                    c^{(1)}_{AA''}, c^{(1)}_{A'A'} and
                                    c^{(1)}_{AC} of that table.
                   stochStatus      kept / eliminated at fixed f, closed form or
                                    not, and the group (null combination, new
                                    constant, constant carried by P_s, B_s)
                   stochFixedF      the 13 kernels eliminated at fixed f in terms
                                    of kept ones (supplement Eqs. 110 and 96,
                                    K1_3 = -2/(3f) K1_2), as strings
                   stochDependent   reduction of the dependent symbols
                                    (k4, k4z, k12, ...) to independent invariants
stoch_rc.m       Divergent parts of the amplitudes c3_i, c2_i, c1_i (supplement
                 Tables XII, XIII and XIV): 53 + 16 + 4 = 73 entries in
                 stochRC, and the 13 eliminated at fixed f (daggered in the
                 tables) in stochRCDagger.  The divergent parts follow the
                 convention of the deterministic counterterms (eq:divdef): an
                 amplitude contains X^div times the integral, and X^div
                 cancels the UV limit of the loops, so that it is minus the
                 coefficient of the UV limit (e.g. Ntilde_0^div =
                 -b2^2 Omega/2).
                 mixedRC: the renormalization conditions of the one-loop mixed
                 sector (supplement Secs. 11.3-11.4), 176 entries.
thetadm.m        supplement Table V: theta^DM_a, the divergent parts of the
                 49 amplitudes of eq:model at the matter point, in units of
                 sigma^2_{-2}(Lambda) (coefficients X, not kappa_p X);
                 thetaDM (49), thetaDMNames (49).
p24_block.m      supplement Table VII: the P^ctr_24 block, the third term of
                 eq:fitmodel projected on the ten P22-type functions of
                 eq:Xlist; 102 rows.
s_matrix.m       supplement Table II: the s matrix of supplement Eq. 28, every
                 dressed stress label of eq:locksplit over the minimal set
                 eq:minimalset; sMatrix (42 rows), sMatrixNames (42).
dh_weights.m     Double-hard weights w^{O,(2m)}_{jb}(rho) of supplement Eq. 32:
                   dhWeights    the 103 tracer weights (42 at k^4, 43 at k^2,
                                18 at k^0), O = vel or a bias coefficient
                   dhWeightsDM  the dark-matter weights of supplement
                                Eqs. 42 (k^4, 8 weights) and 43 (k^2, 4
                                weights).  w_{1,1} = 5 w_{0,0} holds at both
                                orders (supplement Sec. 7) and is not listed.
                   dhOperators  LaTeX name of each operator key
theta_templates.m The seven three-leg templates Theta_T of eq:templates and
                 eq:Theta313 in closed form (not printed in the paper;
                 typeset in supplement Sec. 2):
                   thetaTemplates   g_T(a|b,c) of the five velocity templates,
                                    d, h of the b_1 template and t(a|b,c) of
                                    Theta_{3,13} (8 entries)
                   thetaDependent   Ktot = |q1+q2+q3| through the squared norms
                   thetaNames       LaTeX name of each template (7)
                   thetaCheck       exact value of each Theta_T at a rational
                                    check point (7)
                 Assembly, with (a|b,c) in {(1|2,3), (2|3,1), (3|1,2)}:
                   Theta^(v)_T      = f Kz Sum_(a|b,c) qaz g_T(a|b,c)
                   Theta^(b1)_delta,1 = d + f Kz Sum_(a|b,c) qaz h(a|b,c)
                   Theta_{3,13}     = Sum_(a|b,c) t(a|b,c)   (no f)
                 (see the header of the file and supplement Sec. 2).


2. FORMAT
---------
Plain ASCII.  Each .m file is valid Mathematica input (Get["file.m"] defines
the lists) and is parsed line by line in Python.  Apart from comment lines
"(* ... *)", every line is one of

    name = {             opens the list `name`
    "key" -> value,      one entry per line (the last entry has no comma)
    };                   closes the list

A value is either
  - an expression: exact integers and rationals only (e.g. -4/7, never
    decimals), explicit * for products, ^ for powers, ( ) for grouping.
    Expressions transcribe the typeset formula term by term (same grouping,
    same brackets; LaTeX [ ] become ( )); or
  - a string in double quotes, with backslashes doubled ("\\langle ...").
    It is valid JSON (json.loads) and a valid Mathematica string.

Keys are strings:
  stoch_kernels, stoch_rc   "K3_i", "K2_i", "K1_i"  = K^{(3)}_i, K^{(2)}_i, K^{(1)}_i
  thetadm, s_matrix         the coefficient names of section 3.4 below
  p24_block                 "F|m|n": F = k2X3 ... k2X9 (k^2 X_3 ... k^2 X_9),
                            X10, X11, X12 (X_10, X_11, X_12); m = bias monomial
                            of the one-loop templates (1, b1, b2, gamma2);
                            n = 2c, the power of mu.  Rows in table order.
  s_matrix                  "R^(c)_O,alpha" for Rhat^{(c)}_{O,alpha}, with
                            c in {v, b1, gamma2, gamma41, b2} and O in {delta, delta2,
                            delta3, delta2r, deltar2, r, r2, (r2)r, rdelta}
                            = delta, delta^2, delta^3, delta^2 r, delta r^2, r,
                            r^2, (r^2) r, r delta.
  dh_weights                "O|2m|j,b" for w^{O,(2m)}_{j,b}: O = vel, DM, b1..b5,
                            gamma...; 2m = 4, 2, 0 (order k^{2m}); weight of
                            f^j mu^{2b}.
  theta_templates           the template names of section 3.4 (ThVdelta1, ...);
                            "ThB1delta1|d" and "ThB1delta1|v" are d and h of
                            ThB1delta1; "Th313" is t of Theta_{3,13}.


3. SYMBOLS
----------
Symbol names are plain ASCII, contain no underscore (Mathematica patterns) and
avoid Mathematica built-ins.

3.1 Momenta (stoch_kernels.m).  Four momenta with k1+k2+k3+k4 = 0; z is the
    line of sight.
      k1, k2, k3, k4     magnitudes |k_i|   (paper k_i, k^2_i = k_i^2 -> ki^2)
      k12, k13, k23      magnitudes |k_i + k_j|  (paper k_{ij}^2 = |k_i+k_j|^2)
      k1z ... k4z        z components k_{iz} = k_i mu_i, mu_i = cosine of k_i
                         with the line of sight
      k12z               k_{12z} = k1z + k2z
      kidkj              dot products k_i.k_j (indices ascending): k1dk2, k1dk3,
                         k2dk3, k1dk4, k2dk4; k1dk12 = k1.(k1+k2),
                         k2dk12 = k2.(k1+k2)
      f                  logarithmic growth rate
    The kernels are kept in the typeset symbols; stochDependent expresses the
    dependent ones through k1, k2, k3, k1dk2, k1dk3, k2dk3, k1z, k2z, k3z.

3.2 Bias coefficients (stoch_rc.m, dh_weights.m keys), operators of eq:cubic,
    eq:O4NLE and eq:O5LE ("x" stands for \times):
      b1 ... b5          b_1 ... b_5
      gamma2, gamma3     gamma_2, gamma_3
      gamma2x            gamma_2^{\times}        gamma2xx   gamma_2^{\times\times}
      gamma2xxx          gamma_2^{\times\times\times}
      gamma2sq           gamma_2^{sq}            gamma2sqx  gamma_2^{sq\times}
      gamma3x            gamma_3^{\times}        gamma3xx   gamma_3^{\times\times}
      gamma21, gamma21x, gamma21xx   gamma_{21}, gamma_{21}^{\times}, gamma_{21}^{\times\times}
      gamma211, gamma211x, gamma212  gamma_{211}, gamma_{211}^{\times}, gamma_{212}
      gamma22, gamma22x, gamma221    gamma_{22}, gamma_{22}^{\times}, gamma_{221}
      gamma23            gamma_{23}              gamma2x3   gamma_{2\times3}
      gamma31, gamma31x, gamma311    gamma_{31}, gamma_{31}^{\times}, gamma_{311}
      gamma41            gamma_{41}
      vel (key only)     the bias-independent velocity terms of Z_5 (b_vel = 1)

3.3 Radial integrals (stoch_rc.m), int_q = int d^3q/(2 pi)^3, P = P_lin(q),
    P' = dP_lin/dq (supplement Eq. 3):
      IOmega  = Omega   = int_q P^2        IGamma  = Gamma   = int_q P^2/q^2
      IGammaP = Gamma'  = int_q P'^2
      ITheta  = Theta   = int_q P^3        ITheta0 = Theta_0 = int_q P^3/q^2
      IThetaP = Theta'  = int_q P P'^2
      IXi     = Xi      = int_q P^4        IXi0    = Xi_0    = int_q P^4/q^2
      IXiP    = Xi'     = int_q P^2 P'^2
    (the paper uses int_q P P'/q = -Gamma/2 and int_q P P'' = Gamma - Gamma').
    Two hard lines: Omega, Gamma, Gamma'; three: Theta's; four: Xi's.
    sigma^2 symbols (eq:sigmas): sigma^2 = int_q P, sigma^2_{-2} = int_q P/q^2,
    sigma^2_{-4} = int_q P/q^4; thetadm.m is in units of sigma^2_{-2}(Lambda).

3.4 Minimal counterterm set (thetadm.m keys, s_matrix.m values), eq:minimalset:
      beta1, e1, c2                                         (Z_1)
      beta21 .. beta24, e2 .. e5, c4, c5, c7                (Z_2)
      (e5 is the non-local velocity kernel, row 9 of tab:fitbasis.  It is
      generated by the stress counterterm, not by a separate operator.  For
      stress coefficients that grow as D^2, alpha9 = f e5 = (4/99) f thetaDM
      for every tracer (eq:alpha9DM).  alpha9 enters G and H of
      eq:fitmodel at this value, and theta_DM multiplies Sigma_DM.  For a
      general time dependence of the stress, alpha9 carries its own
      amplitude (app:timedep).  In s_matrix.m the column of e5 is
      4/99 ThVdelta1 + 8/99 ThVr1, row by row, eq:DMkernels.)
      beta31 .. beta39, beta310, beta311, beta312 = beta_{3,1} .. beta_{3,12};
      v1 .. v6; w1, w2; q1; ell3, ell4, ell5 = ell_{3,4,5};
      n1, n2, n3; p3;
      ThVdelta1    = Theta^{(v)}_{delta,1}     ThVdelta2 = Theta^{(v)}_{delta,2}
      ThVdeltasq1  = Theta^{(v)}_{delta^2,1}   ThVdeltarsq1 = Theta^{(v)}_{delta r^2,1}
      ThVr1        = Theta^{(v)}_{r,1}         ThB1delta1 = Theta^{(b_1)}_{delta,1}
      Th313        = Theta_{3,13}                           (Z_3; 3+11+35 = 49)
    In s_matrix.m a coefficient symbol X stands for its kernel per unit
    coefficient Z^ctr_{n,X}, a template symbol ThV..., ThB1..., Th313 for
    Theta^(n)_T.  Th313 occurs only in the gamma2 and gamma41 rows.
    f^(-1) occurs only as f^(-1)*n3 (gauge shift of n3), and in thetaDM["n3"].

3.5 P24 block (p24_block.m): alpha1 .. alpha14 = alpha_1 .. alpha_14 of
    eq:fitmodel; f.

3.6 Double-hard weights (dh_weights.m): rho = p/q;
    L = Log[(1+rho)^2/(1-rho)^2] is kept as the symbol L.  Every weight has the
    form R1(rho) + R2(rho) L with R1, R2 rational in rho.

3.7 Template momenta (theta_templates.m): three momenta q1, q2, q3; z is the
    line of sight.  In g_T, h and t the leg a of (a|b,c) is singled out:
      qa, qb, qc         magnitudes |q_a|, |q_b|, |q_c|
      qab, qac, qbc      magnitudes |q_a+q_b|, |q_a+q_c|, |q_b+q_c|
      Ktot               |q1+q2+q3| (thetaDependent)
    In d: q1, q2, q3 = |q_i| and q12, q13, q23 = |q_i+q_j|.  Only even powers
    occur, so the values are rational at rational momenta.


4. LOADING
----------
Python (sympy):

    import json, re
    import sympy as sp

    def load_m(path):
        """Return {list name: {key: sympy expression or str}} for an anc/*.m file."""
        lists, cur = {}, None
        for raw in open(path, encoding='ascii'):
            s = raw.strip()
            if not s or s.startswith('(*'):
                continue
            m = re.match(r'^(\w+) = \{$', s)
            if m:
                cur = lists.setdefault(m.group(1), {})
                continue
            if s == '};':
                cur = None
                continue
            key, val = re.match(r'^"([^"]*)" -> (.*?),?$', s).groups()
            if val.startswith('"'):
                cur[key] = json.loads(val)
            else:
                names = {n: sp.Symbol(n) for n in re.findall(r'[A-Za-z]\w*', val)}
                cur[key] = sp.parse_expr(val.replace('^', '**'), local_dict=names)
        return lists

    K = load_m('stoch_kernels.m')
    K2 = K['stochKernels']['K3_2']          # (k1dk2^2*(k1^2+k2^2))/(k1^2*k2^2)
    print(K['stochStructures']['K3_2'])      # its definition, K^{(3)}[...]
    print(K['stochCorrelators']['c^(1)_AA']) # a constant: name | term | eq | kernels
    dep = {sp.Symbol(k): v for k, v in K['stochDependent'].items()}
    K46 = K['stochKernels']['K3_46'].xreplace(dep)   # independent invariants only
    H = load_m('p24_block.m')['p24Block']
    print(H['k2X4|b2|2'])                    # f*alpha1 + alpha2
    w = load_m('dh_weights.m')['dhWeights']['gamma3|4|0,0']
    rho = sp.Symbol('rho')
    w_explicit = w.subs(sp.Symbol('L'), sp.log((1 + rho)**2 / (1 - rho)**2))
    T = load_m('theta_templates.m')
    Kt = {sp.Symbol('Ktot'): T['thetaDependent']['Ktot']}
    def g(key, a, b, c):                 # g_T(a|b,c) at momentum vectors a, b, c
        n2 = lambda *v: sum(sum(x)**2 for x in zip(*v))
        s = dict(qa=n2(a), qb=n2(b), qc=n2(c), qab=n2(a, b), qac=n2(a, c), qbc=n2(b, c))
        e = T['thetaTemplates'][key].xreplace(Kt)
        return e.subs({sp.Symbol(k): sp.sqrt(v) for k, v in s.items()})
    def theta_v(key, q1, q2, q3, f):     # a velocity template (supplement Eq. 14)
        Kz = q1[2] + q2[2] + q3[2]
        return f*Kz*(q1[2]*g(key, q1, q2, q3) + q2[2]*g(key, q2, q3, q1)
                     + q3[2]*g(key, q3, q1, q2))
    R = sp.Rational
    q1, q2, q3 = [R(1), R(-2), R(3, 2)], [R(-3, 2), R(1, 2), R(2)], [R(2), R(5, 4), R(-1)]
    print(theta_v('ThVdelta1', q1, q2, q3, R(3, 7)) == T['thetaCheck']['ThVdelta1'])   # True

(The local_dict makes every name a plain Symbol, so names such as `beta1`
or `gamma2` are never read as sympy functions.  Parsing all 73 closed forms
of stoch_kernels.m takes a few minutes.)

Mathematica:

    Get["stoch_kernels.m"];
    "K3_2" /. stochKernels
    dep = (Symbol[#1] -> #2) & @@@ (List @@@ stochDependent);
    ("K3_46" /. stochKernels) /. dep
    Get["dh_weights.m"];
    ("gamma3|4|0,0" /. dhWeights) /. L -> Log[(1 + rho)^2/(1 - rho)^2]
    Get["theta_templates.m"];
    dep = (Symbol[#1] -> #2) & @@@ (List @@@ thetaDependent);
    g[key_, a_, b_, c_] := ((key /. thetaTemplates) /. dep) /. {qa -> Norm[a],
        qb -> Norm[b], qc -> Norm[c], qab -> Norm[a + b], qac -> Norm[a + c],
        qbc -> Norm[b + c]};
    thetaV[key_, q1_, q2_, q3_, f_] := f (q1 + q2 + q3)[[3]] (q1[[3]] g[key, q1, q2, q3]
        + q2[[3]] g[key, q2, q3, q1] + q3[[3]] g[key, q3, q1, q2]);
    thetaV["ThVdelta1", {1, -2, 3/2}, {-3/2, 1/2, 2}, {2, 5/4, -1}, 3/7]
        - ("ThVdelta1" /. thetaCheck)   (* 0 *)


5. CHECKS
---------
Every expression transcribed from the LaTeX source of the paper was compared
with an independent parse of the same LaTeX (sympy.parsing.latex.parse_latex),
exactly, at random rational values of all symbols.  All entries agree, and all
counts match the typeset lists.  The exported numbers also satisfy, exactly,
the relations stated among them: the k1<->k2, k3<->k4 symmetry of every K3_i
(k2, k3, k4 for K2_i, full symmetry for K1_i);
w^{O,(2m)}(rho) = rho^{-2m} w^{O,(2m)}(1/rho) for all 115 weights;
vel + b1 = DM for the double-hard weights; and the UV limits of P_22, B_222
and T_2222 (supplement Eqs. 6, 8 and 143) through supplement Eqs. 105 and 98
and eq:Teeee.  The statements of supplement Sec. 7 on the renormalization of
the double-hard region were checked on dh_weights.m.

The closed forms of the five long kernels K3_9..K3_12 and K3_37 and of the 13
kernels eliminated at fixed f are not transcribed from the paper.  They were
checked, exactly, against the kernels assembled from their definitions, at
random rational momenta and values of f.  The 13 eliminated kernels also
satisfy their fixed-f relations (stochFixedF) evaluated on the kept closed
forms, and have the symmetries of their class.

theta_templates.m is not transcribed from the paper.  Its expressions were
generated by evaluating the construction eq:templates on symbolic momenta and
reducing each template to the form of its header.  They were checked, exactly,
against an independent evaluation of eq:templates from eq:Cn, eq:responses,
eq:vctdef, the normalization of app:s and the rows of app:Z3kern at random
rational momenta and values of f.  At q3 -> -q2 the angular average of each Theta_T(k,q,-q) reproduces
S_T/theta_T of tab:ST pointwise in q.  The typeset form (supplement Sec. 2)
was parsed back and agrees term by term, and thetaCheck lists exact values at
one rational point.

Th313 was generated from eq:b313kernel and eq:Lct2 at the divergent values
eq:epsUV and checked, exactly, against an independent evaluation of the
counterterm displacement inserted into the operator of gamma_41 (eq:b313op)
at random rational momenta.  Its P^ctr_15 shape is
(1/99)(S[beta310] - S[beta39]) modulo M_2 (eq:STdec), checked by angular
integration to 40 digits.  The gamma41 rows of s_matrix.m decompose the
gamma_41 component of each label exactly (zero residual) on the local
rank-zero kernels and Th313.  The same decomposition reproduces the gamma2
rows of the file as a control.
