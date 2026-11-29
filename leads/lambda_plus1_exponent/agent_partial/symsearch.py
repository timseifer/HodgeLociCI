# search for Fermat automorphisms x_i -> c_i x_{pi(i)} (c_i cube roots of 1) swapping P1 and P2 at X1
import itertools, numpy as np
z = np.exp(1j*np.pi/3); w = z**2
P1 = [(0,1,1),(2,3,1),(4,5,1),(6,7,1),(8,9,1)]
P2 = [(1,2,3),(3,4,3),(0,5,3),(6,7,1),(8,9,3)]
def basis(P):
    # parametrize: x_b free, x_a = z^e x_b
    B=[]
    for a,b,e in P:
        v=np.zeros(10,complex); v[b]=1; v[a]=z**e; B.append(v)
    return np.array(B).T
def same(A,B):
    return np.linalg.matrix_rank(np.hstack([A,B]),tol=1e-8)==5
B1,B2=basis(P1),basis(P2)
# sigma acts on points: (sigma x)_{pi(i)} = c_i x_i ; image of a plane = sigma applied to basis vectors
found=[]
hexrot=[]
perms=[]
# permutations preserving the union graph structure: hexagon 0..5 automorphisms (dihedral), {6,7},{8,9} swaps, exchange of 67 and 89 blocks
hexs=[]
for k in range(6):
    for refl in [False,True]:
        hexs.append([((-i if refl else i)+k)%6 for i in range(6)])
for h in hexs:
  for s67 in [(6,7),(7,6)]:
    for s89 in [(8,9),(9,8)]:
      for blk in [False,True]:
        tail = list(s67)+list(s89) if not blk else list(s89)+list(s67)
        perms.append(h+tail)
for pi in perms:
    for cs in itertools.product(range(3),repeat=9):
        c=np.array([1]+[w**k for k in cs])
        M=np.zeros((10,10),complex)
        for i in range(10): M[pi[i],i]=c[i]
        if same(M@B1,B2) and same(M@B2,B1):
            found.append((pi,(0,)+cs)); break
print(len(found))
for f in found[:20]: print(f)
