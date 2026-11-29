import sys, json, itertools, mpmath as mp
mp.mp.dps = 250
cx = lambda v: mp.mpc(mp.mpf(v[0]), mp.mpf(v[1]))
cub = [tuple(c) for c in itertools.combinations_with_replacement(range(8), 3)]; cidx = {c: i for i, c in enumerate(cub)}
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
nrm = lambda v: mp.sqrt(sum(abs(x) ** 2 for x in v))
for e in sys.argv[1:]:
    d = json.load(open('/home/claude/work/mx4c/mx4_eps%s_N30.json' % e)); F = [cx(v) for v in d["F"]]
    ld = lambda f: [[[cx(x) for x in json.load(open(f))["M"][i][j]] for j in range(3)] for i in range(3)]
    A = ld('polished_A_%s.json' % e); B = ld('polished_B_%s.json' % e)
    DA, DB = det3(A), det3(B)
    print("eps = 1/%s: |det A + det B - F|/|F| = %s ; |det A|/|F| = %s" % (e, mp.nstr(nrm([DA[i] + DB[i] - F[i] for i in range(120)]) / nrm(F), 3), mp.nstr(nrm(DA) / nrm(F), 3)))
