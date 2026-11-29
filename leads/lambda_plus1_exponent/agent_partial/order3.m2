-- C2: lambda-dependence of the order-3 obstruction for T_1 = tau_*(lambda) + w, w in TV not in ker u (exact)
p = 0;
load "/home/claude/agent_exp/engine.m2";
Bc = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 13, 15, 17, 20, 22, 24, 26, 28, 31, 33, 35, 39, 40, 41, 44};
L1 = fermatFirstOrderMatrix PP1; L2 = fermatFirstOrderMatrix PP2;
Lfix = fmLeftKernel(L1 | L2);
TV = fmKernel(L1 || L2);
setRandomSeed 7;
w = TV * matrix(K, apply(numcols TV, i -> {(random(-2,2))_K}));
f = openOut "/home/claude/agent_exp/out/order3_p0.txt";
for ls in {"2","3","4","5","-2","-3","1/2","1/3","-1/2","3/2","-1","7"} do (
  lam := (value ls) + 0_K;
  D := setupLam(lam); D#"Bcols" = Bc;
  (T, ys) := arcRunN(D, D#"tau" + vpoly w, {}, 3);
  c3 := cvec(D, arcE(D, T, 3));
  (T2, ys2) := arcRunN(D, 2*D#"tau" + vpoly w, {}, 3);
  c3h := cvec(D, arcE(D, T2, 3));
  (T3, ys3) := arcRunN(D, D#"tau" + 2*vpoly w, {}, 3);
  c3s := cvec(D, arcE(D, T3, 3));
  v := flatten entries(Lfix * c3);
  f << ls << " => " << toExternalString({{zeroQ(ys#0), zeroQ(Lfix*c3h - 4*Lfix*c3), zeroQ(Lfix*c3s - 2*Lfix*c3)}, v}) << endl;
  print(ls, zeroQ(ys#0), zeroQ(Lfix*c3h - 4*Lfix*c3), zeroQ(Lfix*c3s - 2*Lfix*c3)));
f << close;
