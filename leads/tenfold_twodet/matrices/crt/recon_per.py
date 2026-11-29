# recon_per.py (main session, 29 Nov 2026): periods of the 330 quartic monomials over QQ(zeta_6), orders 0..N, from MOD p
# exports (per330.py) at two embeddings per prime; CRT + rational reconstruction; held-out check.  usage: NHELD outfile
import sys, re, math
from fractions import Fraction
primes = [int(x) for x in open("primes.txt").read().split()]
nheld = int(sys.argv[1]); use, held = primes[:-nheld], primes[-nheld:]
def load(p, t):
    d = {}
    for l in open("q_%d_%s.txt" % (p, t)):
        if l.startswith('#'): continue
        k, v = l.split(';'); d[k.strip()] = [int(x) % p for x in v.split()]
    return d
def root(p): return int(re.search(r'zeta -> (-?\d+)', open("a_%d_p.txt" % p).readline()).group(1)) % p
data = {p: (load(p, 'p'), load(p, 'm'), root(p)) for p in primes}
keys = list(data[use[0]][0].keys()); NO = len(data[use[0]][0][keys[0]])
def crt(res):
    x, M = 0, 1
    for r, m in res:
        t = ((r - x) * pow(M, -1, m)) % m; x += M * t; M *= m
    return x % M, M
def ratrec(r, M):
    bound = math.isqrt(M // 2); r0, r1, s0, s1 = M, r % M, 0, 1
    while r1 > bound:
        q = r0 // r1; r0, r1 = r1, r0 - q * r1; s0, s1 = s1, s0 - q * s1
    if s1 == 0 or abs(s1) > bound: return None
    return Fraction(r1, s1)
res = {}; fails = 0; maxdig = 0
for k in keys:
    row = []
    for n in range(NO):
        A, B = [], []
        for p in use:
            vp, vm, z = data[p]; a1 = vp[k][n]; a2 = vm[k][n]; z5 = pow(z, 5, p)
            b = (a1 - a2) * pow((z - z5) % p, p - 2, p) % p; a = (a1 - b * z) % p
            A.append((a, p)); B.append((b, p))
        fa, fb = ratrec(*crt(A)), ratrec(*crt(B))
        if fa is None or fb is None: fails += 1; fa = fb = Fraction(0)
        maxdig = max(maxdig, *(len(str(abs(x))) for x in (fa.numerator, fa.denominator, fb.numerator, fb.denominator)))
        row.append((fa, fb))
    res[k] = row
print("forms", len(keys), "; orders 0..%d" % (NO - 1), "; failures", fails, "; max digits", maxdig)
bad = 0
for p in held:
    vp, vm, z = data[p]
    for k in keys:
        for n in range(NO):
            fa, fb = res[k][n]
            for vv, zz in ((vp, z), (vm, pow(z, 5, p))):
                val = (fa.numerator * pow(fa.denominator, p - 2, p) + fb.numerator * pow(fb.denominator, p - 2, p) * zz) % p
                if val != vv[k][n]: bad += 1
print("RESULT held-out mismatches:", bad)
with open(sys.argv[2], "w") as f:
    f.write("# form exponents (8 integers) ; then for orders 0..N: a b  (value a + b*z, z = zeta_6) -- CRT reconstruction from %d primes x 2 embeddings (recon_per.py), held-out mismatches %d\n" % (len(use), bad))
    for k in keys:
        f.write(k + " ; " + " ; ".join("%s %s" % (a, b) for a, b in res[k]) + "\n")
