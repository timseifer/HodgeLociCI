# polish.py (main session, 29 Nov 2026): Gauss-Newton polish of det B = G_B (and det A = G_A) from mx4_pipeline's JSON.
# Minimal-norm steps (SVD pseudo-inverse; the ~16-dimensional gauge GL3 x GL3 / scalars gives small singular values).
import sys, json, itertools, mpmath as mp
mp.mp.dps = int(sys.argv[3]) if len(sys.argv) > 3 else 250
d = json.load(open(sys.argv[1])); which = sys.argv[2]           # "A" or "B"
cx = lambda v: mp.mpc(mp.mpf(v[0]), mp.mpf(v[1]))
M = [[[cx(d[which][i][j][k]) for k in range(8)] for j in range(3)] for i in range(3)]
G = [cx(v) for v in d["G" + which]]
cub = [tuple(c) for c in itertools.combinations_with_replacement(range(8), 3)]; cidx = {c: i for i, c in enumerate(cub)}
quad = [tuple(c) for c in itertools.combinations_with_replacement(range(8), 2)]; qidx = {c: i for i, c in enumerate(quad)}
def mul(*forms):
    cur = {(): mp.mpf(1)}
    for f in forms:
        nxt = {}
        for idx, c in cur.items():
            for i in range(8):
                if f[i] == 0: continue
                key = tuple(sorted(idx + (i,))); nxt[key] = nxt.get(key, 0) + c * f[i]
        cur = nxt
    return cur
def det3(M):
    out = [mp.mpc(0)] * 120
    for perm, sg in (((0, 1, 2), 1), ((1, 2, 0), 1), ((2, 0, 1), 1), ((0, 2, 1), -1), ((2, 1, 0), -1), ((1, 0, 2), -1)):
        for idx, c in mul(M[0][perm[0]], M[1][perm[1]], M[2][perm[2]]).items(): out[cidx[idx]] += sg * c
    return out
def cof(M, i, j):
    r = [a for a in range(3) if a != i]; c = [b for b in range(3) if b != j]
    q = {}
    for idx, v in mul(M[r[0]][c[0]], M[r[1]][c[1]]).items(): q[idx] = q.get(idx, 0) + v
    for idx, v in mul(M[r[0]][c[1]], M[r[1]][c[0]]).items(): q[idx] = q.get(idx, 0) - v
    s = (-1) ** (i + j); return {k: s * v for k, v in q.items()}
nrm = lambda v: mp.sqrt(sum(abs(x) ** 2 for x in v))
nG = nrm(G)
def resid(M): D = det3(M); return [D[i] - G[i] for i in range(120)]
r = resid(M); print("start: |det - G|/|G| = %s" % mp.nstr(nrm(r) / nG, 4), flush=True)
for it in range(int(sys.argv[4]) if len(sys.argv) > 4 else 5):
    J = mp.matrix(120, 72)
    for i in range(3):
        for j in range(3):
            C = cof(M, i, j)
            for k in range(8):
                col = 8 * (3 * i + j) + k
                for idx, v in C.items(): J[cidx[tuple(sorted(idx + (k,)))], col] += v
    U, S, V = mp.svd_c(J)
    s = [S[i] for i in range(72)]
    rank = sum(1 for x in s if x > s[0] * mp.mpf(10) ** (-(mp.mp.dps // 3)))
    rv = mp.matrix(r)
    # minimal-norm least-squares step: delta = - V^H S^+ U^H r on the numerical range
    UHr = U.H * rv
    step = mp.matrix(72, 1)
    for a in range(rank): step += (V.H)[:, a] * (UHr[a] / s[a])
    for i in range(3):
        for j in range(3):
            for k in range(8): M[i][j][k] -= step[8 * (3 * i + j) + k]
    r = resid(M)
    print("iteration %d: numerical rank %d (singular values %s .. %s, then %s) ; |det - G|/|G| = %s" % (it + 1, rank, mp.nstr(s[0], 3), mp.nstr(s[rank - 1], 3), mp.nstr(s[rank], 3) if rank < 72 else "-", mp.nstr(nrm(r) / nG, 4)), flush=True)
json.dump({"which": which, "M": [[[[mp.nstr(mp.re(x), mp.mp.dps - 5), mp.nstr(mp.im(x), mp.mp.dps - 5)] for x in M[i][j]] for j in range(3)] for i in range(3)], "rel_residual": mp.nstr(nrm(r) / nG, 5)}, open("polished_%s.json" % which, "w"))
