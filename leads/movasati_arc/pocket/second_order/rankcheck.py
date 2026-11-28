# check phi8's rank against phi (D = 2 and D = 5) on a small polynomial
import numpy as np, subprocess, itertools, sys
M=10
def cnt_table(Dmax=64):
    c=[[0]*Dmax for _ in range(M+1)]; c[M]=[1]+[0]*(Dmax-1)
    for j in range(M-1,-1,-1):
        for r in range(Dmax): c[j][r]=sum(c[j+1][r-t] for t in range(r+1))
    return c
C=cnt_table()
def rank(s):
    D=sum(s); rem=D; rk=0
    for j in range(M-1):
        for t in range(s[j]): rk+=C[j+1][rem-t]
        rem-=s[j]
    return rk
def monlist(D):
    B=D+1; out=[]
    for k in range(B**M):
        t=k; s=[]
        for j in range(M): s.append(t%B); t//=B
        if sum(s)==D: out.append(tuple(s))
    return out
rng=np.random.default_rng(3); n=50
rec=np.zeros(n,dtype=[('e','u1',(10,)),('c','<u4')]); rec['e']=rng.integers(0,4,size=(n,10)); rec['c']=rng.integers(1,31981,size=n); rec.tofile('t.bin')
for D in (2,5):
    subprocess.run(['../o10c/phi',str(D),'../o10c/W.bin','../o10c/tab.bin','t.bin','o1.bin'],check=True,capture_output=True)
    subprocess.run(['./phi8',str(D),'../o10c/W.bin','../o10c/tab.bin','t.bin','o2.bin'],check=True,capture_output=True)
    a=np.fromfile('o1.bin',dtype=np.int64); b=np.fromfile('o2.bin',dtype=np.int64)
    ml=monlist(D); ok=all(a[i]==b[rank(m)] for i,m in enumerate(ml))
    print("D",D,": phi8 with rank agrees with phi:",ok, len(a), len(b))
