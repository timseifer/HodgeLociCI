-- t7: third-order period formula below the socle (PREREG.md). MOD p. AI-written, unreviewed.
-- usage (repository root): M2 --script leads/third_order/t7/t7_below_socle.m2 P K D NTEST SEED [MMAX]
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
args = drop(scriptCommandLine, 1);
p = value args#0; k = value args#1; d = value args#2; ntest = value args#3; sd = value args#4;
setRandomSeed sd;
n = 2*k + 2; S = fermatRing(d, 2*k, p); kk = coefficientRing S; z = fermatRoot S;
L = apply(k+1, nu -> {2*nu, 2*nu+1, 1});
P = fermatPeriodPolynomial(S, L); P = P + 0;
phi = apply(k+1, nu -> S_(2*nu) - z * S_(2*nu+1));
psi = apply(k+1, nu -> ((S_(2*nu))^d + (S_(2*nu+1))^d) // phi#nu);
F = sum(n, i -> (S_i)^d);
assert(F == sum(k+1, nu -> phi#nu * psi#nu));
t = (k+1)*(d-2); sig = (2*k+2)*(d-2);
stderr << "(k,d) = " << (k,d) << "  t = " << t << "  t+2d = " << t+2*d << "  sigma = " << sig << "  p = " << p << endl;
-- (A) h = dim (S/(J + K^2))_(t+2d), Fermat and random F containing Y
Kid = ideal(phi | psi);
hF = hilbertFunction(t+2*d, S/(ideal jacobian ideal F + Kid^2));
psiR = apply(k+1, nu -> random(d-1, S)); FR = sum(k+1, nu -> phi#nu * psiR#nu);
hR = hilbertFunction(t+2*d, S/(ideal jacobian ideal FR + (ideal(phi | psiR))^2));
stderr << "(A) h at Fermat = " << hF << ", h at random F containing Y = " << hR << endl;
-- (B) periods vs residues at Fermat
comps = (m, parts) -> if parts == 1 then {{m}} else flatten apply(m+1, j -> apply(comps(m-j, parts-1), c -> prepend(j, c)));
rcache = new MutableHashTable;
RFa = a -> (if not rcache#?a then rcache#a = residueFunctional(flatten apply(k+1, i -> {(phi#i)^(a#i+1), (psi#i)^(a#i+1)})); rcache#a);
Rm = (m, f) -> sum(comps(m, k+1), a -> (product(a, j -> j!)) * (RFa a) f);
Im = (m, f) -> fermatPeriodGD(P, f, k+1+m);
rmon = deg -> (c := new MutableList from toList(n:0); scan(deg, u -> (j := random n; c#j = c#j + 1)); product(n, i -> (S_i)^(c#i)));
Pmons = flatten entries (coefficients P)#0;
rf = deg -> (  -- sparse random form: 3 random monomials + 3 monomials "monomial of P times x_j^d factors" (nonzero period)
   q := (deg - first degree P) // d; extra := deg - first degree P - q*d;
   sum(3, u -> random(kk) * rmon deg) +
   (if extra == 0 and q >= 0 then sum(3, u -> random(kk) * Pmons#(random(#Pmons)) * product(q, v -> (S_(random n))^d)) else 0));
-- kappa from m = 0
kap = null;
for s from 1 to 200 do (f := rf t; r := Rm(0, f); if r != 0 then (kap = Im(0, f) / r; break));
stderr << "kappa (fitted at m = 0) = " << kap << endl;
chk = (m, f) -> (a := Im(m, f); b := kap * (k!/(k+m)!) * Rm(m, f); (a == b, a, b));
ok0 = apply(ntest, s -> first chk(0, rf t));
stderr << "m = 0 (dense, control): " << toString ok0 << endl;
ok1 = apply(ntest, s -> first chk(1, rf(t+d)));
stderr << "m = 1 (sparse, Lemma 2.1(3) control): " << toString ok1 << endl;
-- m = 2: forms inside K^2 + J and general sparse forms
Jid = ideal jacobian ideal F; G2 = gb(Jid + Kid^2);
res2 = apply(ntest, s -> (f := rf(t+2*d); c := chk(2, f); (c#0, (f % G2) == 0, c#1 == 0, c#2 == 0)));
stderr << "m = 2 (sparse) {agree, f in J+K^2, I_2(f)==0, R_2(f)==0}: " << toString res2 << endl;
inK = apply(ntest, s -> (f := rf(t+2*d-2) * (phi#0)^2 + rf(t+d) * (phi#0) * (psi#1); first chk(2, f)));
stderr << "m = 2 on phi_0^2 * random (inside K^2): " << toString inK << endl;
mmax = if #args > 5 then value args#5 else 2;
for m from 3 to mmax do (
   rr := apply(ntest, s -> (f := rf(t+m*d); c := chk(m, f); (c#0, c#1 == 0)));
   stderr << "m = " << m << " (sparse) {agree, I==0}: " << toString rr << endl;
   stderr << "SUMMARY-m" << m << " (k,d)=" << toString (k,d) << " " << #select(rr, x -> x#0) << "/" << ntest << " agree, " << #select(rr, x -> not x#1) << " nonzero" << endl;
   );
stderr << "SUMMARY (k,d)=" << toString (k,d) << " h_F=" << hF << " h_R=" << hR << " m0 " << #select(ok0, x -> x) << "/" << ntest
   << " m1 " << #select(ok1, x -> x) << "/" << ntest << " m2 " << #select(res2, x -> x#0) << "/" << ntest
   << " m2inK " << #select(inK, x -> x) << "/" << ntest << endl;
