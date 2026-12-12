-- Hodge numbers of a smooth cubic sixfold X in P^7 via Griffiths: H^{6-q,q}_prim = R_{3(q+1)-8}, R = Jacobian ring. EXACT (Fermat, QQ)
S = QQ[x_0..x_7]; F = sum(8, i -> x_i^3); Q = S / ideal jacobian ideal F;
hf = apply(0..8, d -> hilbertFunction(d, Q)); << "Fermat Jacobian ring, degrees 0..8: " << toList hf << endl;
for q from 0 to 6 do (d := 3*(q+1) - 8; << "h^{" << 6-q << "," << q << "}_prim = dim R_" << d << " = " << (if d < 0 then 0 else hilbertFunction(d,Q)) << endl);
<< "dim S_3 = " << hilbertFunction(3,S) << ", dim J_3 = " << hilbertFunction(3,S) - hilbertFunction(3,Q) << ", dim S_4 = " << hilbertFunction(4,S) << ", dim J_4 = " << hilbertFunction(4,S)-hilbertFunction(4,Q) << endl;
<< "dim PGL_8 = 63; moduli dim = 120 - 64 = " << 120-64 << endl;
-- a random two-determinant cubic mod p: dim of the two-det tangent space (cofactors times variables), EXACT mod 32003
kk = ZZ/32003; T = kk[x_0..x_7]; setRandomSeed 1;
rm = () -> matrix apply(3, i -> apply(3, j -> random(1, T)));
A = rm(); B = rm(); G = det A + det B;
cofs = M -> flatten entries gens minors(2, M);
tanI = ideal(cofs A | cofs B);
<< "MOD 32003 random two-det cubic: dim (ideal of 2x2 minors of A and B)_3 = " << hilbertFunction(3, T) - hilbertFunction(3, T/tanI) << " ; dim J_3 inside: " << (hilbertFunction(3,T) - hilbertFunction(3, T/(tanI + ideal jacobian ideal G))) << endl;
IT = ideal(cofs(A^{0,1}) | cofs(B^{0,1}));
JG = ideal jacobian ideal G;
<< "   I_T: Hilbert function of T/I_T degrees 1..4 = " << apply(1..4, d -> hilbertFunction(d, T/IT)) << " ; codim (I_T + J)_4 = " << hilbertFunction(4, T/(IT + JG)) << " ; codim (I_T+J)_3 = " << hilbertFunction(3, T/(IT+JG)) << endl;
<< "   dim T = " << dim(T/IT) - 1 << ", degree " << degree(T/IT) << " ; G in I_T: " << (G % IT == 0) << endl;
<< "   Jacobian ring of G degrees 0..8: " << toList apply(0..8, d -> hilbertFunction(d, T/JG)) << endl;
