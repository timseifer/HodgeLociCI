# so2 (main session, 28 Nov 2026; so1 with a table-lookup D2F): complete second-order test at order N+1 (PREREG_second_order.md), built on main_N.py,
# itself a generalisation of blind check 20's complete linear test to an N-jet: checks c_1..c_N = 0, computes
# c_{N+1} with T_{N+1} = 0, and tests whether a first-order correction (dT_2..dT_N, T_{N+1}) fixes order N+1.
# usage: python3 main_N.py p z lam jetfile N
import sys, time, subprocess, os, itertools
sys.path.insert(0, "/home/claude/hodgelocici/leads/movasati_arc/blind_check14/own")
from own import Ctx, L1, L2, M
import numpy as np
from flint import nmod_mat
p = int(sys.argv[1]); S = Ctx(p, int(sys.argv[2]) % p); lam = int(sys.argv[3]); jf = sys.argv[4]; N = int(sys.argv[5])
P = S.Pspace(L1) + S.Pspace(L2) * lam
tab = S.ptable(P)
W = np.zeros(128, dtype=np.int64); W[:80] = S.W
W.tofile("W.bin"); tab.astype(np.int64).tofile("tab.bin")
Ts = [S.parse(l) for l in open(jf) if l.strip()][:N]
assert len(Ts) == N
T0 = time.time()
def log(*a): print("[%6.0fs]" % (time.time()-T0), *a, flush=True)
def monlist(D):
    B = D + 1; out = []
    for k in range(B**M):
        t = k; s = []
        for j in range(M): s.append(t % B); t //= B
        if sum(s) == D: out.append(tuple(s))
    return out
mon2 = monlist(2); i2 = {m: i for i, m in enumerate(mon2)}
ms = [tuple(int(v) for v in np.bincount(c, minlength=M)) for c in itertools.combinations_with_replacement(range(M), 5)]
ms.sort(key=lambda s: sum(s[j]*6**j for j in range(M))); i5 = {m: i for i, m in enumerate(ms)}
cub = [tuple(int(v) for v in np.bincount(c, minlength=M)) for c in itertools.combinations_with_replacement(range(M), 3)]
def dump(f, fn):
    n = len(f); rec = np.zeros(n, dtype=[('e', 'u1', (10,)), ('c', '<u4')])
    rec['e'] = np.fromiter(itertools.chain.from_iterable(f.monoms()), dtype=np.uint8, count=n*M).reshape(n, M)
    rec['c'] = np.fromiter((int(c) for c in f.coeffs()), dtype=np.uint32, count=n); rec.tofile(fn)
def phi(f, D, tag):
    fn = "t_%s.bin" % tag; dump(f, fn)
    subprocess.run(["./phi", str(D), "W.bin", "tab.bin", fn, "o_%s.bin" % tag], check=True)
    r = np.fromfile("o_%s.bin" % tag, dtype=np.int64); os.remove(fn); os.remove("o_%s.bin" % tag); return r
def per(f, tag):
    r = phi(f, 2, tag); return np.array([r[i2[q]] for q in S.Q], dtype=np.int64)
def rk(X): return nmod_mat(X.shape[0], X.shape[1], [int(v) for v in (X % p).flatten()], p).rank()
E = S.expseries(Ts, N)
log("sizes", [len(e) for e in E])
c = {n: per(E[n], "c%d" % n) for n in range(1, N + 1)}
log("nonzero c_n, n = 1..%d:" % N, [int(np.count_nonzero(c[n])) for n in range(1, N + 1)])
A = {}
for k in range(0, N + 1):
    r = phi(E[k], 5, "A%d" % k)
    A[k] = np.array([[r[i5[tuple(a+b for a, b in zip(q, m))]] for m in cub] for q in S.Q], dtype=np.int64)
def tvec(T): return np.array([int(T[m]) if True else 0 for m in cub], dtype=np.int64)
TV = [tvec(T) for T in Ts]
def cform(n):   # c_n via the linear formula c_n = (1/n) sum_j j A_{n-j} T_j  (T_n included if j <= N)
    acc = np.zeros(45, dtype=np.int64)
    for j in range(1, min(n, N) + 1): acc = (acc + j * (A[n-j] @ TV[j-1])) % p
    return acc * pow(n, p-2, p) % p
