-- degree-4 piece of the saturation of the 72-point ideal over QQ (seed 1 member), via (I_5 : l)_4
setRandomSeed 1; S = QQ[x_0..x_11]; tm = cpuTime();
A = random(S^3, S^{3:-1}); B = random(S^3, S^{3:-1}); Q1 = random(2, S); Q2 = random(2, S);
T9 = QQ[x_0..x_9]; r9 = map(T9, S, gens T9 | {0_T9, 0_T9});
IZ = ideal(r9 Q1) + minors(2, r9 A) + minors(2, r9 B);
G = gb IZ; << "gb cpu " << cpuTime()-tm << endl << flush;
l = sum(10, i -> (i+1) * T9_i);   -- also check l avoids the points
<< "dim(IZ + l) (affine, 0 means no point on l=0): " << dim(IZ + ideal l) << " cpu " << cpuTime()-tm << endl << flush;
m4 = basis(4, T9); m5 = basis(5, T9);
NF = (l * m4) % G;
C = last coefficients(NF, Monomials => m5);
rk = rank lift(C, QQ);
<< "rank of g -> NF(l g) on quartics: " << rk << " (= conditions imposed on quartics by the saturated point scheme) ; dim S_4 = " << numColumns m4 << " ; cpu " << cpuTime()-tm << endl;
<< "DONE" << endl;
