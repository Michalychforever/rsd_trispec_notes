"""Stochastic counterterm kernels of the dark-matter redshift-space P_s, B_s and T_s at one loop (Appendix A
of dm_stochastic.pdf), all 197 basis structures as exact rational functions computed by our pipeline.  Standard library only;
the data are read from dm_stoch_kernels_<cls>.json[.gz] next to this file (one file per class, loaded on first use; the
gzipped file is preferred when both exist).

K(cls, i, k1, k2, k3, f) evaluates the kernel of structure i (1-based, the numbering of the appendix) of class cls at the
momenta (3-tuples) and growth rate f, exactly if the inputs are fractions.Fraction.  cls: "P" (one momentum k1), "B" (G_B)
and "Beee" (k1, k2; k3 = -k1-k2), "S3" (G_3), "S2" (G_2), "S1" (T_eeee) (k1, k2, k3; k4 = -k1-k2-k3); unused momenta may be
None.  entry(cls, i) returns the record: numerator ([[coefficient, [[variable, power], ...]], ...] in the invariants
k11..k33 = k_a.k_b, k1z, k2z, k3z, f), denominator ([[polynomial, power], ...]: the squared norms k_a^2, |k_a+k_b|^2 that
occur), label (TeX of the structure <X Y>_s), structure (the combination of pipeline constants), amplitude (the
renormalization condition: coefficient of radial in {"O4": int_q P^2/q^4, "T6": int_q P^3/q^6, "X8": int_q P^4/q^8}),
fixed (True when already fixed by a lower statistic), n_terms / n_terms_inv (Cartesian components / invariant monomials)
and check (the exact value at k1 = (1,-2,3/2), k2 = (-3/2,1/2,2), k3 = (2,5/4,-1), f = 3/7).
Conventions: identical fields carry 1/prod_X n_X! relative to the physical amplitude (1/2, 1/4, 1/6, 1/24 occur) and a theta-twin field a sign, i.e. 1/physical_over_engine; the kernels are symmetrized as in the
document (G_3 under 1<->2 and 3<->4, G_2 in 2,3,4, T_eeee fully, G_B in its two noise legs).
"""
import gzip
import json
import os
from fractions import Fraction as F

CLASSES = ("P", "B", "Beee", "S3", "S2", "S1")
_HERE = os.path.dirname(os.path.abspath(__file__))
_DATA = {}


def load(cls):
    """the list of records of one class (cached)"""
    if cls not in _DATA:
        path = os.path.join(_HERE, "dm_stoch_kernels_%s.json" % cls)
        if os.path.exists(path + ".gz"):         # the large classes are shipped gzipped (preferred when both exist)
            with gzip.open(path + ".gz", "rt") as fh:
                _DATA[cls] = {e["index"]: e for e in json.load(fh)}
        else:
            with open(path) as fh:
                _DATA[cls] = {e["index"]: e for e in json.load(fh)}
    return _DATA[cls]


def entry(cls, i):
    return load(cls)[i]


def invariants(k1, k2, k3, f):
    ks = {1: k1, 2: k2, 3: k3}
    v = {"f": f}
    for i in (1, 2, 3):
        if ks[i] is None:
            continue
        for j in (1, 2, 3):
            if i <= j and ks[j] is not None:
                v["k%d%d" % (i, j)] = sum(ks[i][a] * ks[j][a] for a in range(3))
        v["k%dz" % i] = ks[i][2]
    return v


def _poly(terms, v):
    tot = 0
    for c, mono in terms:
        t = F(c)
        for name, n in mono:
            t *= v[name] ** n
        tot += t
    return tot


def K(cls, i, k1, k2=None, k3=None, f=F(0)):
    e = entry(cls, i)
    v = invariants(k1, k2, k3, f)
    val = _poly(e["numerator"], v)
    for p, n in e["denominator"]:
        val /= _poly(p, v) ** n
    return val


def selfcheck(classes=CLASSES):
    """every kernel reproduces its stored value at the check configuration"""
    k1, k2, k3 = (F(1), F(-2), F(3, 2)), (F(-3, 2), F(1, 2), F(2)), (F(2), F(5, 4), F(-1))
    for cls in classes:
        for i, e in load(cls).items():
            assert K(cls, i, k1, k2, k3, F(3, 7)) == F(e["check"]), (cls, i)
        _DATA.pop(cls, None)
    return True


if __name__ == "__main__":
    print("all kernels reproduce their check values:", selfcheck())
