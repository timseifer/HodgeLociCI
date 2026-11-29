#!/usr/bin/env python3
"""Low-memory MOD p re-implementation of /home/claude/work/mx/mx3p.m2 (agent diagnosis, 29 Nov 2026; AI-written,
unreviewed).  Label of every output: MOD p (one prime), COMPUTED ONLY.

usage: python3 -I arcext.py N arcfile p tablefile outfile

Same equations as mx3p.m2.  For N < 2(known+1) the unknown coefficients a_s (slot s = monomial m_s of T_{j_s},
j_s = known+1..N) enter the order-<=N expansion linearly:
    E_n = A_n + sum_s a_s m_s A_{n-j_s},   A = exp(eps T_1 + ... + eps^known T_known),
so only the parameter-free A_0..A_N are stored (numpy: packed exponent key int64 + coefficient int16 per term) and the
period equations  Phi_i(A_n) + sum_s a_s Phi_i(m_s A_{n-j_s}) = 0  (i = the 8 forms) are solved by row reduction.
Phi_i(x^g) = const_i * tab[r] * prod_v poch(r_v, q_v),  g + e_i = 3 q + r  (fmPsiExp of Fermat.m2; tab from
export_table.m2).  A parameter is 'determined' iff its column is a pivot whose row has no entry in a free column.
"""
import re, sys, time
import numpy as np

B = 7                      # bits per exponent in the packed key
NV = 8
MASK = (1 << B) - 1

def typ(n):
    if n % 3 == 1: return [(0,1,6),(0,2,6),(0,3,6),(0,4,6),(1,3,6)]
    if n % 3 == 2: return [(0,6,7)]
    return [(0,1,3),(0,2,4)]

def expvec(mon):
    v = [0]*NV
    for x in mon: v[x] += 1
    return v

def pack(v):
    return sum(int(a) << (B*i) for i, a in enumerate(v))

def parse_poly(line, p):
    line = line.replace(' ', '')
    out = {}
    for m in re.finditer(r'([+-]?)(\d+\*)?((?:x_\d+(?:\^\d+)?\*?)+)', line):
        sign = -1 if m.group(1) == '-' else 1
        c = int(m.group(2)[:-1]) if m.group(2) else 1
        v = [0]*NV
        for xm in re.finditer(r'x_(\d+)(?:\^(\d+))?', m.group(3)):
            v[int(xm.group(1))] += int(xm.group(2)) if xm.group(2) else 1
        k = tuple(v)
        out[k] = (out.get(k, 0) + sign*c) % p
    # sanity: whole line consumed
    rebuilt = ''.join(mm.group(0) for mm in re.finditer(r'([+-]?)(\d+\*)?((?:x_\d+(?:\^\d+)?\*?)+)', line))
    if rebuilt != line: raise ValueError('cannot parse arc line: ' + line[:80])
    return {k: c for k, c in out.items() if c}

def reduce_terms(keys, coefs, p):
    """sort by key, add equal keys mod p, drop zeros.  coefs int64 on input."""
    if keys.size == 0: return keys, coefs.astype(np.int32)
    order = np.argsort(keys, kind='stable')
    keys = keys[order]; coefs = coefs[order]; del order
    start = np.empty(keys.size, dtype=bool); start[0] = True
    np.not_equal(keys[1:], keys[:-1], out=start[1:])
    idx = np.flatnonzero(start); del start
    s = np.add.reduceat(coefs % p, idx) % p
    k = keys[idx]; del keys, coefs, idx
    nz = s != 0
    return k[nz], s[nz].astype(np.int32)

