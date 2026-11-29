#!/usr/bin/env python3
"""MOD p Taylor coefficients c_n[Q], n = 0..N, of the periods of the forms Q of a table file (330 quartic monomials)
for the class P = P(L1) - P(L2) along an arc read from arcfile (agent_per, 29 Nov 2026; AI-written, unreviewed).
Label of every output: MOD p (one prime), COMPUTED ONLY.

usage: python3 -I per330.py N arcfile p tablefile outfile

Same numbers as /home/claude/work/mx/mx0p.m2 (fermatExpansion with Forms => basis(4,S), and fermatPeriod for order 0):
  E_0 = 1,  n E_n = sum_{j=1..min(n,#arc)} j T_j E_{n-j}   (only the first N arc lines are used, as in mx0p.m2),
  c_0[Q] = Psi(Q),  c_n[Q] = const_Q * Psi(Q E_n),  Psi(x^g) = tab[g mod 3] * prod_v poch(g_v mod 3, g_v div 3)
(fmPsiExp of Fermat.m2; tab and const_Q from export_table330.m2).  E_n is held in numpy as packed int64 exponent keys
(7 bits per variable) + int16 coefficients (as arcext.py); Psi(Q E_n) for all Q in one pass by the C helper psi330.so.
"""
import os, re, sys, time, ctypes, subprocess, resource
import numpy as np

B = 7; NV = 8; MASK = (1 << B) - 1
HERE = os.path.dirname(os.path.abspath(__file__))
TERM = re.compile(r'([+-]?)(\d+\*)?((?:x_\d+(?:\^\d+)?\*?)+)')

def parse_poly(line, p):
    line = line.replace(' ', '')
    if line == '0': return {}
    if ''.join(m.group(0) for m in TERM.finditer(line)) != line: raise ValueError('cannot parse arc line: ' + line[:80])
    out = {}
    for m in TERM.finditer(line):
        c = int(m.group(2)[:-1]) if m.group(2) else 1
        if m.group(1) == '-': c = -c
        v = [0]*NV
        for xm in re.finditer(r'x_(\d+)(?:\^(\d+))?', m.group(3)):
            v[int(xm.group(1))] += int(xm.group(2)) if xm.group(2) else 1
        k = tuple(v); out[k] = (out.get(k, 0) + c) % p
    return {k: c for k, c in out.items() if c}

def pack(v): return sum(int(a) << (B*i) for i, a in enumerate(v))

def reduce_terms(keys, coefs, p):
    if keys.size == 0: return keys, coefs
    order = np.argsort(keys, kind='stable'); keys = keys[order]; coefs = coefs[order]; del order
    start = np.empty(keys.size, dtype=bool); start[0] = True
    np.not_equal(keys[1:], keys[:-1], out=start[1:])
    idx = np.flatnonzero(start); del start
    s = np.add.reduceat(coefs % p, idx) % p
    k = keys[idx]; del keys, coefs, idx
    nz = s != 0
    return k[nz], s[nz]

def load_lib():
    so = os.path.join(HERE, 'psi330.so'); src = os.path.join(HERE, 'psi330.c')
    if not os.path.exists(so) or os.path.getmtime(so) < os.path.getmtime(src):
        subprocess.check_call(['gcc', '-O2', '-shared', '-fPIC', '-o', so, src])
    lib = ctypes.CDLL(so)
    P = ctypes.c_void_p
    lib.psi.argtypes = [ctypes.c_long, P, P, ctypes.c_int64, P, P, P, ctypes.c_int, ctypes.c_int, P]
    return lib

