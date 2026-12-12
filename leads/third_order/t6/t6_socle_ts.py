#!/usr/bin/env python3
"""t6 (fast version): does P*G1^2 reach the socle of the Jacobian ring of a quartic sixfold containing a 3-plane?
MOD p. AI-written, unreviewed.

F = sum_nu (x_nu^4 + x_nu y_nu^3) = sum_nu x_nu psi_nu, psi_nu = x_nu^3 + y_nu^3 (k = 3, d = 4; Y = {x = 0}).
Thom-Sebastiani: R/J = (x) A_nu, A = k[x,y]/(4x^3 + y^3, x y^2), socle degree 4 per block, 16 in total.
(A)_4 is spanned by x^3 y; y^4 = -4 x^3 y; x^4, x^2y^2, xy^3 = 0. The socle functional L on degree 16 is the product of the
block functionals lambda(x^3 y) = 1, lambda(y^4) = -4 (up to a nonzero scalar). P*G1^2 is not in J iff L(P*G1^2) != 0.
Pruning (exact): monomials divisible by x_nu y_nu^2 or x_nu^4, or with block degree > 4, lie in J and are dropped.
usage: python3 t6_socle_ts.py P SEED NTEST
"""
import random, sys

p = int(sys.argv[1]); random.seed(int(sys.argv[2])); ntest = int(sys.argv[3])
NB = 4  # blocks; variable order x0..x3, y0..y3


def monos(deg, nv=8):
    if nv == 1: return [(deg,)]
    return [(i,) + m for i in range(deg, -1, -1) for m in monos(deg - i, nv - 1)]


def dead(m):
    for nu in range(NB):
        x, y = m[nu], m[NB + nu]
        if x + y > 4 or (x >= 1 and y >= 2) or x >= 4: return True
    return False


def mul(f, g):
    h = {}
    for m1, c1 in f.items():
        for m2, c2 in g.items():
            m = tuple(a + b for a, b in zip(m1, m2))
            if dead(m): continue
            h[m] = (h.get(m, 0) + c1 * c2) % p
    return {m: c for m, c in h.items() if c}


def add(f, g):
    h = dict(f)
    for m, c in g.items(): h[m] = (h.get(m, 0) + c) % p
    return {m: c for m, c in h.items() if c}


def rnd(deg): return {m: random.randrange(p) for m in monos(deg)}


def var(i): m = [0] * 8; m[i] = 1; return {tuple(m): 1}


def lam_block(x, y):
    if (x, y) == (3, 1): return 1
    if (x, y) == (0, 4): return p - 4
    return 0


def L(f):
    s = 0
    for m, c in f.items():
        if sum(m) != 16: continue
        v = c
        for nu in range(NB):
            v = v * lam_block(m[nu], m[NB + nu]) % p
            if not v: break
        s = (s + v) % p
    return s


psi = [add({tuple(3 if j == nu else 0 for j in range(8)): 1}, {tuple(3 if j == NB + nu else 0 for j in range(8)): 1}) for nu in range(NB)]
# controls: L kills J_16 (random multiples of each partial derivative), L(socle monomial) = 1
dF = []
for nu in range(NB):
    xm = lambda e: {tuple(e[j] for j in range(8)): 1}
    ex3 = [0] * 8; ex3[nu] = 3; ey3 = [0] * 8; ey3[NB + nu] = 3; exy2 = [0] * 8; exy2[nu] = 1; exy2[NB + nu] = 2
    dF.append(add({tuple(ex3): 4}, {tuple(ey3): 1}))      # d/dx_nu
    dF.append({tuple(exy2): 3})                           # d/dy_nu
ctrl = [L(mul(rnd(13), g)) for g in dF[:4]]
soc = tuple([3] * NB + [1] * NB)
print(f"controls: L(random * dF) = {ctrl} (must be 0), L(socle monomial) = {L({soc: 1})} (must be 1)")
cnt = 0
for s in range(ntest):
    a = [rnd(1) for _ in range(NB)]; b = [rnd(3) for _ in range(NB)]
    G1 = {}
    for nu in range(NB): G1 = add(G1, add(mul(var(nu), b[nu]), mul(a[nu], psi[nu])))
    P = rnd(8)
    v = L(mul(P, mul(G1, G1)))
    cnt += v != 0
    print(f"test {s}: L(P*G1^2) = {v}", flush=True)
print(f"SUMMARY p={p} seed={sys.argv[2]}: P*G1^2 not in J for {cnt}/{ntest}")
