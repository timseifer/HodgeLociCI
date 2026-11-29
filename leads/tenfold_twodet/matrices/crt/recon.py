# recon.py (main session, 29 Nov 2026): rebuild the arc over QQ(zeta_6) from MOD p runs at two embeddings per prime
# (CRT + rational reconstruction); validate on held-out primes.  usage: python3 recon.py NHELD outfile
import sys, re, importlib.util
from fractions import Fraction
NV = 8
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

class _AX: pass
ax = _AX(); ax.parse_poly = parse_poly
primes = [int(x) for x in open("primes.txt").read().split()]
nheld = int(sys.argv[1]); use, held = primes[:-nheld], primes[-nheld:]
def load(p, t):
    L = [l.strip() for l in open("o_%d_%s.txt" % (p, t)) if l.strip() and not l.startswith('#')]
    return [ax.parse_poly(l, p) for l in L]
def root(p):
    h = open("a_%d_p.txt" % p).readline(); return int(re.search(r'zeta -> (-?\d+)', h).group(1)) % p
data = {}
for p in primes:
    try: data[p] = (load(p, 'p'), load(p, 'm'), root(p))
    except FileNotFoundError: pass
use = [p for p in use if p in data]; held = [p for p in held if p in data]
print("primes used:", len(use), "; held out:", held)
NT = min(len(data[p][0]) for p in use)
def ab(p, n, mon):
    vp, vm, z = data[p]; a1 = vp[n].get(mon, 0); a2 = vm[n].get(mon, 0); z5 = pow(z, 5, p)
    b = (a1 - a2) * pow((z - z5) % p, p - 2, p) % p; a = (a1 - b * z) % p
    return a, b
def crt(res):
    x, M = 0, 1
    for r, m in res:
        t = ((r - x) * pow(M, -1, m)) % m; x += M * t; M *= m
    return x % M, M
def ratrec(r, M):
    # find n/d = r mod M with |n|, d <= sqrt(M/2)
    import math
    bound = math.isqrt(M // 2)
    r0, r1, s0, s1 = M, r % M, 0, 1
    while r1 > bound:
        q = r0 // r1; r0, r1 = r1, r0 - q * r1; s0, s1 = s1, s0 - q * s1
    if s1 == 0 or abs(s1) > bound: return None
    return Fraction(r1, s1)
out = []; fails = 0; maxdig = 0
for n in range(NT):
    mons = set()
    for p in use: mons |= set(data[p][0][n]) | set(data[p][1][n])
    term = {}
    for mon in sorted(mons):
        A = crt([(ab(p, n, mon)[0], p) for p in use]); Bv = crt([(ab(p, n, mon)[1], p) for p in use])
        fa, fb = ratrec(*A), ratrec(*Bv)
        if fa is None or fb is None: fails += 1; continue
        if fa or fb: term[mon] = (fa, fb); maxdig = max(maxdig, len(str(abs(fa.numerator))), len(str(fa.denominator)), len(str(abs(fb.numerator))), len(str(fb.denominator)))
    out.append(term)
print("terms:", NT, "; reconstruction failures:", fails, "; max digits of a numerator/denominator:", maxdig)
bad = 0
for p in held:
    vp, vm, z = data[p]
    for n in range(NT):
        for (vv, zz) in ((vp, z), (vm, pow(z, 5, p))):
            keys = set(vv[n]) | set(out[n])
            for mon in keys:
                fa, fb = out[n].get(mon, (Fraction(0), Fraction(0)))
                val = (fa.numerator * pow(fa.denominator, p - 2, p) + fb.numerator * pow(fb.denominator, p - 2, p) * zz) % p
                if val != vv[n].get(mon, 0) % p: bad += 1
print("RESULT held-out check: mismatches", bad, "over", len(held), "primes x 2 embeddings x", NT, "terms")
def fmtc(fr): return "(%d)" % fr.numerator if fr.denominator == 1 else "(%d/%d)" % (fr.numerator, fr.denominator)
with open(sys.argv[2], "w") as f:
    f.write("# arc terms T_1..T_%d over QQ(zeta_6) by CRT + rational reconstruction from %d primes x 2 embeddings (recon.py); held-out check mismatches: %d\n" % (NT, len(use), bad))
    for term in out:
        f.write("+".join("(%s+%s*z)*%s" % (fmtc(a), fmtc(b), "*".join("x_%d^%d" % (i, e) for i, e in enumerate(mon) if e)) for mon, (a, b) in term.items()) + "\n")
