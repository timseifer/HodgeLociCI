"""cm4: rank of G -> (psi(G x_i))_{i=0..7} on cubics at eps (expected 8): codim of the tangent space of the Hodge locus of
the transported class [P1] - [P2]. NUMERICAL (mpmath). usage: python3 cm4_hodge_rank.py EPS_DENOM"""
import sys, itertools
from fractions import Fraction
import mpmath as mp
mp.mp.dps = 120; D = sys.argv[1]; EPS = Fraction(1, int(D)); Z = mp.exp(mp.j * mp.pi / 3)
psi = {}
for line in open("periods_deg4_order30.txt"):
    if line.startswith("#"): continue
    parts = line.strip().rstrip(";").split(";")
    ex = tuple(int(t) for t in parts[0].strip().strip("{}").split(","))
    v = [tuple(Fraction(t) for t in p.split()) for p in parts[1:]]
    a = sum(c[0] * EPS ** n for n, c in enumerate(v)); b = sum(c[1] * EPS ** n for n, c in enumerate(v))
    psi[ex] = mp.mpf(a.numerator) / a.denominator + mp.mpf(b.numerator) / b.denominator * Z
cub = [c for c in itertools.combinations_with_replacement(range(8), 3)]
def ex(idx):
    e = [0] * 8
    for i in idx: e[i] += 1
    return tuple(e)
M = mp.matrix([[psi[ex(tuple(sorted(c + (i,))))] for c in cub] for i in range(8)])
S = mp.svd_c(M, compute_uv=False); print("eps = 1/%s: singular values of the 8 x 120 map:" % D, " ".join(mp.nstr(S[i], 3) for i in range(8)))
