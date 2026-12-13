#!/usr/bin/env python3
"""t5/t8: rational reconstruction mod p of r(e) from values r(c), Taylor coefficients at e = 0, comparison with predictions.
MOD p. AI-written, unreviewed.  usage: python3 t5_reconstruct.py P OUTPREFIX [HOLDOUT=8]"""
import sys

p = int(sys.argv[1]); pre = sys.argv[2]; hold = int(sys.argv[3]) if len(sys.argv) > 3 else 8
NORD = int(sys.argv[4]) if len(sys.argv) > 4 else 2
preds = [list(map(int, l.split())) for l in open(pre + ".pred") if l.strip()]
rows = [list(map(int, l.split())) for l in open(pre + ".vals") if l.strip()]
rows.sort()
cs = [r[0] for r in rows]


import numpy as np


def kernel(M, ncols):
    """one nonzero kernel vector of M (list of rows) mod p, or None (numpy, int64; p < 2^31)"""
    A = np.array(M, dtype=np.int64) % p; piv = []; row = 0; nr = A.shape[0]
    for col in range(ncols):
        nzr = np.nonzero(A[row:, col])[0]
        if len(nzr) == 0: continue
        pr = row + nzr[0]
        if pr != row: A[[row, pr]] = A[[pr, row]]
        A[row] = A[row] * pow(int(A[row, col]), p - 2, p) % p
        f = A[:, col].copy(); f[row] = 0
        nz = np.nonzero(f)[0]
        if len(nz): A[nz] = (A[nz] - np.outer(f[nz], A[row]) % p) % p
        piv.append(col); row += 1
        if row == nr: break
    free = [c for c in range(ncols) if c not in set(piv)]
    if not free: return None
    fc = free[0]; v = [0] * ncols; v[fc] = 1
    for i, c in enumerate(piv): v[c] = int(-A[i, fc]) % p
    return v


def ev(poly, c): return sum(a * pow(c, i, p) for i, a in enumerate(poly)) % p


DHINT = [None]


def reconstruct(xs, ys):
    """minimal D with a kernel (monotone in D) by bisection, then the held-out check"""
    nfit = len(xs) - hold; Dmax = (nfit - 2) // 2
    def sol(D):
        M = [[pow(x, i, p) for i in range(D + 1)] + [(-y * pow(x, i, p)) % p for i in range(D + 1)]
             for x, y in zip(xs[:nfit], ys[:nfit])]
        return kernel(M, 2 * D + 2)
    if Dmax < 0: return None
    if DHINT[0] is not None and DHINT[0] <= Dmax and sol(DHINT[0]) is not None and (DHINT[0] == 0 or sol(DHINT[0] - 1) is None):
        lo, hi = DHINT[0] - 1, DHINT[0]   # minimal degree of the previous P is minimal here too (checked: D works, D-1 does not)
    elif sol(Dmax) is None: return None
    else: lo, hi = -1, Dmax
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if sol(mid) is None: lo = mid
        else: hi = mid
    v = sol(hi); D = hi; num, den = v[:D + 1], v[D + 1:]; DHINT[0] = D
    if all(ev(den, x) and ev(num, x) * pow(ev(den, x), p - 2, p) % p == y for x, y in zip(xs, ys)):
        return num, den, D
    return None


def taylor(num, den, N=2):
    if den[0] % p == 0: return None
    inv = pow(den[0], p - 2, p); out = []
    for j in range(N + 1):
        s = (num[j] if j < len(num) else 0) - sum(out[i] * (den[j - i] if j - i < len(den) else 0) for i in range(j))
        out.append(s * inv % p)
    return out


ok = [0] * (NORD + 1); nz = [0] * (NORD + 1); ntest = len(preds)
for s in range(ntest):
    ys = [r[1 + s] for r in rows]
    rec = reconstruct(cs, ys)
    if rec is None:
        print(f"P{s}: reconstruction FAILED with {len(cs)} points"); continue
    num, den, D = rec; tc = taylor(num, den, NORD)
    agree = [tc[j] == preds[s][j] for j in range(NORD + 1)]
    for j in range(NORD + 1): ok[j] += agree[j]; nz[j] += preds[s][j] != 0
    print(f"P{s}: degree bound {D}, taylor {tc}, predicted {preds[s]}, agree {agree}")
print(f"SUMMARY {pre}: points {len(cs)} (held out {hold}); " + ", ".join(f"e^{j} {ok[j]}/{ntest} ({nz[j]} nonzero)" for j in range(NORD + 1)))
