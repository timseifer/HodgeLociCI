#!/usr/bin/env python3
"""Summarise blind-check-28 logs (B1, B2). AI-written, unreviewed."""
import glob, os, re, collections
here = os.path.dirname(os.path.abspath(__file__))
def parse(line):
    return dict(re.findall(r'(\w+)=(\S+)', line)), line.split()
out = []
# ---- errors / exit codes
for f in sorted(glob.glob(os.path.join(here, 'logs', 'b[12]_*.log'))):
    txt = open(f).read()
    err = [l for l in txt.splitlines() if l.strip().startswith('?')]
    ex = re.findall(r'exit (\d+) elapsed (\d+)s', txt)
    done = 'DONE' in txt.splitlines()
    out.append(f"{os.path.basename(f)}: done={done} exit={ex} errors={len(err)}")
out.append('')
# ---- B1
agg = collections.defaultdict(lambda: collections.Counter())
seen = {}
for f in sorted(glob.glob(os.path.join(here, 'logs', 'b1_*.log'))):
    for l in open(f):
        if not l.startswith('RES'): continue
        d, w = parse(l)
        uk = (d['k'], d['d'], d['p'], d['seed'], d['m'], w[6])
        if uk in seen:
            assert seen[uk] == l, ('duplicate instance differs', l)
            continue
        seen[uk] = l
        key = (int(d['k']), int(d['d']), int(d['m']))
        c = agg[key]
        c['tests'] += 1; c['EQ'] += d['EQ'] == '1'; c['NZ'] += d['NZ'] == '1'
        c['w1_EQ'] += d['ctrl_w1_EQ'] == '1'; c['drop_EQ'] += d['ctrl_drop_EQ'] == '1'
        c['p' + d['p']] += 1; c[w[7]] += 1
out.append('B1: (k,d,m): tests, equal, nonzero, ctrl weights=1 equal, ctrl drop-term equal, primes, A kinds')
for key in sorted(agg):
    c = agg[key]
    out.append(f"  {key}: tests={c['tests']} EQ={c['EQ']} NZ={c['NZ']} ctrl_w1_EQ={c['w1_EQ']} ctrl_drop_EQ={c['drop_EQ']} "
               f"p32003={c['p32003']} p31991={c['p31991']} dense={c['dense']} prodform={c['prodform']}")
out.append('')
# ---- B2
merged = {}
for f in sorted(glob.glob(os.path.join(here, 'logs', 'b2_*.log'))):
    for l in open(f):
        if not l.startswith('RES'): continue
        d, w = parse(l)
        uk = (d['k'], d['d'], d['p'], d['seed'], w[5])
        if uk in merged:
            for kk in ['e0_M1', 'e1_M1', 'e2_M1', 'pred1', 'pred2']:
                assert merged[uk][0][kk] == d[kk], ('duplicate instance differs', l)
            merged[uk][0].update(d)
        else:
            merged[uk] = (d, w)
agg = collections.defaultdict(lambda: collections.Counter())
for uk in merged:
        d, w = merged[uk]
        key = (int(d['k']), int(d['d']), w[6])
        c = agg[key]
        c['tests'] += 1
        for k in ['EQ0', 'EQ1', 'EQ2', 'NZ1', 'NZ2', 'ctrl_nohalf_EQ', 'ctrl_flip_EQ', 'ctrl_w1_EQ',
                  'M3_EQ1', 'M3_EQ2', 'M2_EQ0', 'M2_EQ1', 'M2_EQ2']:
            if k in d:
                c[k] += d[k] == '1'; c[k + '_n'] += 1
        c['NZ0'] += d['R0'] != '0'
        c['p' + d['p']] += 1
out.append('B2: (k,d,Ptype): counts (x/y = equal or nonzero out of tests where the field was computed)')
for key in sorted(agg):
    c = agg[key]
    s = f"  {key}: tests={c['tests']} (p32003={c['p32003']}, p31991={c['p31991']})"
    for k in ['EQ0', 'EQ1', 'EQ2', 'NZ1', 'NZ2', 'ctrl_nohalf_EQ', 'ctrl_flip_EQ', 'ctrl_w1_EQ',
              'M3_EQ1', 'M3_EQ2', 'M2_EQ0', 'M2_EQ1', 'M2_EQ2']:
        if c[k + '_n']: s += f" {k}={c[k]}/{c[k + '_n']}"
    s += f" NZ0={c['NZ0']}"
    out.append(s)
txt = '\n'.join(out)
print(txt)
open(os.path.join(here, 'summary.txt'), 'w').write(txt + '\n')
