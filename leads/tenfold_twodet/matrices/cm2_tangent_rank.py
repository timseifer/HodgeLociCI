"""cm2: at F_eps (three eps), rank of the tangent space of the two-determinant family at (A, B): span of cof(A)_ij x_k and
cof(B)_ij x_k (144 cubics, expected rank 112 = codim 8), and its pieces (A alone, B alone, expected 56 each), and the
rank of the Hodge-locus map G -> (psi(G x_i))_i (expected 8). NUMERICAL (mpmath), AI-written, unreviewed.
usage: python3 cm2_tangent_rank.py EPS_DENOM [DPS]"""
import sys, json, itertools
from fractions import Fraction
import mpmath as mp
D = sys.argv[1]; mp.mp.dps = int(sys.argv[2]) if len(sys.argv) > 2 else 120
EPS = Fraction(1, int(D)); ZETA = mp.exp(mp.j * mp.pi / 3)
def q2c(a, b): return mp.mpf(a.numerator) / a.denominator + (mp.mpf(b.numerator) / b.denominator) * ZETA
cx = lambda v: mp.mpc(mp.mpf(v[0]), mp.mpf(v[1]))
ld = lambda f: [[[cx(x) for x in json.load(open(f))["M"][i][j]] for j in range(3)] for i in range(3)]
A = ld("results/route_c/polished_A_%s.json" % D); B = ld("results/route_c/polished_B_%s.json" % D)
cub = [tuple(c) for c in itertools.combinations_with_replacement(range(8), 3)]; cidx = {c: i for i, c in enumerate(cub)}
def lmul(f, g):
    out = {}
    for a, c in f.items():
        for b, d in g.items():
            k = tuple(sorted(a + b)); out[k] = out.get(k, 0) + c * d
    return out
lin = lambda v: {(i,): v[i] for i in range(8)}
def cof(M, i, j):
    r = [a for a in range(3) if a != i]; c = [b for b in range(3) if b != j]
    p = lmul(lin(M[r[0]][c[0]]), lin(M[r[1]][c[1]])); q = lmul(lin(M[r[0]][c[1]]), lin(M[r[1]][c[0]]))
    for k, v in q.items(): p[k] = p.get(k, 0) - v
    return p
def rowsof(M):
    out = []
    for i in range(3):
        for j in range(3):
            g = cof(M, i, j)
            for k in range(8):
                v = [mp.mpc(0)] * 120
                for idx, c in lmul(g, {(k,): 1}).items(): v[cidx[idx]] += c
                n = mp.sqrt(sum(abs(x) ** 2 for x in v)); out.append([x / n for x in v])
    return out
def svals(R, name):
    M = mp.matrix(R); S = mp.svd_c(M, compute_uv=False)
    s = sorted([S[i] for i in range(min(M.rows, M.cols))], reverse=True)
    print("  %s (%d rows): " % (name, M.rows), flush=True)
    for a, b in ((0, 3), (50, 60), (105, 116)):
        if a < len(s): print("     s%d..s%d: %s" % (a + 1, min(b, len(s)), " ".join(mp.nstr(x, 3) for x in s[a:b])), flush=True)
    return s
print("eps = 1/%s, dps %d" % (D, mp.mp.dps), flush=True)
RA = rowsof(A); RB = rowsof(B)
svals(RA, "cof(A) x"); svals(RB, "cof(B) x"); svals(RA + RB, "both")
