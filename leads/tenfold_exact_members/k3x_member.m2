-- (B) The tenfold K3 rung (coefficient +1, Pfaffian) over QQ at one named member, by the certificate pattern of
-- leads/tenfold_coble/exact_member/ (cert_QQ.m2, cert_modp.m2, PREREG_exact.md).  AI-written, unreviewed.
-- Usage (from the repository root):
--   M2 --script /home/claude/agent_plan/k3x_member.m2 QQ seed       (K2) Sigma = 56 points, (K4u) HF upper bound, (K5)
--   M2 --script /home/claude/agent_plan/k3x_member.m2 32003 seed    (M1) X smooth, (M2) Sing(X n {w_2=0}) has length 56, (M3), (M4)
-- Member (depends on seed only; integers drawn in ZZ): Pf = Pfaffian of a 6x6 skew matrix of integer linear forms in y_0..y_8,
-- Phi_k integer quadrics in y, F = Pf + w_0 Phi_0 + w_1 Phi_1 + w_2 Phi_2 + w_0^3 + w_1^3 + w_2^3.  Predicted: 56 nodes, 55 conditions on quartics.
md = scriptCommandLine#1; sd = value(scriptCommandLine#2);
kk = if md == "QQ" then QQ else ZZ/(value md);
setRandomSeed sd;
Z = ZZ[y_0..y_8, w_0..w_2];
rl = () -> sum(9, i -> random(-2, 2) * Z_i);
Lz = new MutableHashTable; scan(6, i -> scan(6, j -> if i < j then Lz#(i,j) = rl()));
Mz = matrix table(6, 6, (i,j) -> if i < j then Lz#(i,j) else if i > j then -Lz#(j,i) else 0_Z);
Pfz = (gens pfaffians(6, Mz))_(0,0);
m2y = select(flatten entries basis(2, Z), m -> all({9,10,11}, k -> degree(Z_k, m) == 0));
Phz = apply(3, k -> sum(m2y, m -> random(-2, 2) * m));
S = kk[y_0..y_8, w_0..w_2]; toS = map(S, Z, vars S);
Pf = toS Pfz; Ph = apply(Phz, f -> toS f);
F = Pf + w_0*Ph#0 + w_1*Ph#1 + w_2*Ph#2 + w_0^3 + w_1^3 + w_2^3;
R = kk[y_0..y_8]; toR = map(R, S, {y_0,y_1,y_2,y_3,y_4,y_5,y_6,y_7,y_8,0,0,0});
J8 = ideal jacobian matrix{{toR Pf}}; PhR = apply(Ph, f -> toR f);
Sg = J8 + ideal(PhR#0, PhR#1);
tm = cpuTime();
<< "(K2) Sigma = {dPf = 0, Phi_0 = Phi_1 = 0}: projective dim " << dim Sg - 1 << " ; degree " << degree Sg << " (predicted 0, 56) ; cpu " << cpuTime() - tm << endl << flush;
<< "(K5) Sigma n {Phi_2 = 0}: projective dim " << dim(Sg + ideal(PhR#2)) - 1 << " (-1 = empty) ; cpu " << cpuTime() - tm << endl << flush;
<< "(K4u) HF of R/(dPf, Phi_0, Phi_1), not saturated, d = 0..5: " << apply(toList(0..5), d -> hilbertFunction(d, R/Sg)) << " (predicted ..., 55 at d = 4) ; cpu " << cpuTime() - tm << endl << flush;
if md != "QQ" then (
    G = groebnerBasis(ideal jacobian matrix{{F}}, Strategy => "F4");
    << "(M1) p = " << md << ": Jacobian ideal of F, projective dim " << dim ideal leadTerm G - 1 << " (-1 = X smooth) ; cpu " << cpuTime() - tm << endl << flush;
    S11 = kk[y_0..y_8, w_0, w_1]; r = map(S11, S, {y_0,y_1,y_2,y_3,y_4,y_5,y_6,y_7,y_8,w_0,w_1,0});
    Gp = groebnerBasis(ideal jacobian matrix{{r F}}, Strategy => "F4"); LTp = ideal leadTerm Gp;
    << "(M2) Jacobian scheme of F|_{w_2=0} in P^10: projective dim " << dim LTp - 1 << ", length " << degree LTp << " (predicted 0, 56) ; cpu " << cpuTime() - tm << endl << flush;
    T = kk[u, v];
    g = (ker map(R/Sg, T, {sub(y_0 + 2*y_1 - y_2 + 3*y_3 - 2*y_4 + y_5 + 2*y_6 - y_7 + 3*y_8, R/Sg), sub(2*y_0 - y_1 + 3*y_2 + y_3 + y_4 - 2*y_5 - y_6 + 2*y_7 + y_8, R/Sg)}))_0;
    << "(M3) projection of Sigma to a line: degree " << first degree g << ", squarefree " << (first degree gcd(g, diff(T_0, g)) == 0) << endl << flush;
    << "(M4) HF of Sigma, saturated, d = 0..6: " << apply(toList(0..6), d -> hilbertFunction(d, R/saturate Sg)) << " ; cpu " << cpuTime() - tm << endl << flush;
);
<< "DONE " << md << " seed " << sd << endl;
