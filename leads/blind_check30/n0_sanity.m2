-- sanity checks of res30.m2
load "leads/blind_check30/res30.m2";
p = 32003; K = ZZ/p; setRandomSeed 7;
-- (a) one variable: Res[x^(a-1)/(c x^a)] = 1/c
S1 = K[x];
for a from 1 to 5 do (c := random K; RD := resData({c*x^a}); v := resVal(RD, x^(a-1)); print("1var a="|a|" ok="|toString(v == 1/c)));
-- (b) monomial CI n=4: Res[x^(a-1)/x^a] = 1
S4 = K[y_0..y_3];
RD = resData({y_0^2, y_1^3, y_2, y_3^4}); print("mono ok=" | toString(resVal(RD, y_0*y_1^2*y_3^3) == 1));
print("mono other monomial 0 ok=" | toString(resVal(RD, y_1^2*y_0*y_3^3 + y_0*y_1*y_3^4*0 ) == 1));
-- (c) Res[Jac/g] = prod deg, random g
for tr from 1 to 3 do (
  g := {random(1,S4), random(2,S4), random(2,S4), random(3,S4)};
  RD := resData g;
  print("Jac ok=" | toString(resVal(RD, det jacobian matrix{g}) == 12));
  -- transformation law: h = C g, Res[Q/g] = Res[Q det C / h]
  C := matrix apply(4, i -> apply(4, j -> (dg := (first degree g#j); target := {2,2,3,3}#i; if target - dg >= 0 then random(target - dg, S4) else 0_S4)));
  h := flatten entries (C * transpose matrix{g});
  RDh := resData h;
  Q := random(RD#"sig", S4);
  v1 := resVal(RD, Q); v2 := resVal(RDh, Q * det C);
  print("translaw ok=" | toString(v1 == v2) | " nonzero=" | toString(v1 != 0));
);
-- (d) IBP Lemma 2 of check 28: Res[d_i A / g^b] = sum_j b_j Res[A d_i g_j / g^(b+e_j)]
for tr from 1 to 3 do (
  g := {random(1,S4), random(1,S4), random(2,S4), random(2,S4)};
  b := {2,1,1,2};
  gb' := apply(4, j -> g#j^(b#j));
  RD := resData gb';
  A := random(RD#"sig" + 1, S4); i := tr % 4;
  lhs := resVal(RD, diff(S4_i, A));
  rhs := sum(4, j -> b#j * resVal(resData(apply(4, l -> g#l^(b#l + (if l == j then 1 else 0)))), A * diff(S4_i, g#j)));
  print("IBP ok=" | toString(lhs == rhs) | " nonzero=" | toString(lhs != 0));
);
