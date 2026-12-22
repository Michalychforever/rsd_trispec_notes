dm_stoch_kernels -- all stochastic counterterm kernels of the dark-matter redshift-space P_s, B_s and T_s at one loop
(companion of dm_stochastic.pdf, Appendix A; computed by our pipeline in exact rational arithmetic)

Files
  dm_stoch_kernels_<cls>.json  one file per class ("P", "B", "Beee", "S3", "S2", "S1"; files above 20 MB are gzipped, .json.gz,
                         and the loader reads both): the list of records in the order of the
                         appendix, each with numerator = [[coeff, [[var, power], ...]], ...], denominator = [[polynomial, power], ...]
                         and the metadata below
  dm_stoch_kernels.py    Python loader (standard library): K(cls, i, k1, k2, k3, f) evaluates a kernel exactly, entry(cls, i) returns
                         the record, selfcheck() verifies every kernel against its stored check value (python dm_stoch_kernels.py)
  dm_stoch_kernels.m.gz  Mathematica (gunzip first): KDM[cls, i], KDMLabel, KDMConstant, KDMPhysOverEngine, KDMAmplitude, KDMFixed, KDMCheck

Classes and momenta
  "P"    the P_22-type class of P_s: one momentum k1
  "B"    G_B (mixed bispectrum) and "Beee" B_eee: k1, k2 (k3 = -k1-k2)
  "S3"   G_3, "S2" G_2, "S1" T_eeee: k1, k2, k3 (k4 = -k1-k2-k3)
  variables: k11 = k1.k1, k12 = k1.k2, k13, k22, k23, k33 (Python) / kk[a,b] (Mathematica); k1z, k2z, k3z = k_a.zhat / kz[a]; f.
  Every kernel is one rational function: numerator polynomial over the product of the squared norms k_a^2, |k_a+k_b|^2
  that occur, exactly as written (no further cancellation is claimed).

Metadata
  label      TeX of the structure <X Y>_s with its index contractions (Appendix A of the document explains the notation)
  structure  the rational combination of pipeline constants the element is made of
  amplitude  the UV projection c^UV in the pipeline normalization: the coefficient of the radial integral `radial` ("O4" = int_q P^2/q^4,
             "T6" = int_q P^3/q^6, "X8" = int_q P^4/q^8) with which the UV limit of the one-loop diagrams projects on the kernel
             (Appendix A of dm_stochastic.pdf quotes physical_over_engine * amplitude, and the kernel / physical_over_engine;
             the divergent part of the counterterm is minus the UV projection)
  fixed      True when the amplitude is already fixed by a lower statistic (the element re-appears there)
  n_terms_inv / n_terms   monomials of the numerator in the invariants / expanded Cartesian components
  check      the exact value at k1 = (1,-2,3/2), k2 = (-3/2,1/2,2), k3 = (2,5/4,-1), f = 3/7 (verified against the pipeline)
  constant, constant_structure, constant_correlator   the named noise constant whose kernel this is (dm_stochastic.pdf,
             Table I), its Kronecker structure (unit-weight symmetrized reading) and correlator
  physical_over_engine   the factor relating the unit-weight constant to the pipeline's: c_phys = factor * c_pipeline, and the
             physically normalized kernel is K_phys = kernel / factor (prod_X n_X! for n_X identical fields of each kind X, times a
             sign per theta-twin field, whose pipeline convention is t^u - t instead of s = t - t^u)

Noise constants and the dictionary (dm_stochastic.pdf, Sections 3-4)
  dm_noise_correlators.json   one record per unit-weight noise constant (359): name (TeX), fields (pipeline names) and
             fields_display, correlator_tex, terms_tex (the Kronecker structure), canonical_pairs, engine_keys (the pipeline
             constants merged into it: both index orders of a stress, identical-field orders) and representative,
             symmetry_factor, twin_sign, physical_over_engine, classes[cls] = {enters: basis kernels, M: the dictionary row
             in the PIPELINE normalization}, basis_of = [[class, index]] when it is the constant of a basis kernel,
             fixed_uniquely = {value_phys: the UV projection in unit-weight normalization, radial, from_class} or null.
  dm_noise_dictionary.json    per class: basis (index, pipeline constant, label), M[pipeline constant] = {basis index:
             coefficient} with K[c] = sum_i M_{c,i} K_i in the pipeline normalization, zero_generators, aliases (identical
             kernels), identities (the dependent constants), fixed_uniquely (pipeline normalization), and for P and B the
             f-free decomposition (ffree: n_ffree, rank_fixed_f, ffree_kernels = f-coefficients of basis kernels, Mt).
             The document's dictionary is in the unit-weight normalization: M_phys_{c,i} = M_{c,i} * f_i / f_c with
             f = physical_over_engine of the basis kernel i and of the constant c; the uniquely fixed values likewise
             carry the factor f_c (and the document quotes the divergent parts, minus the UV projections).

Conventions: identical fields carry 1/prod_X n_X! relative to the physical amplitude (1/2, 1/4, 1/6, 1/24 occur) and a theta-twin field a sign, i.e. 1/physical_over_engine; the kernels are symmetrized as in
the document (G_3 under 1<->2 and 3<->4, G_2 in 2,3,4, T_eeee fully, G_B in its two noise legs); the noise-field
kernels are the composite kernels of the renormalized map (Section 4 of the document).

Sizes
  P       5 kernels,   5 printed in closed form in the document, largest       4 monomials (     12 components)
  B      22 kernels,  22 printed in closed form in the document, largest     101 monomials (   1695 components)
  Beee   10 kernels,  10 printed in closed form in the document, largest     146 monomials (   1767 components)
  S3     80 kernels,  44 printed in closed form in the document, largest   27687 monomials ( 423795 components)
  S2     62 kernels,  37 printed in closed form in the document, largest   37603 monomials ( 401718 components)
  S1     18 kernels,   9 printed in closed form in the document, largest    6485 monomials (  61308 components)