log("control: the linear formula reproduces c_%d:" % N, bool(((cform(N) - c[N]) % p == 0).all()))
c[N+1] = cform(N+1)
log("c_%d (T_%d = 0) nonzero:" % (N+1, N+1), int(np.count_nonzero(c[N+1])))
nb = N  # orders 2..N+1, unknowns dT_2..dT_N, T_{N+1}
J = np.zeros((45*nb, 220*nb), dtype=np.int64)
for n in range(2, N + 2):
    for j in range(2, n + 1):
        J[45*(n-2):45*(n-1), 220*(j-2):220*(j-1)] = A[n-j]
prev = 0
for n in range(2, N + 2):
    r = rk(J[:45*(n-1), :220*(n-1)]); log("order", n, ": extra conditions beyond the 19 fixed by T_n:", r - prev - 19); prev = r

rvec = np.zeros(45*nb, dtype=np.int64); rvec[45*(nb-1):] = c[N+1] % p
def nullsp(X):
    m = nmod_mat(X.shape[0], X.shape[1], [int(v) for v in (X % p).flatten()], p); Y, k = m.nullspace()
    return np.array([[int(Y[i, j]) for j in range(k)] for i in range(X.shape[1])], dtype=np.int64)
L = nullsp(J.T)            # 405 x m : left kernel
K = nullsp(J)              # 1980 x k : first-order moves
log("rank J", rk(J), "; left kernel dim", L.shape[1], "; first-order moves dim", K.shape[1])
log("control: L^T J = 0:", not ((L.T @ J) % p).any())
R = L.T @ rvec % p
log("R = L^T r nonzero components:", int(np.count_nonzero(R)))
def poly(v): return S.ctx.from_dict({cub[i]: int(v[i]) % p for i in range(220) if v[i] % p})
Mm = 10
def _cnt():
    c = [[0]*64 for _ in range(Mm+1)]; c[Mm] = [1] + [0]*63
    for j in range(Mm-1, -1, -1):
        for r in range(64): c[j][r] = sum(c[j+1][r-t] for t in range(r+1))
    return c
CNT = _cnt()
def rank8(s_):
    rem = sum(s_); rk_ = 0
    for j in range(Mm-1):
        for t in range(s_[j]): rk_ += CNT[j+1][rem-t]
        rem -= s_[j]
    return rk_
def phi8(f, tag):
    fn = "t_%s.bin" % tag; dump(f, fn)
    subprocess.run(["./phi8", "8", "W.bin", "tab.bin", fn, "o_%s.bin" % tag], check=True)
    r = np.fromfile("o_%s.bin" % tag, dtype=np.int64); os.remove(fn); os.remove("o_%s.bin" % tag); return r
KMAX = N + 1 - 4
Phi8 = {k_: phi8(E[k_], "P8_%d" % k_) for k_ in range(KMAX + 1)}
log("Phi8 tables for E_0..E_%d built" % KMAX)
sext = [tuple(int(v) for v in np.bincount(cc, minlength=Mm)) for cc in itertools.combinations_with_replacement(range(Mm), 6)]
isx = {m: i for i, m in enumerate(sext)}
QR = np.array([[rank8(tuple(a_ + b_ for a_, b_ in zip(q, m))) for m in sext] for q in S.Q], dtype=np.int64)   # 45 x 5005
log("rank table built")
def svec(P_):
    v = np.zeros(len(sext), dtype=np.int64)
    for m, c_ in zip(P_.monoms(), P_.coeffs()): v[isx[tuple(m)]] = int(c_)
    return v
