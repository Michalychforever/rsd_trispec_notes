# rsd_trispec_notes

Supplemental Material and ancillary files for

> **Two-Loop Power Spectrum, One-Loop Bispectrum, and One-Loop Trispectrum of Galaxies in Redshift Space**
> Mikhail M. Ivanov and Oliver H. E. Philcox, arXiv:XXXX.XXXXX

The folder [`anc/`](anc/) contains the typeset Supplemental Material, the separate document on the stochastic sector of
dark matter, and the machine-readable lists that the paper summarizes. All lists are in exact rational arithmetic.
Equations, tables and sections of the paper are referred to by their LaTeX labels (for example `eq:Gfit`), which are
printed in typewriter font in the documents. Equations, tables and sections of the Supplemental Material are cited by
their numbers.

## Documents

| File | Content |
|---|---|
| [`supplement.pdf`](anc/supplement.pdf) ([`.tex`](anc/supplement.tex)) | The Supplemental Material. Derivations and typeset lists, in the order of the renormalization of the model. |
| [`dm_stochastic.pdf`](anc/dm_stochastic.pdf) ([`.tex`](anc/dm_stochastic.tex)) | *The stochastic sector of dark matter in redshift space: noise operators, kernels and renormalization conditions*, through the one-loop trispectrum. The paper quotes its counts (`tab:dmstoch`). |

Sections of `supplement.pdf`:

| Sec. | Topic | Data file |
|---|---|---|
| 1 | Renormalization: the UV limits of the loop diagrams | |
| 2 | The three-leg templates Θ<sub>T</sub> in closed form | `theta_templates.m` |
| 3 | The *s* matrix | `s_matrix.m` |
| 4 | The matter point of the minimal counterterm set | `thetadm.m` |
| 5 | Divergent parts of the two-loop power spectrum | |
| 6 | The P<sup>ctr</sup><sub>24</sub> block | `p24_block.m` |
| 7 | Double-hard weights | `dh_weights.m` |
| 8 | The stochastic sector in detail | |
| 9 | Kernels of the stochastic trispectrum | `stoch_kernels.m` |
| 10 | Renormalization conditions of the stochastic sector | `stoch_rc.m` |
| 11 | The one-loop mixed sector | `stoch_rc.m` |
| A | Closed forms of the long kernels | `stoch_kernels.m` |

Sections of `dm_stochastic.pdf`: conventions (1), the noise sector of dark matter at field level (2), the noise
correlators (3), the kernels with their assembly rules, bases and dictionary (4), and the renormalization conditions of
P, B and T (5). Appendix A lists all 197 stochastic kernels, Appendix B their degeneracies at fixed growth rate *f*, and
Appendix C the *f*-free form of the mixed bispectrum.

## Machine-readable lists: deterministic and stochastic sector of galaxies

Each `.m` file is valid Mathematica input (`Get["file.m"]` defines the lists) and is parsed line by line in Python.
Values are exact integers and rationals, or strings.

| File | Content | Reference |
|---|---|---|
| [`theta_templates.m`](anc/theta_templates.m) | The seven three-leg templates Θ<sub>T</sub> of the stress sector in closed form, with exact check values | `eq:templates`, `eq:Theta313`; supplement Sec. 2 |
| [`s_matrix.m`](anc/s_matrix.m) | The *s* matrix: the 42 dressed stress labels over the minimal counterterm set | `eq:minimalset`; supplement Sec. 3 |
| [`thetadm.m`](anc/thetadm.m) | θ<sup>DM</sup><sub>a</sub>, the divergent parts of the 49 amplitudes of the counterterm at the matter point, in units of σ<sup>2</sup><sub>−2</sub>(Λ) | supplement Table V |
| [`p24_block.m`](anc/p24_block.m) | The P<sup>ctr</sup><sub>24</sub> block of the two-loop power spectrum counterterm (102 rows) | `eq:p24closed`; supplement Table VII |
| [`dh_weights.m`](anc/dh_weights.m) | Double-hard weights of the tracer kernels (103 weights at k<sup>4</sup>, k<sup>2</sup>, k<sup>0</sup>) and of dark matter | `eq:P15dh`; supplement Eq. 32 |
| [`stoch_kernels.m`](anc/stoch_kernels.m) | The 73 kernels of the stochastic trispectrum bases G<sub>3</sub> (53), G<sub>2</sub> (16) and T<sub>εεεε</sub> (4) in closed form, their definitions, the 69 noise constants and the relations at fixed *f* | `eq:Gfit`; supplement Sec. 9 |
| [`stoch_rc.m`](anc/stoch_rc.m) | Divergent parts of the 73 stochastic amplitudes and the 176 renormalization conditions of the one-loop mixed sector | `sec:stochrc`; supplement Tables XII-XIV, Secs. 11.3-11.4 |

