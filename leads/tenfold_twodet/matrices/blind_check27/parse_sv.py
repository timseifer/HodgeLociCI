import sys,re
lines=open(sys.argv[1]).read().split('\n')
for i,l in enumerate(lines):
    if l.startswith('2. ') or l.strip().startswith('raw generators') :
        name=l if l.startswith('2. ') else '   raw'
        vals_line = lines[i+1] if l.startswith('2. ') else l.split(':',1)[1]
        v=[float(x) for x in re.findall(r'[-\d.]+(?:e[-+]?\d+)?', vals_line.strip().strip('{}')) ]
        print(name.strip()[:60], 'n=',len(v))
        idx=[50,51,52,53,54,55,56,57,58,110,111,112,113,114]
        print('   ', ' '.join('s%d=%.3g'%(k,v[k-1]) for k in idx if k<=len(v)), '| last=%.3g'%v[-1])
