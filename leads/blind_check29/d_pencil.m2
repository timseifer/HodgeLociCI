-- Blind check 29, claim D: pencil sub-case tau = 0 (own system builder)
-- usage: M2 --script d_pencil.m2 <p or 0 for QQ> <seed> <netkind: random|planted|conic|lsq|intnet>
args = drop(scriptCommandLine, 1);
p = value args#0; sd = value args#1; kind = args#2;
setRandomSeed sd;
say = s -> stderr << s << "   [t=" << toString(cpuTime()) << "]" << endl;
-- exact facts about w over QQ
Rq = QQ[t1,t2,n1,n2];
wq = -(12298/675)*t1^2*n1^2 - (1411/75)*t1*t2*n1^2 - (3278/675)*t2^2*n1^2 + (9761/135)*t1^2*n1*n2 + (2309/30)*t1*t2*n1*n2 + (2761/135)*t2^2*n1*n2 - (387497/5400)*t1^2*n2^2 - (31431/400)*t1*t2*n2^2 - (116047/5400)*t2^2*n2^2 + (41/27)*n1^3 - (155/18)*n1^2*n2 + (2453/144)*n1*n2^2 - (5005/432)*n2^3;
epsq = -(82/9)*n1^3 + (155/3)*n1^2*n2 - (2453/24)*n1*n2^2 + (5005/72)*n2^3;
say("EXACT: 6 w(0,n) == -eps: " | toString(6*sub(wq, {t1=>0,t2=>0}) == -epsq));
say("EXACT: every dw/dt_i vanishes at t = 0: " | toString all({t1,t2}, u -> sub(diff(u, wq), {t1=>0,t2=>0}) == 0));
say("EXACT: dw/dn_a at t=0 equals -(1/6) deps/dn_a: " | toString all({n1,n2}, u -> sub(diff(u, wq), {t1=>0,t2=>0}) == -(1/6)*diff(u, epsq)));
-- discriminant of binary cubic a n1^3 + b n1^2 n2 + c n1 n2^2 + d n2^3
(ca, cb, cc, cd) = toSequence apply({n1^3, n1^2*n2, n1*n2^2, n2^3}, m -> coefficient(m, epsq));
disc = cb^2*cc^2 - 4*ca*cc^3 - 4*cb^3*cd - 27*ca^2*cd^2 + 18*ca*cb*cc*cd;
say("EXACT: disc(eps) = " | toString disc);
e1 = diff(n1, epsq); e2 = diff(n2, epsq);
say("EXACT: (deps/dn1, deps/dn2) contains all cubic monomials in n: " | toString all(4, i -> ((n1^i*n2^(3-i)) % ideal(e1,e2)) == 0));
-- the field
K = if p == 0 then QQ else ZZ/p;
rr = () -> if p == 0 then (random(ZZ) % 11) - 5 else random K;  -- small integers over QQ
V = K[v0,v1,v2];
mons2 = flatten entries basis(2, V); mons3 = flatten entries basis(3, V);
rcub = () -> sum(mons3, m -> rr() * m);
rquad = () -> sum(mons2, m -> rr() * m);
H = (if kind == "random" or kind == "intnet" then {rcub(), rcub(), rcub()}
  else if kind == "planted" then {v0^3, rcub(), rcub()}
  else if kind == "lsq" then {v0^2*v1, rcub(), rcub()}
  else if kind == "conic" then (
     -- m^2 = sum v_j h_j with h_j = (1/2) m dm/dv_j + sum_k B_jk v_k, B antisymmetric matrix of quadrics
     mm := rquad();
     b01 := rquad(); b02 := rquad(); b12 := rquad();
     B := matrix{{0_V, b01, b02}, {-b01, 0_V, b12}, {-b02, -b12, 0_V}};
     hh := apply(3, j -> (1/2)*mm*diff((gens V)#j, mm) + sum(3, k -> B_(j,k) * (gens V)#k));
     assert(sum(3, j -> (gens V)#j * hh#j) == mm^2);
     say("conic planted: m = " | toString mm);
     hh)
  else error "kind");
IH = ideal H; GH = gb IH;
say("net kind " | kind | ", p = " | toString p | ", seed " | toString sd);
say("net: dim " | toString dim(V/IH) | ", vdim " | toString degree(V/IH) | ", HF " | toString apply(7, i -> hilbertFunction(i, V/IH)));
assert(dim(V/IH) == 0 and degree(V/IH) == 27);
-- epsilon partials over K
say("EXACT: 72 eps == -656 n1^3 + 3720 n1^2 n2 - 7359 n1 n2^2 + 5005 n2^3: " | toString(72*epsq == -656*n1^3 + 3720*n1^2*n2 - 7359*n1*n2^2 + 5005*n2^3));
Rk = K[m1,m2]; epsk = -656*m1^3 + 3720*m1^2*m2 - 7359*m1*m2^2 + 5005*m2^3;  -- 72 eps (scaling irrelevant)
E = {diff(Rk_0, epsk), diff(Rk_1, epsk)};
-- unknowns
A = K[c_0..c_11];
Bt = A[v0,v1,v2];
toB = map(Bt, V, gens Bt);
GHB = gb ideal apply(H, h -> toB h);
q1 = sum(6, i -> c_i * toB(mons2#i)); q2 = sum(6, i -> c_(6+i) * toB(mons2#i));
-- leadCoefficient is in K; promote
eqsFrom = f -> (nf := f % GHB; if nf == 0 then {} else flatten entries last coefficients(nf, Variables => gens Bt));
eqs = flatten apply(E, e -> eqsFrom(sum(apply(terms e, tm -> promote(leadCoefficient tm, A) * q1^(degree(Rk_0, tm)) * q2^(degree(Rk_1, tm))))));
eqs = apply(eqs, e -> lift(e, A));
say("full tau=0 system: " | toString(#eqs) | " equations in 12 unknowns");
Lrand = sum(12, i -> rr() * c_i);
I1 = ideal(eqs) + ideal(Lrand - 1);
gbOf = I -> if p == 0 then gens gb I else groebnerBasis(I, Strategy => "F4");
isOne = I -> (g := gbOf I; numcols g == 1 and isUnit(g_(0,0)));
if kind != "intnet" or p == 0 then say("RESULT full (eqs + L = 1): GB == {1}: " | toString isOne(I1));
-- reduced system: 0 != m in R_2 with m^2 = 0 in R_4
A2 = K[d_0..d_5]; B2 = A2[v0,v1,v2]; toB2 = map(B2, V, gens B2);
GHB2 = gb ideal apply(H, h -> toB2 h);
mq = sum(6, i -> d_i * toB2(mons2#i));
nf2 = (mq^2) % GHB2;
eqs2 = apply(flatten entries last coefficients(nf2, Variables => gens B2), e -> lift(e, A2));
I2 = ideal(eqs2) + ideal(sum(6, i -> rr() * d_i) - 1);
say("RESULT reduced (m^2 = 0): " | toString(#eqs2) | " equations; GB == {1}: " | toString isOne(I2));
if not isOne(I2) then say("reduced system with L = 1: Krull dim " | toString dim I2 | ", degree " | toString degree I2 | "  (dim 0 => finitely many m up to scale)");
-- is some l^4 in (h)?  (l linear, 3 unknowns)
A3 = K[e_0..e_2]; B3 = A3[v0,v1,v2]; toB3 = map(B3, V, gens B3);
GHB3 = gb ideal apply(H, h -> toB3 h);
ll = sum(3, i -> e_i * (gens B3)#i);
nf3 = (ll^4) % GHB3;
eqs3 = if nf3 == 0 then {} else apply(flatten entries last coefficients(nf3, Variables => gens B3), e -> lift(e, A3));
say("some l^4 in (h) (eqs + random affine slice): " | toString(not isOne(ideal(eqs3) + ideal(sum(3, i -> rr() * e_i) - 1))));
say "done";
