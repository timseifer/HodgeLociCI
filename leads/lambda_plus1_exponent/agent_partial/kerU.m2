-- order-3 linear form u on TV = ker L1 cap ker L2 at lambda = lam0, for T_1 = tau_* + w
p = if instance(scriptP, ZZ) then scriptP else 0;
load "/home/claude/agent_exp/engine.m2";
lam0 = 2_K;
D = setupLam(lam0);
D#"Bcols" = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 13, 15, 17, 20, 22, 24, 26, 28, 31, 33, 35, 39, 40, 41, 44};
L1 = fermatFirstOrderMatrix PP1; L2 = fermatFirstOrderMatrix PP2;
TV = fmKernel(L1 || L2); print("dim TV", numcols TV);
y3of = w -> (z120 := map(K^120, K^1, 0); (T, ys) := arcRun4(D, D#"tau" + vpoly w); ys);
y3of = w -> last last arcRunN(D, D#"tau" + vpoly w, {}, 3);
y30 = y3of(0*TV_{0});
print("y3 at w=0 zero:", zeroQ y30);
time U = matrix{apply(numcols TV, i -> y3of(TV_{i}) - y30)};
print("rank u on TV", fmRank U);
-- linearity check
cc = matrix(K, apply(numcols TV, i -> {(random(-3,3))_K}));
w = TV * cc;
print("linear:", zeroQ(y3of(w) - y30 - U*cc), zeroQ(y3of(2*w) - y30 - 2*U*cc));
KU = fmKernel U; print("dim ker u in TV", numcols KU);
KUm = TV * KU;   -- 120 x dim, columns = elements of ker u in TV
"/home/claude/agent_exp/keru_" | toString p | ".txt" << toExternalString(KUm) << close;
print("kappa in ker u:", zeroQ(y3of(vec kap) - y30));