def main():
    if len(sys.argv) != 6: sys.exit(__doc__)
    N = int(sys.argv[1]); arcfile = sys.argv[2]; p = int(sys.argv[3]); tablefile = sys.argv[4]; outfile = sys.argv[5]
    t0 = time.time()
    if p >= 32768 or N >= p: sys.exit('need p < 32768 (int16 storage) and N < p')
    prev = [l.strip() for l in open(arcfile) if l.strip() and not l.startswith('#')]
    if len(prev) < N: print(f'note: arc file has {len(prev)} terms < N = {N}; later T_j taken as 0 (as mx0p.m2 would)')
    arc = [parse_poly(l, p) for l in prev[:N]]
    tab = np.zeros(1 << NV, dtype=np.int64); forms = []; checks = []
    for l in open(tablefile):
        f = l.split()
        if not f: continue
        if f[0] == 'T': tab[sum(int(a) << i for i, a in enumerate(f[1:9]))] = int(f[9]) % p
        elif f[0] == 'F': forms.append(([int(a) for a in f[1:9]], int(f[9]) % p))
        elif f[0] == 'C': checks.append(([int(a) for a in f[1:9]], int(f[9]) % p))
    deg = sum(forms[0][0])
    if any(sum(e) != deg or max(e) > 4 for e, _ in forms): sys.exit('all forms must have the same degree <= 4')
    nf = len(forms)
    idx = -np.ones(5**NV, dtype=np.int32)
    for i, (e, _) in enumerate(forms): idx[sum(a * 5**v for v, a in enumerate(e))] = i
    cst = np.array([c for _, c in forms], dtype=np.int64)
    inv3 = pow(3, p-2, p)
    W = np.zeros((MASK + 1) + 8, dtype=np.int64)
    for g in range(W.size):
        r, q = g % 3, g // 3; v = 1
        for k in range(1, q+1): v = v * ((1 + r + 3*(k-1)) * inv3 % p) % p
        W[g] = v
    lib = load_lib()
    acc = np.zeros(nf, dtype=np.uint64)
    def psi_all(keys, coefs):
        keys = np.ascontiguousarray(keys, dtype=np.int64); coefs = np.ascontiguousarray(coefs, dtype=np.int16)
        lib.psi(keys.size, keys.ctypes.data, coefs.ctypes.data, p, W.ctypes.data, tab.ctypes.data, idx.ctypes.data,
                deg, nf, acc.ctypes.data)
        return acc.astype(np.int64)
    # check values of the table file (Psi of single monomials, against fmPsiExp): use a degree-0 'form' trick
    for g, v in checks:
        r = [a % 3 for a in g]
        w = 0 if 2 in r else int(tab[sum(b << i for i, b in enumerate(1 if a == 1 else 0 for a in r))])
        for a in g: w = w * int(W[a]) % p
        if w != v: sys.exit(f'check value mismatch at {g}: {w} != {v}')
    cols = [psi_all(np.array([0], dtype=np.int64), np.array([1], dtype=np.int16)) % p]   # order 0: fermatPeriod(P, Q)
    A = [(np.array([0], dtype=np.int64), np.array([1], dtype=np.int16))]
    Tk = [[(pack(k), c) for k, c in T.items()] for T in arc]
    BUCKET = 3_000_000
    for n in range(1, N+1):
        plist = [(n-j, off, j*c % p) for j in range(1, min(n, len(arc))+1) for off, c in Tk[j-1] if A[n-j][0].size]
        outk, outc = [], []
        if plist:
            total = sum(A[m][0].size for m, _, _ in plist)
            nb = max(1, total // BUCKET)
            m0, off0, _ = max(plist, key=lambda t: A[t[0]][0].size)
            ref = A[m0][0]
            bnd = np.unique(ref[(np.arange(1, nb) * ref.size) // nb] + off0) if nb > 1 else np.zeros(0, dtype=np.int64)
            invn = pow(n, p-2, p)
            for lo, hi in zip([None] + list(bnd), list(bnd) + [None]):
                pk, pc = [], []
                for m, off, cf in plist:
                    ak, ac = A[m]
                    i0 = 0 if lo is None else np.searchsorted(ak, lo - off, 'left')
                    i1 = ak.size if hi is None else np.searchsorted(ak, hi - off, 'left')
                    if i1 > i0: pk.append(ak[i0:i1] + off); pc.append(ac[i0:i1].astype(np.int64) * cf)
                if pk:
                    kk, cc = reduce_terms(np.concatenate(pk), np.concatenate(pc), p); del pk, pc
                    cc = cc * invn % p; cc[cc > p//2] -= p
                    outk.append(kk); outc.append(cc.astype(np.int16))
        ek = np.concatenate(outk) if outk else np.zeros(0, dtype=np.int64)
        ec = np.concatenate(outc) if outc else np.zeros(0, dtype=np.int16)
        del outk, outc
        if ek.size and max(int(((ek >> (B*v)) & MASK).max()) for v in range(NV)) >= MASK - 4:
            sys.exit('exponent overflow in the packed key')
        A.append((ek, ec))
        cols.append(cst * psi_all(ek, ec) % p)
        print(f'  order {n}: {ek.size} terms ; {time.time()-t0:.1f} s', flush=True)
    sym = lambda c: int(c) - p if c > p//2 else int(c)
    with open(outfile, 'w') as f:
        f.write(f'# MOD {p} ; per330.py (AI-written, unreviewed; MOD p, COMPUTED ONLY) ; arc {arcfile} ; '
                'form exponents (8 integers) ; then the values for orders 0..N\n')
        for i, (e, _) in enumerate(forms):
            f.write('{' + ', '.join(map(str, e)) + '} ; ' + ' '.join(str(sym(c[i])) for c in cols) + '\n')
    rss = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    print(f'written {nf} forms x {N+1} orders to {outfile} ; {time.time()-t0:.1f} s ; peak RSS {rss/1024:.0f} MB')

main()
