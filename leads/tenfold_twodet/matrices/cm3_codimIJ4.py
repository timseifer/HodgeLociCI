"""cm3: codim (I_T + J)_4 at F_eps, by reducing the 216 generators g*m of I(T)_4 modulo J onto the 70 squarefree quartic
monomials (a basis of R_4 near the Fermat point): x_i^2 = (1/3) d_i F + (x_i^2 - (1/3) d_i F), the second term O(eps).
Also psi on the reduced basis (check: psi kills the reduced rows). NUMERICAL (mpmath). AI-written, unreviewed.
usage: python3 cm3_codimIJ4.py EPS_DENOM [DPS] [TRIPLE]   (TRIPLE: rr | rc | cc  -- rows/cols of A and of B)"""
import sys, json, itertools
from fractions import Fraction
import mpmath as mp
D = sys.argv[1]; mp.mp.dps = int(sys.argv[2]) if len(sys.argv) > 2 else 120; TR = sys.argv[3] if len(sys.argv) > 3 else "rr"
EPS = Fraction(1, int(D)); ZETA = mp.exp(mp.j * mp.pi / 3); TOL = mp.mpf(10) ** (-mp.mp.dps + 10)
cx = lambda v: mp.mpc(mp.mpf(v[0]), mp.mpf(v[1]))
ld = lambda f: [[[cx(x) for x in json.load(open(f))["M"][i][j]] for j in range(3)] for i in range(3)]
A = ld("results/route_c/polished_A_%s.json" % D); B = ld("results/route_c/polished_B_%s.json" % D)
cub = [tuple(c) for c in itertools.combinations_with_replacement(range(8), 3)]
F = dict(zip(cub, [cx(v) for v in json.load(open("results/route_c/mx4_eps%s_N30.json" % D))["F"]]))
def lmul(f, g):
    out = {}
    for a, c in f.items():
        for b, d in g.items():
            k = tuple(sorted(a + b)); out[k] = out.get(k, 0) + c * d
    return out
# x_i^2 == N_i mod J with N_i = x_i^2 - d_i F / (3 c_iii) ... normalise by the coefficient of x_i^3 in F
N = []
for i in range(8):
    p = {}
    for k, c in F.items():
        n = k.count(i)
        if n: kk = list(k); kk.remove(i); p[tuple(kk)] = p.get(tuple(kk), 0) + n * c
    lead = p[(i, i)]; N.append({k: -c / lead for k, c in p.items() if k != (i, i)})
def reduce(poly):
    out = {}; work = dict(poly); steps = 0
    while work:
        steps += 1
        nxt = {}
        for k, c in work.items():
            if abs(c) < TOL: continue
            rep = next((i for i in range(8) if k.count(i) >= 2), None)
            if rep is None: out[k] = out.get(k, 0) + c; continue
            kk = list(k); kk.remove(rep); kk.remove(rep)
            for m, d in N[rep].items():
                key = tuple(sorted(kk + list(m))); nxt[key] = nxt.get(key, 0) + c * d
        work = nxt
        if steps > 400: raise SystemExit("no convergence")
    return out
sqf = [tuple(c) for c in itertools.combinations(range(8), 4)]; sidx = {c: i for i, c in enumerate(sqf)}
lin = lambda v: {(i,): v[i] for i in range(8)}
def minor(M, r1, r2, c1, c2):
    p = lmul(lin(M[r1][c1]), lin(M[r2][c2])); q = lmul(lin(M[r1][c2]), lin(M[r2][c1]))
    for k, c in q.items(): p[k] = p.get(k, 0) - c
    return p
tr = lambda M: [[M[r][c] for r in range(3)] for c in range(3)]
rowm = lambda M: [minor(M, 0, 1, a, b) for a, b in ((0, 1), (0, 2), (1, 2))]
gens = (rowm(A) if TR[0] == "r" else rowm(tr(A))) + (rowm(B) if TR[1] == "r" else rowm(tr(B)))
quadm = [tuple(c) for c in itertools.combinations_with_replacement(range(8), 2)]
rows = []
for g in gens:
    for m in quadm:
        r = reduce(lmul(g, {m: 1})); v = [mp.mpc(0)] * 70
        for k, c in r.items(): v[sidx[k]] += c
        n = mp.sqrt(sum(abs(x) ** 2 for x in v))
        if n == 0: nz = globals().get('nz', 0) + 1; globals()['nz'] = nz; continue
        rows.append([x / n for x in v])
print("   rows reducing to exactly 0:", globals().get("nz", 0), "of", 216)
S = mp.svd_c(mp.matrix(rows), compute_uv=False); s = sorted([S[i] for i in range(70)], reverse=True)
print("eps = 1/%s, %s, dps %d: (I_T + J)_4 in R_4 (dim 70): s1 %s .. s65..70: %s" % (D, TR, mp.mp.dps, mp.nstr(s[0], 3), " ".join(mp.nstr(x, 3) for x in s[64:70])), flush=True)
# psi on the squarefree basis, then psi on reduced rows (should vanish) -- reuse the period file
psi = {}
for line in open("periods_deg4_order30.txt"):
    if line.startswith("#"): continue
    parts = line.strip().rstrip(";").split(";")
    ex = tuple(int(t) for t in parts[0].strip().strip("{}").split(","))
    v = [tuple(Fraction(t) for t in p.split()) for p in parts[1:]]
    a = sum(c[0] * EPS ** n for n, c in enumerate(v)); b = sum(c[1] * EPS ** n for n, c in enumerate(v))
    psi[ex] = mp.mpf(a.numerator) / a.denominator + mp.mpf(b.numerator) / b.denominator * ZETA
def ex(idx):
    e = [0] * 8
    for i in idx: e[i] += 1
    return tuple(e)
ps = [psi[ex(k)] for k in sqf]; nps = mp.sqrt(sum(abs(x) ** 2 for x in ps))
print("   max |psi(reduced row)| / |psi| = %s" % mp.nstr(max(abs(sum(r[i] * ps[i] for i in range(70))) for r in rows) / nps, 3), flush=True)
