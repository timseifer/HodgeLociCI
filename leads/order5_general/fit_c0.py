# fit of the c0 order-5 values (MOD p) as a rational function of lambda. AI-written (agent O5G).
# usage: python3 fit_c0.py p c0_fermat_p<p>.out
import sys
from fractions import Fraction
p = int(sys.argv[1]); rows = {}
for l in open(sys.argv[2]):
    if '=>' not in l: continue
    k, v = l.split(' => ')
    v = v.strip().strip('{}').split(',')
    rows[k.strip()] = (v[0].strip('"'), int(v[1]), int(v[2]) % p, v[3])
inv = lambda a: pow(a % p, p - 2, p)
def fr(s):
    f = Fraction(s); return f.numerator * inv(f.denominator) % p
print("lambda: status order value invariant")
for k, r in rows.items(): print(" ", k, r)
pts = [(fr(k), r[2]) for k, r in rows.items() if k not in ('1', '-1') and r[0] == 'obstructed' and r[1] == 5]
# (1) registered law: v * lam^3 / ((lam-1)(lam+1)^2) constant?
rat = [v * pow(t, 3, p) * inv((t - 1) * (t + 1) ** 2) % p for t, v in pts]
print("ratio v*lam^3/((lam-1)(lam+1)^2) over", len(pts), "points:", sorted(set(rat)))
# (2) blind fit: smallest a+b with N(t) = v D(t), deg N <= a, deg D <= b, D monic leading... solve nullspace mod p
def nullspace(M, ncols):
    M = [r[:] for r in M]; piv = []; r = 0
    for c in range(ncols):
        pr = next((i for i in range(r, len(M)) if M[i][c] % p), None)
        if pr is None: continue
        M[r], M[pr] = M[pr], M[r]; iv = inv(M[r][c]); M[r] = [x * iv % p for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] % p:
                f = M[i][c]; M[i] = [(x - f * y) % p for x, y in zip(M[i], M[r])]
        piv.append(c); r += 1
    free = [c for c in range(ncols) if c not in piv]
    basis = []
    for f in free:
        v = [0] * ncols; v[f] = 1
        for i, c in enumerate(piv): v[c] = (-M[i][f]) % p
        basis.append(v)
    return basis
best = None
for tot in range(0, len(pts) - 2):
    for a in range(tot + 1):
        b = tot - a
        M = [[pow(t, i, p) for i in range(a + 1)] + [(-v * pow(t, j, p)) % p for j in range(b + 1)] for t, v in pts]
        ns = nullspace(M, a + b + 2)
        if len(ns) == 1: best = (a, b, ns[0]); break
    if best: break
def mult(poly, r):
    m = 0
    while len(poly) > 1 and sum(c * pow(r, i, p) for i, c in enumerate(poly)) % p == 0:
        # synthetic division by (t - r)
        n = len(poly) - 1; q = [0] * n; acc = 0
        for i in range(n, 0, -1):
            acc = (poly[i] + acc * r) % p if i == n else (poly[i] + q[i] * r) % p
            q[i - 1] = acc
        poly = q; m += 1
    return m
if best:
    a, b, v = best; N = v[:a + 1]; D = v[a + 1:]
    while len(N) > 1 and N[-1] == 0: N.pop()
    while len(D) > 1 and D[-1] == 0: D.pop()
    print("blind fit: deg N =", len(N) - 1, ", deg D =", len(D) - 1, "(", len(pts), "points,", len(pts) - (a + b + 1), "spare)")
    print("zero order of N at lambda=-1:", mult(N, p - 1), " at lambda=1:", mult(N, 1), " pole order (D) at 0:", mult(D, 0))
    print("N coefficients (low->high):", N); print("D coefficients:", D)
