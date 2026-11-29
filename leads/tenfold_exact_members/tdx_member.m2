-- (A) A named rational member of l_1 Q_1 + l_2 Q_2 + det A + det B (cubic tenfolds) and its class, exactly.
-- Adapted from leads/tenfold_twodet/td1_general_member.m2 (MOD p) and leads/tenfold_coble/exact_member/cert_QQ.m2.
-- AI-written, unreviewed, NOT yet run in full.  Usage (from the repository root):
--   M2 --script /home/claude/agent_plan/tdx_member.m2 QQ seed [items]   exact part (E1)-(E5); items e.g. E3 or E5 or E4 (default: all)
--   M2 --script /home/claude/agent_plan/tdx_member.m2 32003 seed   MOD p part   (M1) X smooth, (M2) Sing of the section = the nodes
-- The member depends only on seed (integer coefficients in [-2,2], drawn in ZZ before any field is chosen),
-- so both runs see the same polynomial.  l_1 = x_10, l_2 = x_11.
md = scriptCommandLine#1; sd = value(scriptCommandLine#2);
it = if #scriptCommandLine > 3 then scriptCommandLine#3 else "E1E2E3E4E5E2b";   -- which exact items to run
has = k -> match(k, it);
kk = if md == "QQ" then QQ else ZZ/(value md);
setRandomSeed sd;
Z = ZZ[x_0..x_11];
rl = () -> sum(10, i -> random(-2, 2) * Z_i);                     -- linear forms in x_0..x_9 (on the P^9)
rq = () -> sum(flatten entries basis(2, Z), m -> random(-2, 2) * m);
Az = matrix table(3, 3, (i,j) -> rl()); Bz = matrix table(3, 3, (i,j) -> rl());
Q1z = rq(); Q2z = rq();
S = kk[x_0..x_11]; toS = map(S, Z, vars S);
A = toS Az; B = toS Bz; Q1 = toS Q1z; Q2 = toS Q2z;
F = x_10 * Q1 + x_11 * Q2 + det A + det B;
tm = cpuTime();
IT = ideal(x_10, x_11) + minors(2, A^{0,1}) + minors(2, B^{0,1});
IZ = ideal(x_10, x_11, Q1) + minors(2, A) + minors(2, B);             -- the nodes of the section x_11 = 0
if md == "QQ" then (
    << "(E1) T5: dimension " << dim IT - 1 << ", degree " << degree IT << " ; in X: " << (F % IT == 0) << " ; cpu " << cpuTime() - tm << endl << flush;
    << "(E2) nodes: dimension " << dim IZ - 1 << ", degree " << degree IZ << " ; on T5: " << isSubset(IT, IZ) << flush;
    << endl << flush;
    if has "E3" then (Rz = S / IZ;
    dl = det sub((random(ZZ^6, ZZ^12, Height => 5) ** kk) * jacobian IT * (random(ZZ^8, ZZ^6, Height => 5) ** kk), Rz);
    << "(E3) T5 smooth at every node (a 6x6 minor vanishes at none): " << (dim ideal dl == 0) << " ; cpu " << cpuTime() - tm << endl << flush);
    if has "E4u" then << "(E4u) HF of S/IZ over QQ (not saturated; an upper bound for the nodes), d = 0..5: " << apply(toList(0..5), d -> hilbertFunction(d, S/IZ)) << " ; cpu " << cpuTime() - tm << endl << flush;
    if match("E4($|[^u])", it) then (Ss = saturate IZ;
    << "(E4) Hilbert function of the nodes, d = 0..6: " << apply(toList(0..6), d -> hilbertFunction(d, S/Ss)) << " (predicted 1,10,36,62,71,72,72) ; cpu " << cpuTime() - tm << endl << flush);
    -- (E5) the Gorenstein quotient in the 10 variables of the P^9, and the pairing on its cubics
    if has "E5" then (R = kk[x_0..x_9]; toR = map(R, S, {x_0,x_1,x_2,x_3,x_4,x_5,x_6,x_7,x_8,x_9,0,0});
    I = ideal(toR Q1, toR Q2) + minors(2, toR A) + minors(2, toR B);
    Gb = gb(I, DegreeLimit => 7); Aq = R/I;
    << "(E5) Hilbert function of S/(l_1,l_2,Q_1,Q_2,I_2(A),I_2(B)), d = 0..7: " << apply(toList(0..7), d -> hilbertFunction(d, Aq)) << " (predicted 1,10,35,52,35,10,1,0) ; cpu " << cpuTime() - tm << endl << flush;
    b6 = basis(6, Aq); b3 = flatten entries basis(3, Aq);
    cf6 = f -> (lift(last coefficients(f, Monomials => b6), kk))_(0,0);
    PM = matrix(kk, apply(b3, a -> apply(b3, b -> cf6(a*b))));
    << "(E5) dim A_6 = " << numColumns b6 << " ; rank of the pairing A_3 x A_3 -> A_6 on the " << #b3 << " standard cubics: " << rank PM << " (predicted 1 and 52 = 52: Gorenstein, socle degree 6) ; cpu " << cpuTime() - tm << endl << flush; use S);
    if has "E2b" then (T = kk[u, v];
    g = (ker map(S/IZ, T, {sub(x_0 + 2*x_1 - x_2 + 3*x_3 - x_4 + x_5 + 2*x_6 - 3*x_7 + x_8 + x_9, S/IZ), sub(2*x_0 - x_1 + x_2 + x_3 + 3*x_4 - 2*x_5 + x_6 + x_7 - x_8 + 2*x_9, S/IZ)}))_0;
    << "(E2b) nodes, projection to a line: degree " << first degree g << ", squarefree " << (first degree gcd(g, diff(T_0, g)) == 0) << " ; cpu " << cpuTime() - tm << endl << flush);
) else (
    G = groebnerBasis(ideal jacobian matrix{{F}}, Strategy => "F4");
    << "(M1) p = " << md << ": Jacobian ideal of F, projective dim " << dim ideal leadTerm G - 1 << " (-1 = X smooth) ; cpu " << cpuTime() - tm << endl << flush;
    S11 = kk[x_0..x_10]; r = map(S11, S, {x_0,x_1,x_2,x_3,x_4,x_5,x_6,x_7,x_8,x_9,x_10,0});
    Gp = groebnerBasis(ideal jacobian matrix{{r F}}, Strategy => "F4"); LTp = ideal leadTerm Gp;
    << "(M2) Jacobian scheme of F|_{x_11=0} in P^10: projective dim " << dim LTp - 1 << ", length " << degree LTp << " (predicted 0, 72) ; cpu " << cpuTime() - tm << endl << flush;
    T = kk[u, v];
    g = (ker map(S/IZ, T, {sub(x_0 + 2*x_1 - x_2 + 3*x_3 - x_4 + x_5 + 2*x_6 - 3*x_7 + x_8 + x_9, S/IZ), sub(2*x_0 - x_1 + x_2 + x_3 + 3*x_4 - 2*x_5 + x_6 + x_7 - x_8 + 2*x_9, S/IZ)}))_0;
    << "(M3) nodes mod p: degree " << degree IZ << " ; projection to a line: degree " << first degree g << ", squarefree " << (first degree gcd(g, diff(T_0, g)) == 0) << endl << flush;
    << "(M4) HF of S/IZ (not saturated), d = 0..6: " << apply(toList(0..6), d -> hilbertFunction(d, S/IZ)) << " ; saturated: " << apply(toList(0..6), d -> hilbertFunction(d, S/saturate IZ)) << " ; cpu " << cpuTime() - tm << endl << flush;
);
<< "DONE " << md << " seed " << sd << endl;
