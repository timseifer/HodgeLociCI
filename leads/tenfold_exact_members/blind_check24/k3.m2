-- blind check: Pfaffian/K3 section. usage: M2 --script k3.m2 mode   (mode: pts | modp | qqjac)
mode = scriptCommandLine#1;
setRandomSeed 1; kk = QQ;
R = kk[y_0..y_8];
L = new MutableHashTable; scan(6, i -> scan(6, j -> if i < j then L#(i,j) = random(1, R)));
M = matrix table(6, 6, (i,j) -> if i < j then L#(i,j) else if i > j then -L#(j,i) else 0_R);
F = (gens pfaffians(6, M))_(0,0);
IS = pfaffians(4, M);
-- replicate the random draws of the repository script before Psi (four compressed 6x6, one 7x7)
scan(4, i -> (random(R^9, R^{6:0}); random(R^9, R^{6:0}))); random(R^9, R^{7:0}); random(R^9, R^{7:0});
Psi = apply(2, k -> random(2, R));
Phi = apply(3, k -> random(2, R));
S11 = kk[y_0..y_8, t_1, t_2]; inc = map(S11, R, apply(9, i -> S11_i));
lin = () -> sum(9, i -> random(kk) * S11_i);
f = inc F + t_1 * inc(Psi#0) + t_2 * inc(Psi#1) + t_1^2 * lin() + t_1*t_2 * lin() + t_2^2 * lin()
    + random(kk)*t_1^3 + random(kk)*t_1^2*t_2 + random(kk)*t_1*t_2^2 + random(kk)*t_2^3;
<< "sample coeffs of f: " << toString take(flatten entries last coefficients f, 5) << endl << flush;
den = lcm apply(flatten entries last coefficients f, c -> denominator lift(c, QQ));
<< "lcm of denominators of f: " << den << " ; divisible by 32003: " << (den % 32003 == 0) << endl << flush;
tm = cpuTime();
if mode == "pts" then (
  P = saturate(IS + ideal Psi);
  << "QQ: point scheme S n {Psi=0}: dim " << dim P - 1 << " degree " << degree P << endl;
  << "QQ: HF d=0..6: " << toString apply(7, d -> hilbertFunction(d, P)) << " cpu " << cpuTime()-tm << endl << flush;
  -- check P is radical via a generic projection to P^1
  T = QQ[u,v]; ph = map(R/P, T, {sub(random(1,R), R/P), sub(random(1,R), R/P)});
  g = (ker ph)_0; << "QQ: projection poly degree " << first degree g << " squarefree: " << (first degree gcd(g, diff(u,g)) == 0) << endl;
  -- the points satisfy dF = 0 on S? check Jac(F) subset of I_S
  << "QQ: Jac(F) in I_S: " << isSubset(ideal jacobian matrix{{F}}, IS) << endl;
  -- singular points of f on t=0 : Jac(f)+(t) saturated
  Jt = saturate(ideal jacobian matrix{{f}} + ideal(t_1,t_2));
  << "QQ: Sing(f) n {t=0}: degree " << degree Jt << " ; equals the points: " << (Jt == inc(P) + ideal(t_1,t_2)) << endl;
);
if mode == "modp" then (
  p = 32003; k2 = ZZ/p; S2 = k2[gens S11]; fp = sub(f, S2);
  gm = random(k2^11, k2^11); vv = vars S2; ch = map(S2, S2, vv * gm); chinv = map(S2, S2, vv * inverse gm);
  fg = ch fp;  -- f in random coordinates
  J = ideal groebnerBasis(ideal jacobian matrix{{fg}}, Strategy => "F4");
  << "mod p: GB done cpu " << cpuTime()-tm << endl << flush;
  Js = saturate(J, S2_10);
  << "mod p: Jacobian (sat by generic last var) dim " << dim Js - 1 << " degree " << degree Js << " cpu " << cpuTime()-tm << endl << flush;
  << "mod p: saturated HF d=0..6: " << toString apply(7, d -> hilbertFunction(d, Js)) << endl << flush;
  tt = {chinv^-1}; -- unused
  << "mod p: t_1, t_2 (in new coords) lie in Js: " << ((ch(S2_9)) % Js == 0 and (ch(S2_10)) % Js == 0) << endl << flush;
  A = S2/(Js + ideal(S2_10 - 1)); bA = basis A;
  << "mod p: affine length " << numColumns bA << endl;
  ell = sub(random(1, S2), A); mm = lift(last coefficients(ell * bA, Monomials => bA), k2);
  U = k2[z]; cp = det(z*id_(U^(numColumns bA)) - sub(mm, U));
  << "mod p: char poly of random linear form squarefree (reduced): " << (first degree gcd(cp, diff(z, cp)) == 0) << " cpu " << cpuTime()-tm << endl;
);
if mode == "qqjac" then (
  J = ideal jacobian matrix{{f}};
  Js = saturate J;
  << "QQ: Jacobian of f: dim " << dim Js - 1 << " degree " << degree Js << " cpu " << cpuTime()-tm << endl;
  << "QQ: HF d=0..6: " << toString apply(7, d -> hilbertFunction(d, Js)) << endl;
);
<< "DONE " << mode << endl;