def D2F(d):
    dT = {j: poly(d[220*(j-2):220*(j-1)]) for j in range(2, N + 2)}
    Pv = {}
    for m in range(4, N + 2):
        acc = S.ctx.from_dict({})
        for a_ in range(2, m - 1):
            b_ = m - a_
            if 2 <= b_ <= N + 1 and a_ <= N + 1: acc = acc + dT[a_] * dT[b_]
        Pv[m] = svec(acc) % p
    out = np.zeros(45*nb, dtype=np.int64)
    for n in range(4, N + 2):
        tot = np.zeros(45, dtype=np.int64)
        for k_ in range(0, n - 3):
            tab_ = Phi8[k_][QR]            # 45 x 5005: Psi(q x^mu E_k)
            tot = (tot + (tab_ % p) @ Pv[n - k_] % p) % p
        out[45*(n-2):45*(n-1)] = tot
    return out
rng = np.random.default_rng(7)
def Fat(Tlist):      # c_2..c_{N+1} for a full list T_1..T_{N+1} (T_{N+1} enters c_{N+1} linearly)
    Ee = S.expseries(Tlist[:N], N)
    out = np.zeros(45*nb, dtype=np.int64)
    for n in range(2, N + 1): out[45*(n-2):45*(n-1)] = per(Ee[n], "f%d" % n)
    Ak = {k_: A[k_] if False else None for k_ in range(N + 1)}
    acc = np.zeros(45, dtype=np.int64)
    for j in range(1, N + 2):
        Akk = Afun_at(Ee, N + 1 - j); acc = (acc + j * (Akk @ tvec(Tlist[j-1]))) % p
    out[45*(nb-1):] = acc * pow(N + 1, p-2, p) % p
    return out
def Afun_at(Ee, k_):
    r = phi(Ee[k_], 5, "B%d" % k_)
    return np.array([[r[i5[tuple(a+b for a, b in zip(q, m))]] for m in cub] for q in S.Q], dtype=np.int64)
import os
qf = "Qs2_%d.npy" % p
Qs = list(np.load(qf).T) if os.path.exists(qf) else []
rkq = rk(np.array(Qs).T) if Qs else 0; stall = 0
log("resumed with", len(Qs), "samples, rank", rkq)
rng = np.random.default_rng(7 + len(Qs))
while stall < 6 and len(Qs) < 80:
    d = K @ rng.integers(0, p, size=K.shape[1]) % p
    Qs.append(L.T @ D2F(d) % p); r_ = rk(np.array(Qs).T)
    stall = stall + 1 if r_ == rkq else 0; rkq = r_
    np.save(qf, np.array(Qs).T)
    log("sample", len(Qs) - 1, ": rank of span{Q(d)}", rkq)
QM = np.array(Qs).T % p
r1 = rk(QM); r2 = rk(np.hstack([QM, R.reshape(-1, 1)]))
log("RESULT span{Q(d)} rank", r1, "; with R:", r2, "->", "R IN the span (second order could fix order %d)" % (N + 1) if r1 == r2 else "R NOT in the span (no second-order fix in any direction)")
# control (i): second derivative by polynomial fit along t -> x + t d
rng0 = np.random.default_rng(99); d0 = K @ rng0.integers(0, p, size=K.shape[1]) % p
base = Ts + [S.ctx.from_dict({})]
vals = []
for t in range(6):
    Tl = [base[0]] + [base[j] + poly(t * d0[220*(j-1):220*j] % p) for j in range(1, N + 1)]
    vals.append(Fat(Tl))
log("control: F along a line evaluated at t = 0..5")
V = np.array(vals) % p
# fit degree-7 polynomial in t per component; coefficient of t^2
from flint import nmod_mat as NM
Vd = NM(6, 6, [pow(t, e, p) for t in range(6) for e in range(6)], p).inv()
Vdn = np.array([[int(Vd[i, j]) for j in range(6)] for i in range(6)], dtype=np.int64)
coef = Vdn @ V % p                 # 6 x 405, coef[e] = coefficient of t^e
d2 = D2F(d0)
log("control (i): 2 * [t^2] F(x + t d) equals D2F(d, d):", not ((2 * coef[2] - d2) % p).any(), "; [t^1] equals J d:", not ((coef[1] - J @ d0) % p).any(), "; F(x) correct:", not ((coef[0] - rvec) % p).any())