def main():
    N = int(sys.argv[1]); arcfile = sys.argv[2]; p = int(sys.argv[3]); tablefile = sys.argv[4]; outfile = sys.argv[5]
    t0 = time.time()
    prev = [l.strip() for l in open(arcfile) if l.strip() and not l.startswith('#')]
    known = len(prev)
    if N >= 2*(known+1): sys.exit('N must be < 2(known+1)')
    if p >= 32768 or N >= p: sys.exit('need p < 32768 (int16 storage) and N < p')
    arc = [parse_poly(l, p) for l in prev]
    tab = np.zeros(1 << NV, dtype=np.int64); forms = []
    for l in open(tablefile):
        f = l.split()
        if f[0] == 'T':
            r = [int(a) for a in f[1:9]]; tab[sum(a << i for i, a in enumerate(r))] = int(f[9]) % p
        elif f[0] == 'F':
            forms.append(([int(a) for a in f[1:9]], int(f[9]) % p))
    gmax = (MASK + 1) + 4
    inv3 = pow(3, p-2, p)
    W = np.zeros(gmax, dtype=np.int64)          # W[g] = poch(g % 3, g // 3)
    for g in range(gmax):
        r, q = g % 3, g // 3; v = 1
        for k in range(1, q+1): v = v * ((1 + r + 3*(k-1)) * inv3 % p) % p
        W[g] = v

    def phi(keys, coefs, e, chunk=2_000_000):
        """sum_g c_g Psi(x^(g+e)) mod p   (chunked to bound the temporaries)"""
        tot = 0
        for a in range(0, keys.size, chunk):
            k = keys[a:a+chunk]
            val = coefs[a:a+chunk].astype(np.int64) % p
            ridx = np.zeros(k.size, dtype=np.int64)
            for v in range(NV):
                g = ((k >> (B*v)) & MASK) + e[v]
                r = g % 3
                ridx |= ((r == 1).astype(np.int64) << v)
                val = val * W[g] % p
                val[r == 2] = 0
            val = val * tab[ridx] % p
            tot = (tot + int(val.sum() % p)) % p
        return tot

    # A_0..A_N
    A = [(np.array([0], dtype=np.int64), np.array([1], dtype=np.int16))]
    Tk = [[(pack(k), c) for k, c in T.items()] for T in arc]
    BUCKET = int(sys.argv[6]) if len(sys.argv) > 6 else 3_000_000
    for n in range(1, N+1):
        plist = [(n-j, off, j*c % p) for j in range(1, min(n, known)+1) for off, c in Tk[j-1] if A[n-j][0].size]
        total = sum(A[m][0].size for m, _, _ in plist)
        nb = max(1, total // BUCKET)
        m0, off0, _ = max(plist, key=lambda t: A[t[0]][0].size)
        ref = A[m0][0]
        bnd = np.unique(ref[(np.arange(1, nb) * ref.size) // nb] + off0) if nb > 1 else np.zeros(0, dtype=np.int64)
        lo_b = [None] + list(bnd); hi_b = list(bnd) + [None]
        outk, outc = [], []
        for lo, hi in zip(lo_b, hi_b):
            pk, pc = [], []
            for m, off, cf in plist:
                ak, ac = A[m]
                i0 = 0 if lo is None else np.searchsorted(ak, lo - off, 'left')
                i1 = ak.size if hi is None else np.searchsorted(ak, hi - off, 'left')
                if i1 > i0:
                    pk.append(ak[i0:i1] + off); pc.append(ac[i0:i1].astype(np.int64) * cf)
            if pk:
                kk, cc = reduce_terms(np.concatenate(pk), np.concatenate(pc), p)
                del pk, pc
                cc = (cc.astype(np.int64) * pow(n, p-2, p) % p)
                cc[cc > p//2] -= p
                outk.append(kk); outc.append(cc.astype(np.int16))
        A.append((np.concatenate(outk) if outk else np.zeros(0, dtype=np.int64),
                  np.concatenate(outc) if outc else np.zeros(0, dtype=np.int16)))
        del outk, outc
        if n >= 15: print(f'  A_{n}: {A[n][0].size} terms ; buckets {nb} ; {time.time()-t0:.1f} s', flush=True)
    if A[N][0].size and max(int(((A[N][0] >> (B*v)) & MASK).max()) for v in range(NV)) >= MASK - 2:
        sys.exit('exponent overflow in the packed key')

    slots = [(n, m) for n in range(known+1, N+1) for m in typ(n)]
    ns = len(slots)
    rows = []
    for n in range(known+1, N+1):
        for e, cst in forms:
            row = []
            for (j, m) in slots:
                if j > n: row.append(0); continue
                ak, ac = A[n-j]
                ee = [a + b for a, b in zip(e, expvec(m))]
                row.append(cst * phi(ak, ac, ee) % p)
            row.append((-cst * phi(A[n][0], A[n][1], e)) % p)
            rows.append(row)
    print(f'equations built ; {time.time()-t0:.1f} s', flush=True)
    nzr = sum(1 for r in rows if any(r))
    # row reduction mod p
    R = [r[:] for r in rows]; piv = []; rr = 0
    for c in range(ns+1):
        pr = next((i for i in range(rr, len(R)) if R[i][c] % p), None)
        if pr is None: continue
        R[rr], R[pr] = R[pr], R[rr]
        iv = pow(R[rr][c], p-2, p); R[rr] = [x * iv % p for x in R[rr]]
        for i in range(len(R)):
            if i != rr and R[i][c]:
                f = R[i][c]; R[i] = [(x - f*y) % p for x, y in zip(R[i], R[rr])]
        piv.append(c); rr += 1
        if rr == len(R): break
    if ns in piv: sys.exit('inconsistent system')
    free = [c for c in range(ns) if c not in piv]
    val = {}
    for r, c in enumerate(piv):
        if all(R[r][f] == 0 for f in free): val[c] = R[r][ns]
    print(f'non-zero equations: {nzr} ; rank {len(piv)} ; parameters {ns}')
    for i, (n, m) in enumerate(slots):
        print(f'  T_{n} {list(m)} : ' + ('determined' if i in val else 'FREE' if i in free else 'depends on free parameters'))
    lastOK = known
    for n in range(known+1, N+1):
        if all(i in val for i, s in enumerate(slots) if s[0] == n): lastOK = n
        else: break
    print(f'RESULT terms determined up to order {lastOK} (equations used up to order {N}) [MOD {p}]')
    sym = lambda c: c - p if c > p//2 else c
    def fmt(T):
        s = ''
        for k, c in T.items():
            c = sym(c); mon = '*'.join(f'x_{v}' + (f'^{a}' if a > 1 else '') for v, a in enumerate(k) if a)
            term = (mon if c == 1 else '-' + mon if c == -1 else f'{c}*{mon}')
            s += term if not s or term.startswith('-') else '+' + term
        return s if s else '0'
    with open(outfile, 'w') as f:
        f.write(f'# true arc terms T_1.. (sixfold variables x_0..x_7 = x0..x5, x8, x9 of the exported file; z = zeta_6); determined with equations up to order {N} (arcext.py, MOD {p})\n')
        for k in range(lastOK):
            n = k + 1
            if n <= known: T = arc[k]
            else: T = {tuple(expvec(s[1])): val[i] for i, s in enumerate(slots) if s[0] == n and val[i]}
            f.write(fmt(T) + '\n')
    print(f'written {lastOK} terms to {outfile} ; {time.time()-t0:.1f} s')

main()
