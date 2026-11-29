-- C1: bidegree of the order-5 obstruction in (h, s) for T_1 = h tau_* + s kappa, lambda = 2 and 3, exact
p = 0;
load "/home/claude/agent_exp/engine.m2";
Bc = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 13, 15, 17, 20, 22, 24, 26, 28, 31, 33, 35, 39, 40, 41, 44};
LamB = sub(value get "/home/claude/agent_exp/out/an_p0.txt", K);
for lam in {2_K, 3_K} do (
  D = setupLam(lam); D#"Bcols" = Bc;
  for hs in {(1,1), (2,1), (1,2), (3,1), (1,3), (2,3)} do (
    r := analyze(D, hs#0 * D#"tau" + hs#1 * kap, false);
    v := flatten entries(LamB * r#"c5");
    print(toString lam, hs, r#"order4solvable", r#"y4zero", zeroQ(LamB*(r#"dc4"|r#"dc5N")), v#1)));
