-- Balanced system at a split pencil-type point (PREREG.md). MOD p. AI-written, unreviewed.
-- usage (repository root): M2 --script leads/pencil_msolve/make_system.m2 P SEED MODE OUTFILE
--   MODE: "random"  random net, plus L(q) - 1 (the test)
--         "planted" net (v0^3, random, random), plus L(q) - 1 (control c1: must have solutions)
--         "qzero"   random net, q = 0 imposed, plus L(tau) - 1 (control c2: must have solutions)
--         "tauzero" random net, tau = 0 imposed, plus L(q) - 1 (the sub-case tau = 0: 12 quadrics in q)
--         "tauzeroplanted" the same with the planted net (control: must have solutions)
--         "rankone"  random net, tau = (l, s*l) (unknowns l, s, q), plus L(q) - 1   [chart alpha = (1, s)]
--         "rankone0" random net, tau = (0, l), plus L(q) - 1                     [the remaining point alpha = (0, 1)]
--         "rankoneplanted", "rankone0planted": the same at the planted net (controls: must have solutions)
-- writes an msolve input file; prints the Hilbert function of R_h and the equation count.
args = drop(scriptCommandLine, 1);
p = value args#0; sd = value args#1; mode = args#2; out = args#3;
setRandomSeed sd; kk = ZZ/p;
-- w of D-PENCIL-REDUCTION-TO-W, instance z = (1, 2, 4, -1), a = (3, 1, 0, -3)
W = kk[t1,t2,n1,n2];
w = -(12298/675)*t1^2*n1^2 - (1411/75)*t1*t2*n1^2 - (3278/675)*t2^2*n1^2 + (9761/135)*t1^2*n1*n2 + (2309/30)*t1*t2*n1*n2 + (2761/135)*t2^2*n1*n2 - (387497/5400)*t1^2*n2^2 - (31431/400)*t1*t2*n2^2 - (116047/5400)*t2^2*n2^2 + (41/27)*n1^3 - (155/18)*n1^2*n2 + (2453/144)*n1*n2^2 - (5005/432)*n2^3;
-- the net
V = kk[v0,v1,v2];
hb = if mode == "planted" or mode == "tauzeroplanted" or mode == "rankoneplanted" or mode == "rankone0planted" then {v0^3, random(3, V), random(3, V)} else apply(3, i -> random(3, V));
Ih = ideal hb;
hf = apply(8, j -> hilbertFunction(j, V/Ih));
stderr << "Hilbert function of R_h: " << toString hf << endl;
if hf != {1,3,6,7,6,3,1,0} then error "unexpected Hilbert function (net not a regular sequence?)";
-- unknowns
U = kk[a0,a1,a2,a3,a4,a5,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,b10,b11];
S = U[v0,v1,v2];
m1 = {S_0, S_1, S_2}; m2 = flatten entries basis(2, S);
tau1 = sum(3, i -> U_i * m1#i); tau2 = sum(3, i -> U_(3+i) * m1#i);
q1 = sum(6, i -> U_(6+i) * m2#i); q2 = sum(6, i -> U_(12+i) * m2#i);
toS = map(S, W, {tau1, tau2, q1, q2});
IhS = ideal apply(hb, h -> sub(h, S));
G = gb IhS;
eqs = {};
for x in {t1, t2, n1, n2} do (
   e := toS diff(x, w);
   nf := e % IhS;
   (mons, cf) := coefficients(nf, Variables => {S_0, S_1, S_2});
   eqs = eqs | apply(flatten entries cf, c -> lift(c, U));
   );
eqs = select(eqs, e -> e != 0);
stderr << "equations from the gradient: " << #eqs << " (expected 18)" << endl;
if mode == "tauzero" or mode == "tauzeroplanted" then (
   eqs = eqs | apply(6, i -> U_i) | {sum(12, i -> random(kk) * U_(6+i)) - 1};
   ) else if mode == "qzero" then (
   eqs = eqs | apply(12, i -> U_(6+i)) | {sum(6, i -> random(kk) * U_i) - 1};
   ) else (
   eqs = eqs | {sum(12, i -> random(kk) * U_(6+i)) - 1};
   );
if match("^rankone0", mode) then (
   U2 = kk[a0,a1,a2,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,b10,b11];
   phi2 = map(U2, U, {0,0,0, U2_0, U2_1, U2_2} | apply(12, i -> U2_(3+i)));
   eqs = select(apply(eqs, e -> phi2 e), e -> e != 0); U = U2;
   ) else if match("^rankone", mode) then (
   U2 = kk[a0,a1,a2,s,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,b10,b11];
   phi2 = map(U2, U, {U2_0, U2_1, U2_2, U2_3*U2_0, U2_3*U2_1, U2_3*U2_2} | apply(12, i -> U2_(4+i)));
   eqs = select(apply(eqs, e -> phi2 e), e -> e != 0); U = U2;
   );
vs = apply(gens U, toString);
f = openOut out;
f << concatenate between(",", vs) << "\n" << toString p << "\n";
f << concatenate between(",\n", apply(eqs, e -> toString e)) << "\n" << close;
stderr << "wrote " << out << " with " << #eqs << " polynomials in " << #vs << " unknowns" << endl;
