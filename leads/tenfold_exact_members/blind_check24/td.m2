-- blind check: two-determinant member over QQ seed 1. usage: M2 --script td.m2 mode (qq | modp)
mode = scriptCommandLine#1;
setRandomSeed 1; S = QQ[x_0..x_11]; tm = cpuTime();
A = random(S^3, S^{3:-1}); B = random(S^3, S^{3:-1}); Q1 = random(2, S); Q2 = random(2, S);
F = x_10 * Q1 + x_11 * Q2 + det A + det B;
<< "sample coeff: " << toString take(flatten entries last coefficients F, 3) << endl;
den = lcm apply(flatten entries last coefficients F, c -> denominator lift(c, QQ));
<< "lcm denominators " << den << " ; div by 32003: " << (den % 32003 == 0) << endl << flush;
IT = ideal(x_10, x_11) + minors(2, A^{0,1}) + minors(2, B^{0,1});
if mode == "qq" then (
  << "QQ: T5 dim " << dim IT - 1 << " degree " << degree IT << " ; F in I(T5): " << (F % IT == 0) << " cpu " << cpuTime()-tm << endl << flush;
  T9 = QQ[x_0..x_9]; r9 = map(T9, S, gens T9 | {0_T9, 0_T9});
  IZ = ideal(r9 Q1) + minors(2, r9 A) + minors(2, r9 B);
  gIZ = gb(IZ); << "QQ: gb done cpu " << cpuTime()-tm << endl << flush;
  << "QQ: node candidates D n {Q1=0} (unsaturated, in P^9): dim " << dim IZ - 1 << " degree " << degree IZ << " cpu " << cpuTime()-tm << endl << flush;
  << "QQ: HF d=0..6: " << toString apply(8, d -> hilbertFunction(d, IZ)) << endl << flush;
  -- singular points of the section on these points: Jacobian of G (x_11 = 0) vanishes on IZ?
  T = QQ[x_0..x_10]; r = map(T, S, gens T | {0_T}); G = r F; IZT = ideal(x_10) + sub(IZ, T);
  << "QQ: Jac(G) subset of I(points): " << isSubset(ideal jacobian matrix{{G}}, IZT) << " cpu " << cpuTime()-tm << endl << flush;
);
if mode == "modp" then (
  kp = ZZ/32003; T = kp[x_0..x_10]; r = map(T, S, gens T | {0_T}); G = r F;
  gm = random(kp^11, kp^11); ch = map(T, T, vars T * gm); Gg = ch G;
  J = ideal groebnerBasis(ideal jacobian matrix{{Gg}}, Strategy => "F4");
  Js = saturate(J, T_10);
  << "mod p: Sing(section x_11=0): dim " << dim Js - 1 << " degree " << degree Js << " cpu " << cpuTime()-tm << endl << flush;
  << "mod p: HF d=0..6: " << toString apply(7, d -> hilbertFunction(d, Js)) << endl << flush;
  IZp = ch r (ideal(x_10, Q1) + minors(2, A) + minors(2, B));
  << "mod p: Js == ideal of D n {Q1=0} (moved): " << (Js == saturate IZp) << endl << flush;
  Aff = T/(Js + ideal(T_10 - 1)); bA = basis Aff;
  ell = sub(random(1, T), Aff); mm = lift(last coefficients(ell * bA, Monomials => bA), kp);
  U = kp[z]; cp = det(z*id_(U^(numColumns bA)) - sub(mm, U));
  << "mod p: affine length " << numColumns bA << " reduced: " << (first degree gcd(cp, diff(z, cp)) == 0) << " cpu " << cpuTime()-tm << endl;
);
<< "DONE " << mode << endl;
