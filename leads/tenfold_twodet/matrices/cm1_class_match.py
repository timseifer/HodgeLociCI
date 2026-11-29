"""cm1: does the transported class [P1] - [P2] (period functional psi_eps on quartics) kill the ideal of the degree-9
threefold T_eps built from the polished matrices A, B?  NUMERICAL (mpmath).  AI-written, unreviewed.
PREREG_class_match.md.  usage (from this folder):
    python3 cm1_class_match.py EPS_DENOM   (e.g. 800; uses results/route_c/polished_{A,B}_<d>.json, mx4_eps<d>_N30.json)
For the spanning set {g * m : g one of the generating quadrics, m a quadric monomial} it prints
max |psi(g m)| / (|psi| |g m|), and the same for J_4 (sanity), for the control (rows of A, columns of B) and for a
negative control (rows of A, rows of a random matrix)."""
import sys, json, itertools, random
from fractions import Fraction
import mpmath as mp
mp.mp.dps = 250
D = sys.argv[1]; EPS = Fraction(1, int(D)); here = sys.argv[2] if len(sys.argv) > 2 else "."
ZETA = mp.exp(mp.j * mp.pi / 3)
def q2c(a, b): return mp.mpf(a.numerator) / a.denominator + (mp.mpf(b.numerator) / b.denominator) * ZETA
cx = lambda v: mp.mpc(mp.mpf(v[0]), mp.mpf(v[1]))
psi = {}
for line in open(here + "/periods_deg4_order30.txt"):
    if line.startswith("#"): continue
    parts = line.strip().rstrip(";").split(";")
    ex = tuple(int(t) for t in parts[0].strip().strip("{}").split(","))
    v = [tuple(Fraction(t) for t in p.split()) for p in parts[1:]]
    psi[ex] = q2c(sum(c[0] * EPS ** n for n, c in enumerate(v)), sum(c[1] * EPS ** n for n, c in enumerate(v)))
npsi = mp.sqrt(sum(abs(x) ** 2 for x in psi.values()))
ld = lambda f: [[[cx(x) for x in json.load(open(f))["M"][i][j]] for j in range(3)] for i in range(3)]
A = ld(here + "/results/route_c/polished_A_%s.json" % D); B = ld(here + "/results/route_c/polished_B_%s.json" % D)
F = [cx(v) for v in json.load(open(here + "/results/route_c/mx4_eps%s_N30.json" % D))["F"]]
cub = [tuple(c) for c in itertools.combinations_with_replacement(range(8), 3)]
quadm = [tuple(c) for c in itertools.combinations_with_replacement(range(8), 2)]
def ex(idx):
    e = [0] * 8
    for i in idx: e[i] += 1
    return tuple(e)
def lmul(f, g):                                   # polynomials as dict idx-tuple -> coeff
    out = {}
    for a, c in f.items():
        for b, d in g.items():
            k = tuple(sorted(a + b)); out[k] = out.get(k, 0) + c * d
    return out
lin = lambda v: {(i,): v[i] for i in range(8) if v[i] != 0}
def minor(M, r1, r2, c1, c2): # M[r][c] linear forms
    p = lmul(lin(M[r1][c1]), lin(M[r2][c2])); q = lmul(lin(M[r1][c2]), lin(M[r2][c1]))
    for k, c in q.items(): p[k] = p.get(k, 0) - c
    return p
def rowminors(M): return [minor(M, 0, 1, a, b) for a, b in ((0, 1), (0, 2), (1, 2))]
def colminors(M): return [minor([[M[r][c] for r in range(3)] for c in range(3)], 0, 1, a, b) for a, b in ((0, 1), (0, 2), (1, 2))]
def test(gens, name):
    worst = mp.mpf(0); typ = []
    for g in gens:
        for m in quadm:
            q = lmul(g, {m: 1}); nq = mp.sqrt(sum(abs(c) ** 2 for c in q.values()))
            val = abs(sum(c * psi[ex(k)] for k, c in q.items())) / (npsi * nq)
            worst = max(worst, val); typ.append(val)
    typ.sort()
    print("  %-40s max %s  median %s" % (name, mp.nstr(worst, 3), mp.nstr(typ[len(typ) // 2], 3)), flush=True)
# partial derivatives of F (quadrics)
Fd = dict(zip(cub, F)); part = []
for i in range(8):
    p = {}
    for k, c in Fd.items():
        n = k.count(i)
        if n: kk = list(k); kk.remove(i); p[tuple(kk)] = p.get(tuple(kk), 0) + n * c
    part.append(p)
print("eps = 1/%s, |psi| = %s" % (D, mp.nstr(npsi, 4)))
test(part, "J_4 (sanity, expect ~0)")
test(rowminors(A) + rowminors(B), "T(rows A, rows B)")
test(rowminors(A) + colminors(B), "T(rows A, cols B)")
test(colminors(A) + colminors(B), "T(cols A, cols B)")
random.seed(1)
C = [[[mp.mpf(random.randint(-9, 9)) for _ in range(8)] for _ in range(3)] for _ in range(3)]
test(rowminors(A) + rowminors(C), "control T(rows A, rows random) (expect O(1))")
test(rowminors(A), "rows of A alone (codim 2, expect O(1))")