## Machine-readable lists: stochastic sector of dark matter

Companion data of `dm_stochastic.pdf` (Appendix A), with the format described in
[`README_dm_stoch_kernels.txt`](anc/README_dm_stoch_kernels.txt).

| File | Content |
|---|---|
| `dm_stoch_kernels_{P,B,Beee,S1}.json`, `dm_stoch_kernels_{S2,S3}.json.gz` | The 197 kernels of P<sub>s</sub> (5), the mixed bispectrum (22), B<sub>εεε</sub> (10), G<sub>3</sub> (80), G<sub>2</sub> (62) and T<sub>εεεε</sub> (18) as exact rational functions, with labels, renormalization conditions and check values |
| [`dm_stoch_kernels.py`](anc/dm_stoch_kernels.py) | Python loader (standard library only) |
| `dm_stoch_kernels.m.gz` | The same kernels for Mathematica (gunzip first) |
| [`dm_noise_correlators.json`](anc/dm_noise_correlators.json) | The 359 noise constants and their correlators |
| [`dm_noise_dictionary.json`](anc/dm_noise_dictionary.json) | The dictionary that expresses the kernel of each constant through the basis kernels, per class |

## Quick start

Python, the galaxy lists (the full loader `load_m` is given in Sec. 4 of [`README.txt`](anc/README.txt)):

```python
K = load_m('anc/stoch_kernels.m')
print(K['stochKernels']['K3_2'])        # closed form of the kernel K^(3)_2
print(K['stochStructures']['K3_2'])     # its definition
```

Parsing all 73 closed forms of `stoch_kernels.m` with sympy takes a few minutes.

Python, the dark-matter kernels:

```python
from fractions import Fraction as F
import dm_stoch_kernels as dm                      # run from anc/
dm.selfcheck()                                     # verifies all 197 kernels against their check values
k1, k2, k3 = (1, -2, F(3, 2)), (F(-3, 2), F(1, 2), 2), (2, F(5, 4), -1)
print(dm.K("S3", 1, k1, k2, k3, F(3, 7)))          # exact value of kernel 1 of G_3
```

Mathematica:

```mathematica
Get["anc/stoch_kernels.m"];
"K3_2" /. stochKernels
```

## Documentation and checks

[`README.txt`](anc/README.txt) describes the files, the format, the symbols, the loading in Python and Mathematica, and
the checks. Every expression transcribed from the paper was compared exactly with an independent parse of its LaTeX
source, at random rational values of all symbols. The closed forms that are not transcribed from the paper
(`theta_templates.m`, the long stochastic kernels and the kernels eliminated at fixed *f*) were checked exactly against
the kernels assembled from their definitions.

## Citation

```bibtex
@article{Ivanov:XXXX,
  author  = {Ivanov, Mikhail M. and Philcox, Oliver H. E.},
  title   = {Two-Loop Power Spectrum, One-Loop Bispectrum, and One-Loop Trispectrum of Galaxies in Redshift Space},
  eprint  = {XXXX.XXXXX},
  archivePrefix = {arXiv},
  primaryClass  = {astro-ph.CO},
  year    = {2026}
}
```

## License

The contents of this repository are released under the [MIT License](LICENSE). The file `anc/aas_macros.sty` is the
journal-macro file distributed with the ADS abstract service and is included only to compile the LaTeX sources.
